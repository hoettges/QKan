"""Erfasst oder ändert den Umriss eines vorhandenen Schachtdatensatzes."""

from math import hypot, isfinite
from pathlib import Path

from qgis.PyQt import sip
from qgis.PyQt.QtCore import QPoint, Qt
from qgis.PyQt.QtGui import QColor
from qgis.PyQt.QtWidgets import QInputDialog, QMessageBox
from qgis.core import (
    Qgis, QgsDataSourceUri, QgsEditFormConfig, QgsExpression,
    QgsFeatureRequest, QgsGeometry, QgsPointXY, QgsProject,
    QgsRectangle, QgsVectorLayer, QgsWkbTypes, NULL,
)
from qgis.gui import QgsMapToolAdvancedDigitizing, QgsRubberBand
from qgis.utils import iface

from .datenquelle import datenquelle_des_projekts, layerdaten, layer_finden


TITEL = "Schachtgeometrie bearbeiten"


def warnung(text):
    QMessageBox.warning(iface.mainWindow(), "QKan – " + TITEL, text)


def modus_waehlen():
    optionen = {
        "Geometrie anlegen": "anlegen",
        "Geometrie ändern": "aendern",
        "Geometrie aus Zwischenablage übernehmen": "zwischenablage",
    }
    modus, ok = QInputDialog.getItem(
        iface.mainWindow(), TITEL, "Was möchtest du durchführen?",
        list(optionen), 0, False,
    )
    return optionen[modus] if ok else None


def _spalte(layer):
    return QgsDataSourceUri(layer.source()).geometryColumn().strip('"').lower()


def schachtlayer():
    """Punkt- und Linienlayer derselben Datenquelle eindeutig bestimmen."""
    projekt = QgsProject.instance()
    quelle = datenquelle_des_projekts(projekt, ("schaechte",),
                                      tabellen_direkt_pruefen=False)
    if quelle is None:
        raise ValueError("Kein eindeutiger QKan-Layer 'Schächte' gefunden.")
    punkte = layer_finden(projekt, "schaechte", quelle)
    if punkte is None or _spalte(punkte) != "geop":
        raise ValueError("Der Layer 'Schächte' muss die Punktspalte geop verwenden.")
    treffer = [layer for layer in projekt.mapLayers().values()
               if layer.isValid() and layerdaten(layer) == ("schaechte", quelle)
               and _spalte(layer) == "geom"
               and layer.wkbType() == QgsWkbTypes.MultiLineString]
    # Nicht nach einem ähnlich klingenden Namen oder einer fremden DB raten.
    benannt = [layer for layer in treffer if layer.name() == "Geometrien"]
    if len(benannt) == 1:
        umrisse = benannt[0]
    elif not benannt and len(treffer) == 1:
        umrisse = treffer[0]
    else:
        raise ValueError("Bitte den eindeutigen Layer 'Geometrien' (schaechte.geom) laden.")
    if punkte.crs() != umrisse.crs():
        raise ValueError("Schächte und Geometrien benötigen dasselbe Layer-Koordinatensystem.")
    if any("pk" not in layer.fields().names() for layer in (punkte, umrisse)):
        raise ValueError("Der Primärschlüssel pk fehlt in einem der Schachtlayer.")
    # Zwei Editierpuffer derselben Tabelle können sich gegenseitig überschreiben.
    # Gemeinsame QGIS-Transaktionen können weitere Layer betreffen.
    if projekt.transactionMode() != Qgis.TransactionMode.Disabled:
        raise ValueError("Dieses Werkzeug unterstützt derzeit keine gemeinsamen QGIS-Transaktionsgruppen.")
    for layer in projekt.mapLayers().values():
        if (layer is not umrisse and layerdaten(layer) == ("schaechte", quelle)
                and layer.isEditable()):
            raise ValueError("Bitte zuerst die Bearbeitung der anderen Schachtlayer abschließen.")
    return punkte, umrisse


def _formular_vorbereiten(punkte, umrisse):
    """Originalformular und die Widget-Konfiguration des Punktlayers nutzen."""
    formular = Path(__file__).resolve().parents[1] / "forms/qkan_schaechte.ui"
    if not formular.is_file():
        raise ValueError("Das QKan-Schachtformular fehlt.")
    config = umrisse.editFormConfig()
    config.setUiForm(str(formular))
    config.setLayout(QgsEditFormConfig.UiFileLayout)
    config.setSuppress(QgsEditFormConfig.SuppressOff)
    for name in umrisse.fields().names():
        index = umrisse.fields().indexFromName(name)
        if name in ("pk", "schnam", "geop", "geom", "xsch", "ysch", "x", "y"):
            # Identität und Lage werden durch dieses Werkzeug nicht geändert.
            config.setReadOnly(index, True)
            continue
        quelle = punkte.fields().indexFromName(name)
        if quelle >= 0:
            umrisse.setEditorWidgetSetup(index, punkte.editorWidgetSetup(quelle))
    umrisse.setEditFormConfig(config)


def _geschlossen(linie):
    return len(linie) > 2 and linie[0] == linie[-1]


def _linie_gueltig(linie, geschlossen):
    if len(linie) < (4 if geschlossen else 2):
        return False
    if geschlossen and not _geschlossen(linie):
        return False
    kern = linie[:-1] if geschlossen else linie
    # QgsPointXY ist nicht in allen QGIS-Versionen hashbar.
    eindeutig = []
    for punkt in kern:
        if punkt not in eindeutig:
            eindeutig.append(punkt)
    return (len(eindeutig) >= (3 if geschlossen else 2)
            and all(a != b for a, b in zip(linie, linie[1:])))


def _zwischenablage_linien(ziel_crs):
    """QGIS-Objekte über die native Zwischenablage in Zielkoordinaten lesen."""
    if not ziel_crs.isValid():
        raise ValueError("Das Koordinatensystem des Geometrielayers ist ungültig.")
    # Kein Projektlayer und keine Zielfelder: Fremdattribute werden nicht übernommen.
    # QGIS übernimmt bei intern kopierten Objekten die CRS-Transformation.
    puffer = QgsVectorLayer("MultiLineString", "QKan Zwischenablage", "memory")
    puffer.setCrs(ziel_crs)
    if not puffer.isValid() or not puffer.startEditing():
        raise ValueError("Die Zwischenablage konnte nicht vorbereitet werden.")
    try:
        iface.pasteFromClipboard(puffer)
        objekte = list(puffer.getFeatures())
        if len(objekte) != 1:
            raise ValueError("Bitte genau ein Linienobjekt in QGIS auswählen und mit Strg+C kopieren.")
        geom = objekte[0].geometry()
        if geom.isNull() or geom.isEmpty() or geom.wkbType() != QgsWkbTypes.MultiLineString:
            raise ValueError("Die Zwischenablage enthält keinen übernehmbaren Linienumriss.")
        teile = geom.asMultiPolyline()
        if not teile or any(
            not _linie_gueltig(linie, _geschlossen(linie))
            or any(not isfinite(p.x()) or not isfinite(p.y()) for p in linie)
            for linie in teile
        ):
            raise ValueError("Die kopierte Geometrie enthält ungültige Linienteile.")
        return teile
    finally:
        puffer.rollBack()


def _punkt_versetzen(linie, index, ziel):
    """Bei einem geschlossenen Umriss Anfang und Ende zusammen halten."""
    neu = list(linie)
    geschlossen = _geschlossen(linie)
    neu[index] = ziel
    if geschlossen and index in (0, len(neu) - 1):
        neu[0] = neu[-1] = ziel
    if not _linie_gueltig(neu, geschlossen):
        raise ValueError("Der Umriss benötigt gültige, unterschiedliche Stützpunkte.")
    return neu


def _punkt_entfernen(linie, index):
    geschlossen = _geschlossen(linie)
    neu = list(linie[:-1] if geschlossen else linie)
    if geschlossen and index == len(linie) - 1:
        index = 0
    del neu[index]
    if geschlossen and neu:
        neu.append(neu[0])
    if not _linie_gueltig(neu, geschlossen):
        raise ValueError("Der Umriss benötigt mindestens drei verschiedene Stützpunkte (offene Linie: zwei).")
    return neu


class SchachtgeometrieBearbeiten(QgsMapToolAdvancedDigitizing):
    """Bearbeitet eine Vorschau; erst Abschluss ändert den existierenden Datensatz."""

    def __init__(self, punkte, umrisse, modus):
        canvas = iface.mapCanvas()
        super().__init__(canvas, iface.cadDockWidget())
        self.setAdvancedDigitizingAllowed(True)
        self.setAutoSnapEnabled(True)
        self.canvas_ref = canvas
        self.punkte = punkte
        self._layer = umrisse
        self.layer_id = umrisse.id()
        self.punkte_id = punkte.id()
        self.anlegen = modus == "anlegen"
        self.zwischenablage = modus == "zwischenablage"
        self._fertig_aktiv = False
        self.fid = None
        self.pk = None
        self.alt = None
        self.teile = []
        self.vertex = None
        self.vorschau = QgsRubberBand(canvas, QgsWkbTypes.LineGeometry)
        self.vorschau.setColor(QColor(220, 100, 25, 210))
        self.vorschau.setWidth(3)
        self.markierung = QgsRubberBand(canvas, QgsWkbTypes.PointGeometry)
        self.markierung.setColor(QColor(220, 100, 25, 230))
        self.markierung.setIconSize(9)
        self.setCursor(Qt.CrossCursor)

    def _meldung(self, text):
        iface.messageBar().pushMessage("QKan", text, duration=8)

    def activate(self):
        super().activate()
        if self.zwischenablage:
            self._meldung("Ein Linienobjekt in QGIS kopieren (Strg+C), "
                          "dann den Zielschacht anklicken.")
        else:
            self._meldung("Schachtmittelpunkt anklicken – " +
                          ("Geometrie anlegen." if self.anlegen else "Geometrie ändern."))

    def _layer_ok(self):
        projekt = QgsProject.instance()
        return (not sip.isdeleted(self._layer) and not sip.isdeleted(self.punkte)
                and projekt.mapLayer(self.layer_id) is self._layer
                and projekt.mapLayer(self.punkte_id) is self.punkte
                and self._layer.isEditable())

    def _pixel(self, layer, punkt):
        return self.toCanvasCoordinates(self.toMapCoordinates(layer, punkt))

    def _schacht_waehlen(self, event):
        pos = event.originalPixelPoint()
        ecken = [self.toMapCoordinates(pos + QPoint(dx, dy))
                 for dx in (-10, 10) for dy in (-10, 10)]
        rect = QgsRectangle(min(p.x() for p in ecken), min(p.y() for p in ecken),
                            max(p.x() for p in ecken), max(p.y() for p in ecken))
        rect = self.toLayerCoordinates(self.punkte, rect)
        treffer = []
        for feature in self.punkte.getFeatures(QgsFeatureRequest().setFilterRect(rect)):
            geom = feature.geometry()
            if geom.isNull() or geom.isEmpty() or geom.wkbType() != QgsWkbTypes.Point:
                continue
            pixel = self._pixel(self.punkte, geom.asPoint())
            abstand = hypot(pixel.x() - pos.x(), pixel.y() - pos.y())
            if abstand <= 10:
                treffer.append((abstand, feature))
        treffer.sort(key=lambda t: t[0])
        if not treffer or (len(treffer) > 1 and treffer[1][0] - treffer[0][0] <= 1):
            raise ValueError("Bitte einen eindeutigen Schachtmittelpunkt anklicken (ggf. hineinzoomen).")
        punkt = treffer[0][1]
        pk = punkt["pk"]
        if pk is None or pk == NULL:
            raise ValueError("Der Schacht besitzt noch keinen gültigen Primärschlüssel.")
        request = QgsFeatureRequest().setFilterExpression(
            QgsExpression.createFieldEqualityExpression("pk", pk))
        zeilen = list(self._layer.getFeatures(request))
        if len(zeilen) != 1:
            raise ValueError("Der Schacht ist im Layer 'Geometrien' nicht eindeutig vorhanden. "
                             "Bitte Layerfilter und Datenquelle prüfen. Es wird kein neuer Datensatz erzeugt.")
        feature = zeilen[0]
        geom = feature.geometry()
        leer = geom.isNull() or geom.isEmpty()
        if self.zwischenablage:
            teile = _zwischenablage_linien(self._layer.crs())
            # Die native Einfügefunktion kann einen modalen CRS-Dialog öffnen.
            if not self._layer_ok() or self.canvas_ref.mapTool() is not self:
                return
        else:
            if self.anlegen and not leer:
                raise ValueError("Dieser Schacht besitzt bereits einen Umriss. Bitte 'Geometrie ändern' wählen.")
            if not self.anlegen and leer:
                raise ValueError("Dieser Schacht besitzt noch keinen Umriss. Bitte 'Geometrie anlegen' wählen.")
            if not leer and geom.wkbType() != QgsWkbTypes.MultiLineString:
                raise ValueError("Nur 2D-MULTILINESTRING-Schachtumrisse werden unterstützt.")
            teile = [[]] if leer else geom.asMultiPolyline()
            if not leer and any(not _linie_gueltig(t, _geschlossen(t)) for t in teile):
                raise ValueError("Der vorhandene Umriss enthält ungültige Linienteile.")
        self.fid, self.pk, self.alt = feature.id(), pk, QgsGeometry(geom)
        self.teile = teile
        self._zeichnen()
        name = str(punkt["schnam"])
        if self.zwischenablage:
            self._meldung(f"{name}: Kopierten Umriss in der Vorschau prüfen. "
                          "Rechtsklick übernimmt, Esc bricht ab.")
        elif self.anlegen:
            self._meldung(f"{name}: Umriss mit Linksklick zeichnen, Rücktaste korrigiert, Rechtsklick schließt ab.")
        else:
            self._meldung(f"{name}: Stützpunkt anklicken und versetzen. Umschalt+Klick fügt ein, "
                          "Strg+Klick entfernt, Rechtsklick schließt ab.")

    def _naechster_vertex(self, pos):
        treffer = []
        for i, linie in enumerate(self.teile):
            for j, p in enumerate(linie[:-1] if _geschlossen(linie) else linie):
                pixel = self._pixel(self._layer, p)
                abstand = hypot(pixel.x() - pos.x(), pixel.y() - pos.y())
                if abstand <= 10:
                    treffer.append((abstand, i, j))
        treffer.sort()
        if not treffer:
            raise ValueError("Bitte einen Stützpunkt anklicken.")
        if len(treffer) > 1 and treffer[1][0] - treffer[0][0] <= 1:
            raise ValueError("Stützpunkt nicht eindeutig. Bitte weiter hineinzoomen.")
        return treffer[0][1:]

    def _punkt_einfuegen(self, pos, ziel):
        treffer = []
        for i, linie in enumerate(self.teile):
            for j, (a, b) in enumerate(zip(linie, linie[1:])):
                a, b = self._pixel(self._layer, a), self._pixel(self._layer, b)
                dx, dy = b.x() - a.x(), b.y() - a.y()
                if dx == dy == 0:
                    continue
                t = max(0, min(1, ((pos.x() - a.x()) * dx + (pos.y() - a.y()) * dy)
                                   / (dx * dx + dy * dy)))
                abstand = hypot(pos.x() - (a.x() + t * dx), pos.y() - (a.y() + t * dy))
                if abstand <= 10:
                    treffer.append((abstand, i, j + 1))
        treffer.sort()
        if not treffer or (len(treffer) > 1 and treffer[1][0] - treffer[0][0] <= 1):
            raise ValueError("Bitte eine eindeutige Linienkante anklicken.")
        _, i, j = treffer[0]
        neu = list(self.teile[i])
        neu.insert(j, ziel)
        if not _linie_gueltig(neu, _geschlossen(self.teile[i])):
            raise ValueError("Der neue Stützpunkt liegt auf einem vorhandenen Nachbarpunkt.")
        self.teile[i] = neu

    def _zeichnen(self, maus=None):
        teile = [list(linie) for linie in self.teile]
        if self.anlegen and maus is not None and teile and teile[0]:
            teile[0].append(maus)
        elif self.vertex is not None and maus is not None:
            i, j = self.vertex
            try:
                teile[i] = _punkt_versetzen(teile[i], j, maus)
            except ValueError:
                pass
        linien = [linie for linie in teile if len(linie) >= 2]
        self.vorschau.reset(QgsWkbTypes.LineGeometry)
        if linien:
            self.vorschau.setToGeometry(QgsGeometry.fromMultiPolylineXY(linien), self._layer)
        self.markierung.reset(QgsWkbTypes.PointGeometry)
        if self.vertex is not None:
            i, j = self.vertex
            markiert = [teile[i][j]]
        else:
            markiert = [p for linie in self.teile
                         for p in (linie[:-1] if _geschlossen(linie) else linie)]
        if markiert:
            self.markierung.setToGeometry(QgsGeometry.fromMultiPointXY(markiert), self._layer)

    def cadCanvasMoveEvent(self, event):
        if self.fid is not None and self._layer_ok() and not self._fertig_aktiv:
            self._zeichnen(self.toLayerCoordinates(self._layer, event.mapPoint()))

    def cadCanvasReleaseEvent(self, event):
        if self._fertig_aktiv:
            return
        if not self._layer_ok():
            iface.actionPan().trigger()
            return
        try:
            if event.button() == Qt.RightButton:
                if self.fid is None:
                    iface.actionPan().trigger()
                else:
                    self._fertig()
                return
            if event.button() != Qt.LeftButton:
                return
            if self.fid is None:
                self._schacht_waehlen(event)
                return
            if self.zwischenablage:
                self._meldung("Rechtsklick übernimmt den kopierten Umriss; Esc bricht ab.")
                return
            ziel = QgsPointXY(self.toLayerCoordinates(self._layer, event.mapPoint()))
            if self.anlegen:
                if not self.teile[0] or ziel != self.teile[0][-1]:
                    self.teile[0].append(ziel)
            elif self.vertex is not None:
                i, j = self.vertex
                self.teile[i] = _punkt_versetzen(self.teile[i], j, ziel)
                self.vertex = None
            elif event.modifiers() & Qt.ShiftModifier:
                self._punkt_einfuegen(event.originalPixelPoint(), ziel)
            elif event.modifiers() & Qt.ControlModifier:
                i, j = self._naechster_vertex(event.originalPixelPoint())
                self.teile[i] = _punkt_entfernen(self.teile[i], j)
            else:
                self.vertex = self._naechster_vertex(event.originalPixelPoint())
            self._zeichnen()
        except (ValueError, RuntimeError) as err:
            warnung(str(err))

    def keyPressEvent(self, event):
        if self.anlegen and self.fid is not None and event.key() in (Qt.Key_Backspace, Qt.Key_Delete):
            if self.teile[0]:
                self.teile[0].pop()
                self._zeichnen()
            event.accept()
        elif event.key() == Qt.Key_Escape:
            iface.actionPan().trigger()
            event.accept()
        else:
            super().keyPressEvent(event)

    def _fertig(self):
        teile = [list(linie) for linie in self.teile]
        if self.anlegen:
            if not teile[0]:
                raise ValueError("Bitte zuerst den Umriss zeichnen.")
            if teile[0][0] != teile[0][-1]:
                teile[0].append(teile[0][0])
        for linie in teile:
            if not _linie_gueltig(linie, self.anlegen or _geschlossen(linie)):
                raise ValueError("Bitte einen gültigen Umriss zeichnen.")
            if _geschlossen(linie):
                polygon = QgsGeometry.fromPolygonXY([linie])
                if not polygon.isGeosValid() or polygon.area() <= 0:
                    raise ValueError("Ein geschlossener Umriss darf sich nicht selbst schneiden oder kollabieren.")
        neu = QgsGeometry.fromMultiPolylineXY(teile)
        feature = self._layer.getFeature(self.fid)
        if (not feature.isValid() or feature["pk"] != self.pk
                or feature.geometry().asWkb() != self.alt.asWkb()):
            raise ValueError("Der Schacht wurde zwischenzeitlich verändert. Bitte erneut auswählen.")
        if neu.asWkb() == self.alt.asWkb():
            self._zuruecksetzen()
            self._meldung("Keine Geometrieänderung. Nächsten Schacht anklicken oder Esc drücken.")
            return
        self._fertig_aktiv = True
        fid = self.fid
        stack = self._layer.undoStack()
        vorher = stack.index()
        try:
            # Ausschließlich geom ändern, keine Vorgabewerte neu berechnen.
            self._layer.beginEditCommand(TITEL)
            try:
                if not self._layer.changeGeometry(self.fid, neu, True):
                    raise ValueError("Die Schachtgeometrie konnte nicht übernommen werden.")
                if self._layer.getFeature(self.fid).geometry().asWkb() != neu.asWkb():
                    raise ValueError("Die Geometrie wurde unerwartet verändert.")
            except Exception:
                self._layer.destroyEditCommand()
                raise
            else:
                self._layer.endEditCommand()
            index = stack.index()
            # Existing-feature mode: kein addFeature, kein zweiter Schacht.
            formularfehler = None
            try:
                angenommen = iface.openFeatureForm(
                    self._layer, self._layer.getFeature(fid), False, True)
            except (RuntimeError, ValueError) as err:
                angenommen, formularfehler = False, str(err)
            if not self._layer_ok() or self.canvas_ref.mapTool() is not self:
                return
            if not angenommen:
                # Nur genau unser eigenes Undo-Kommando rückgängig machen.
                if (index == vorher + 1 and stack.index() == index and stack.canUndo()
                        and self._layer.getFeature(fid).geometry().asWkb() == neu.asWkb()):
                    stack.undo()
                else:
                    warnung("Formular abgebrochen. Die Geometrie liegt noch im Editierpuffer; "
                            "bitte die Änderungen vor dem Speichern kontrollieren.")
            if formularfehler:
                warnung("Schachtformular konnte nicht geöffnet werden: " + formularfehler)
            self._layer.triggerRepaint()
            self.punkte.triggerRepaint()
            self._zuruecksetzen()
            self._meldung("Nächsten Schacht anklicken oder mit Esc beenden. "
                          "Beim Beenden fragt QGIS nach dem Speichern der eigenen Bearbeitung.")
        finally:
            self._fertig_aktiv = False

    def _zuruecksetzen(self):
        self.fid = self.pk = self.alt = self.vertex = None
        self.teile = []
        self.vorschau.reset(QgsWkbTypes.LineGeometry)
        self.markierung.reset(QgsWkbTypes.PointGeometry)

    def deactivate(self):
        self._zuruecksetzen()
        super().deactivate()

    def dispose(self):
        self._zuruecksetzen()
        for item in (self.vorschau, self.markierung):
            self.canvas_ref.scene().removeItem(item)
