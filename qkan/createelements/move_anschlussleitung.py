"""Versetzt ausschließlich den explizit gewählten Anfang oder das Ende."""

from math import hypot

from qgis.PyQt.QtCore import Qt, QPoint
from qgis.PyQt.QtGui import QColor
from qgis.core import (QgsFeatureRequest, QgsGeometry, QgsPointXY, QgsProject,
                       QgsRectangle, QgsWkbTypes)
from qgis.gui import QgsMapToolAdvancedDigitizing, QgsRubberBand
from qgis.utils import iface

from .anschlussleitung import (attribute_versetzt, feldwerte, linienpunkte,
                              versetztes_ende, warnung)


class AnschlussleitungVersetzen(QgsMapToolAdvancedDigitizing):
    """Zwei Klicks: vorhandenes Linienende wählen, neue Position setzen."""

    def __init__(self, layer, haltung, knoten):
        canvas = iface.mapCanvas()
        super().__init__(canvas, iface.cadDockWidget())
        self.setAdvancedDigitizingAllowed(True)
        self.setAutoSnapEnabled(True)
        self.canvas_ref = canvas
        self._layer = layer
        self.haltung = haltung
        self.knoten = knoten
        self.layer_id = layer.id()
        self.auswahl = None
        self.vorschau = QgsRubberBand(self.canvas_ref, QgsWkbTypes.LineGeometry)
        self.vorschau.setColor(QColor(220, 100, 25, 210))
        self.vorschau.setWidth(3)
        self.markierung = QgsRubberBand(self.canvas_ref, QgsWkbTypes.PointGeometry)
        self.markierung.setColor(QColor(220, 100, 25, 230))
        self.markierung.setIconSize(12)
        self.setCursor(Qt.CrossCursor)

    def activate(self):
        super().activate()
        iface.messageBar().pushMessage("QKan", "Anfang oder Ende einer Anschlussleitung anklicken.", duration=5)

    def _layer_ok(self):
        return (QgsProject.instance().mapLayer(self.layer_id) is self._layer
                and self._layer.isEditable())

    def _ende_waehlen(self, event):
        # Suchradius in Bildschirm-Pixeln, auch bei anderem Karten-CRS.
        pos = event.originalPixelPoint()
        ecken = [self.toMapCoordinates(pos + QPoint(dx, dy))
                  for dx in (-10, 10) for dy in (-10, 10)]
        rect = QgsRectangle(min(p.x() for p in ecken), min(p.y() for p in ecken),
                            max(p.x() for p in ecken), max(p.y() for p in ecken))
        rect = self.toLayerCoordinates(self._layer, rect)
        treffer = []
        for feature in self._layer.getFeatures(QgsFeatureRequest().setFilterRect(rect)):
            geom = feature.geometry()
            try:
                punkte = linienpunkte(geom)
            except ValueError:
                continue
            for index in (0, len(punkte) - 1):
                pixel = self.toCanvasCoordinates(self.toMapCoordinates(self._layer, punkte[index]))
                abstand = hypot(pixel.x() - pos.x(), pixel.y() - pos.y())
                if abstand <= 10:
                    treffer.append((abstand, feature.id(), index, QgsGeometry(geom)))
        treffer.sort(key=lambda t: t[0])
        if not treffer:
            iface.messageBar().pushWarning("QKan", "Bitte direkt auf einen Leitungsendpunkt klicken.")
            return
        if len(treffer) > 1 and treffer[1][0] - treffer[0][0] <= 1:
            iface.messageBar().pushWarning("QKan", "Endpunkt nicht eindeutig. Bitte weiter hineinzoomen.")
            return
        _, fid, index, geom = treffer[0]
        self.auswahl = fid, index, geom
        self.vorschau.setToGeometry(geom, self._layer)
        self.markierung.setToGeometry(QgsGeometry.fromPointXY(linienpunkte(geom)[index]), self._layer)
        bezeichnung = "Anfang" if index == 0 else "Ende"
        iface.messageBar().pushMessage("QKan", f"{bezeichnung} gewählt – neue Position anklicken.", duration=5)

    def cadCanvasMoveEvent(self, event):
        if self.auswahl is None or not self._layer_ok():
            return
        _, index, alt = self.auswahl
        try:
            ziel = self.toLayerCoordinates(self._layer, event.mapPoint())
            neu = versetztes_ende(alt, index, ziel)
            self.vorschau.setToGeometry(neu, self._layer)
            self.markierung.setToGeometry(QgsGeometry.fromPointXY(ziel), self._layer)
        except (ValueError, RuntimeError):
            pass

    def cadCanvasReleaseEvent(self, event):
        if event.button() == Qt.RightButton:
            self._beenden()
            return
        if event.button() != Qt.LeftButton:
            return
        if not self._layer_ok():
            self._beenden()
            warnung("Der Bearbeitungslayer steht nicht mehr zur Verfügung.")
            return
        try:
            if self.auswahl is None:
                self._ende_waehlen(event)
                return
            fid, index, alt = self.auswahl
            feature = self._layer.getFeature(fid)
            if not feature.isValid() or feature.geometry().asWkb() != alt.asWkb():
                raise ValueError("Die Leitung wurde zwischenzeitlich verändert. Bitte erneut auswählen.")
            ziel = self.toLayerCoordinates(self._layer, event.mapPoint())
            if ziel == linienpunkte(alt)[index]:
                self._zuruecksetzen()
                return
            neu = versetztes_ende(alt, index, ziel)
            attrs = feldwerte(self._layer, attribute_versetzt(feature, neu, index, self.haltung, self.knoten))
            # Eine einzige rückgängig machbare Bearbeitungsoperation; kein anderer Layer.
            self._layer.beginEditCommand("Anschlussleitungsende versetzen")
            try:
                if not self._layer.changeGeometry(fid, neu, True):
                    raise ValueError("Die Geometrie konnte nicht geändert werden.")
                for feld, wert in attrs.items():
                    if not self._layer.changeAttributeValue(fid, feld, wert, feature[feld], True):
                        raise ValueError("Die Anschlussattribute konnten nicht aktualisiert werden.")
                if self._layer.getFeature(fid).geometry().asWkb() != neu.asWkb():
                    raise ValueError("Die Geometrie wurde unerwartet verändert; die Bearbeitung wird zurückgesetzt.")
            except Exception:
                self._layer.destroyEditCommand()
                raise
            else:
                self._layer.endEditCommand()
            self._layer.triggerRepaint()
            self._zuruecksetzen()
            iface.messageBar().pushMessage("QKan", "Nächsten Leitungsendpunkt anklicken oder mit Esc beenden.", duration=5)
        except (ValueError, RuntimeError) as err:
            self._zuruecksetzen()
            warnung(str(err))

    def keyPressEvent(self, event):
        if event.key() == Qt.Key_Escape:
            self._beenden()
            event.accept()
        else:
            super().keyPressEvent(event)

    def _zuruecksetzen(self):
        self.auswahl = None
        self.vorschau.reset(QgsWkbTypes.LineGeometry)
        self.markierung.reset(QgsWkbTypes.PointGeometry)

    def _beenden(self):
        if self.canvas_ref.mapTool() is self:
            iface.actionPan().trigger()

    def deactivate(self):
        self._zuruecksetzen()
        super().deactivate()

    def dispose(self):
        self._zuruecksetzen()
        for item in (self.vorschau, self.markierung):
            self.canvas_ref.scene().removeItem(item)
