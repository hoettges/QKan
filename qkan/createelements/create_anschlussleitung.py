"""Erfasst Anschlussleitungen mit dem QGIS-Digitalisierungswerkzeug."""

from pathlib import Path

from qgis.gui import QgsMapToolCapture, QgsMapToolDigitizeFeature
from qgis.core import QgsEditFormConfig, QgsFeature, QgsProject
from qgis.utils import iface

from .anschlussleitung import (_haltung_am_punkt, _station, feldwerte,
                              linienpunkte, text, warnung)


class AnschlussleitungErstellen(QgsMapToolDigitizeFeature):
    """Nutzt QGIS-Fangoptionen, Zwischenstützpunkte und das bestehende Formular."""

    def __init__(self, layer, haltung, knoten):
        super().__init__(iface.mapCanvas(), iface.cadDockWidget(),
                         QgsMapToolCapture.CaptureLine)
        self._layer = layer
        self.haltung = haltung
        self.knoten = knoten
        self.layer_id = layer.id()
        self.setLayer(layer)
        self.digitizingCompleted.connect(self._fertig)
        self._fertig_aktiv = False

    def _fertig(self, feature):
        if self._fertig_aktiv or iface.mapCanvas().mapTool() is not self:
            return
        self._fertig_aktiv = True
        try:
            if QgsProject.instance().mapLayer(self.layer_id) is not self._layer:
                return
            if not self._layer.isEditable():
                raise ValueError("Der Layer ist nicht mehr im Bearbeitungsmodus.")
            geom = feature.geometry()
            punkte = linienpunkte(geom)
            if geom.length() <= 0 or punkte[0] == punkte[-1]:
                raise ValueError("Bitte eine offene Anschlussleitung zeichnen.")
            # PR #63 ist maßgeblich für leitnam, haltnam, schoben und schunten.
            # Diese Felder nicht durch konkurrierende Vorgabewerte überschreiben.
            start, ende = punkte[0], punkte[-1]
            werte = dict(laenge=round(geom.length(), 3),
                         xschob=start.x(), yschob=start.y(),
                         xschun=ende.x(), yschun=ende.y())
            index = self._layer.fields().indexFromName("haltnam")
            if index >= 0:
                probe = QgsFeature(self._layer.fields())
                probe.setGeometry(geom)
                parent = text(self._layer.defaultValue(index, probe))
                if parent:
                    treffer = _haltung_am_punkt(self.haltung, ende, parent)
                    if treffer and treffer[0] == parent:
                        werte["urstation"] = _station(treffer)
            attrs = feldwerte(self._layer, werte)
            # Den lokalen Formularpfad wie bei den übrigen Elementwerkzeugen setzen.
            # Ältere Projekte können noch einen fremden oder ungültigen Pfad enthalten.
            formular = Path(__file__).resolve().parents[1] / "forms" / "qkan_anschlussleitungen.ui"
            if not formular.is_file():
                raise ValueError("Das QKan-Formular für Anschlussleitungen fehlt.")
            config = self._layer.editFormConfig()
            config.setUiForm(str(formular))
            config.setLayout(QgsEditFormConfig.UiFileLayout)
            config.setSuppress(QgsEditFormConfig.SuppressOff)
            self._layer.setEditFormConfig(config)

            # Native QGIS-Funktion: Standardwerte, Formular, Validierung und Abbruch.
            # Keine direkte SQL-Änderung und kein automatisches Speichern anderer Änderungen.
            iface.vectorLayerTools().addFeature(
                self._layer, attrs, geom, iface.mainWindow(), True, False
            )
        except (ValueError, RuntimeError) as err:
            warnung(str(err))
        finally:
            # Wie bei der nativen Haltungserfassung bleibt das Werkzeug für
            # weitere Leitungen aktiv. Werkzeugwechsel/Esc beendet die Sitzung.
            self._fertig_aktiv = False
