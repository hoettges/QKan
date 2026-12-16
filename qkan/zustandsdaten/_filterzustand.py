from qgis.core import QgsProject
from qgis.gui import QgsMapToolIdentifyFeature
from qgis.PyQt.QtCore import QVariant, QDate, QDateTime, Qt, QTimer

from qkan import QKan
from qkan import enums

from qkan.utils import get_logger

logger = get_logger("QKan.selection")

INSPEKTION_LAYER = [enums.LAYERBEZ.ZUSTAND_HALTUNGEN.value,
                 enums.LAYERBEZ.ZUSTAND_SCHAECHTE.value,
                 enums.LAYERBEZ.ZUSTAND_HA_LEITUNGEN.value,]
SCHADEN_LAYER = [enums.LAYERBEZ.EINZELSCHAEDEN_HALTUNGEN.value,
                 enums.LAYERBEZ.EINZELSCHAEDEN_SCHAECHTE.value,
                 enums.LAYERBEZ.EINZELSCHAEDEN_HA_LEITUNGEN.value]

FIELD_INSPEKTION = {enums.LAYERBEZ.ZUSTAND_HALTUNGEN.value: "haltnam",
                enums.LAYERBEZ.ZUSTAND_SCHAECHTE.value: "schnam",
                enums.LAYERBEZ.ZUSTAND_HA_LEITUNGEN.value: "leitnam"}
FIELD_SCHADEN = {enums.LAYERBEZ.ZUSTAND_HALTUNGEN.value: "untersuchhal",
                enums.LAYERBEZ.ZUSTAND_SCHAECHTE.value: "untersuchsch",
                enums.LAYERBEZ.ZUSTAND_HA_LEITUNGEN.value: "untersuchleit"}

FELD_ID = "id"
FELD_DATUM = "untersuchtag"

INSPEKTION_LYRS = []
ZUSTAND_LYRS = []

def aktivieren(
        selected_object=False,
        selected_id=False,
        selected_inspektionsdatum=False,
        selected_aktuell=False
):
    iface = QKan.instance.iface
    canvas = iface.mapCanvas()
    if QKan.filtertool is not None and canvas.mapTool() is QKan.filtertool:
        return  # bereits aktiv
    QKan.filterprevious = canvas.mapTool()
    if selected_object or selected_id or selected_inspektionsdatum:
        QKan.filtertool = ZustandKlickTool(canvas, selected_object, selected_id, selected_inspektionsdatum, selected_aktuell)
        canvas.setMapTool(QKan.filtertool)
        iface.messageBar().pushInfo("Filter", "Klick-Werkzeug aktiviert. Zum Beenden Rechte-Maustaste drücken.")
    else:
        ZustandKlickTool(canvas, selected_aktuell=selected_aktuell).filter_setzen(None, None)

def deaktivieren(filter_entfernen=True):
    iface = QKan.instance.iface
    canvas = iface.mapCanvas()
    if QKan.filtertool is None:
        return
    if canvas.mapTool() is QKan.filtertool:
        if QKan.filterprevious is not None:
            canvas.setMapTool(QKan.filterprevious)
        else:
            canvas.unsetMapTool(QKan.filtertool)
    QKan.filtertool.deleteLater()
    QKan.filtertool = None
    QKan.filterprevious = None
    if filter_entfernen:
        filter_zuruecksetzen()
    iface.messageBar().pushInfo("Filter", "Klick-Werkzeug deaktiviert")

def filter_zuruecksetzen():
    for lyr in INSPEKTION_LYRS:
        lyr.setSubsetString("")
    iface = QKan.instance.iface
    iface.mapCanvas().refresh()


class ZustandKlickTool(QgsMapToolIdentifyFeature):
    def __init__(self,
                 canvas,
                 selected_object = False,
                 selected_id = False,
                 selected_inspektionsdatum = False,
                 selected_aktuell = False
                 ):
        super().__init__(canvas)

        self.selected_object = selected_object
        self.selected_id = selected_id
        self.selected_inspektionsdatum = selected_inspektionsdatum
        self.selected_aktuell = selected_aktuell

        global INSPEKTION_LYRS
        global ZUSTAND_LYRS

        ZUSTAND_LYRS = [self._layer(lyrnam) for lyrnam in INSPEKTION_LAYER]     # hier wird geklickt
        INSPEKTION_LYRS = [self._layer(lyrnam) for lyrnam in SCHADEN_LAYER]     # hier wird gefiltert


    def filter_setzen(self, feature, layername):
        iface = QKan.instance.iface
        if self.selected_aktuell and not self.selected_object and not self.selected_inspektionsdatum:
            conds = [self._bedingung(FELD_ID, 1)]
        else:
            conds = [self._bedingung(FELD_ID,
                                     feature[FELD_ID])] if self.selected_id else []
            conds += [self._bedingung(FELD_DATUM,
                                      feature[FELD_DATUM])] if self.selected_inspektionsdatum else []
            conds += [self._bedingung(FIELD_SCHADEN[layername],
                                      feature[FIELD_INSPEKTION[layername]])] if self.selected_object else []
        expr = ' AND '.join(conds)
        iface.messageBar().pushInfo("Filter", expr)
        for lyr in INSPEKTION_LYRS:
            if not lyr.setSubsetString(expr):
                iface.messageBar().pushWarning(
                    "Filter", f"Filter für '{lyr.name()}' fehlgeschlagen: {expr}")
        iface.messageBar().pushInfo("Filter", expr)
        iface.mapCanvas().refresh()

    def _layer(self, name):
        layers = QgsProject.instance().mapLayersByName(name)
        return layers[0] if layers else None

    def _sql_literal(self, value):
        """Wert als SQL-Literal für setSubsetString (mit Escaping)."""
        if value is None or value == QVariant():
            return None
        if isinstance(value, (QDate, QDateTime)):
            if not value.isValid():
                return None
            return "'" + value.toString("yyyy-MM-dd") + "'"
        if isinstance(value, bool):
            return "1" if value else "0"
        if isinstance(value, (int, float)):
            return str(value)
        return "'" + str(value).replace("'", "''") + "'"

    def _bedingung(self, feld, value):
        lit = self._sql_literal(value)
        fq = '"{}"'.format(feld)
        return "{} IS NULL".format(fq) if lit is None else "{} = {}".format(fq, lit)

    def canvasPressEvent(self, event):
        global INSPEKTION_LYRS
        global ZUSTAND_LYRS
        if event.button() == Qt.RightButton:
            event.accept()
            # verzögert beenden, damit das Werkzeug nicht innerhalb seines eigenen Events gelöscht wird
            QTimer.singleShot(0, deaktivieren)
            return
        if event.button() != Qt.LeftButton:
            return
        res = self.identify(event.x(), event.y(), ZUSTAND_LYRS, self.LayerSelection)
        if res:
            self.filter_setzen(res[0].mFeature, res[0].mLayer.name())


class Filter:
    def __init__(self,
                 selected_object = False,
                 selected_id = False,
                 selected_inspektionsdatum = False,
                 selected_aktuell = False
                 ):
        self.selected_object = selected_object
        self.selected_id = selected_id
        self.selected_inspektionsdatum = selected_inspektionsdatum
        self.selected_aktuell = selected_aktuell

        QKan.filtertool = None
        QKan.filterprevious = None

    def filter_off(self):
        """Alle Zustandsdaten anzeigen"""
        filter_zuruecksetzen()

    def filter_set(self):
        """Zustandsdaten nach gewählten Kriterien gefiltert anzeigen"""
        aktivieren(self.selected_object, self.selected_id, self.selected_inspektionsdatum, self.selected_aktuell)

    def release_filter(self):
        """Filter deaktivieren"""
        deaktivieren()
