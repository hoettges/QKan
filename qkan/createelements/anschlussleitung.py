"""Gemeinsame, nur lesende Netzzuordnung für die Anschlussleitungswerkzeuge."""

from qgis.core import (
    QgsFeatureRequest, QgsGeometry, QgsProject,
    QgsRectangle, QgsUnitTypes, QgsWkbTypes, NULL,
)
from qgis.PyQt.QtWidgets import QMessageBox
from qgis.utils import iface

from qkan.inspektion.datenquelle import layer_finden
from .datenquelle import datenquelle_des_projekts

TOLERANZ = 0.05  # Meter, wie bei der Anschlusszuordnung in QKan


def warnung(text):
    QMessageBox.warning(iface.mainWindow(), "QKan – Anschlussleitung", text)


def text(wert):
    return "" if (wert is None or wert == NULL) else str(wert).strip()


def attribut(feature, feld):
    return feature[feld] if feld in feature.fields().names() else None


def netzlayer():
    """Nur die eindeutige Quelle des eigentlichen HA-Bearbeitungslayers verwenden."""
    projekt = QgsProject.instance()
    quelle = datenquelle_des_projekts(
        projekt, ("anschlussleitungen",), tabellen_direkt_pruefen=False
    )
    if quelle is None:
        raise ValueError("Kein eindeutiger Layer 'HA-Leitungen' gefunden.")
    leitung = layer_finden(projekt, "anschlussleitungen", quelle)
    haltung = layer_finden(projekt, "haltungen", quelle)
    ha_schacht = layer_finden(projekt, "anschlussschaechte", quelle)
    if haltung is None or ha_schacht is None:
        raise ValueError("Die zugehörigen Layer 'Haltungen' und 'HA-Schächte' müssen geladen sein.")
    # HA-Leitungen.qml verknüpft schoben/schunten mit HA-Schächten.
    knoten = [ha_schacht]
    if (leitung.crs().mapUnits() != QgsUnitTypes.DistanceMeters
            or any(l.crs() != leitung.crs() for l in [haltung, *knoten])):
        raise ValueError("Die QKan-Bearbeitungslayer benötigen dasselbe metrische Koordinatensystem.")
    if leitung.wkbType() != QgsWkbTypes.LineString:
        raise ValueError("Das Werkzeug unterstützt die QKan-Standardgeometrie LINESTRING (2D).")
    return leitung, haltung, knoten


def linienpunkte(geom):
    if geom.isNull() or geom.isEmpty() or geom.wkbType() != QgsWkbTypes.LineString:
        raise ValueError("Nur einfache 2D-Anschlussleitungen können bearbeitet werden.")
    punkte = geom.asPolyline()
    if len(punkte) < 2:
        raise ValueError("Die Leitung benötigt mindestens zwei Stützpunkte.")
    return punkte


def versetztes_ende(geom, index, ziel):
    """Kopie erstellen, genau einen Endpunkt verändern und Invariante prüfen."""
    vorher = linienpunkte(geom)
    if index not in (0, len(vorher) - 1):
        raise ValueError("Nur Anfang oder Ende können verschoben werden.")
    nachbar = vorher[1 if index == 0 else index - 1]
    if ziel == nachbar or ziel == vorher[-1 if index == 0 else 0]:
        raise ValueError("Der neue Endpunkt darf nicht auf dem Nachbar- oder Gegenpunkt liegen.")
    neu = QgsGeometry(geom)
    if not neu.moveVertex(ziel.x(), ziel.y(), index):
        raise ValueError("Der Endpunkt konnte nicht verschoben werden.")
    nachher = linienpunkte(neu)
    if (len(nachher) != len(vorher) or nachher[index] != ziel
            or any(a != b for i, (a, b) in enumerate(zip(vorher, nachher)) if i != index)):
        raise ValueError("Die unveränderten Stützpunkte konnten nicht garantiert werden.")
    return neu


def _nahe_features(layer, punkt):
    rect = QgsRectangle(punkt.x() - TOLERANZ, punkt.y() - TOLERANZ,
                        punkt.x() + TOLERANZ, punkt.y() + TOLERANZ)
    pg = QgsGeometry.fromPointXY(punkt)
    for feature in layer.getFeatures(QgsFeatureRequest().setFilterRect(rect)):
        geom = feature.geometry()
        if not geom.isEmpty() and 0 <= geom.distance(pg) <= TOLERANZ:
            yield feature, geom


def _haltung_am_punkt(layer, punkt, bevorzugt=""):
    treffer = []
    for feature, geom in _nahe_features(layer, punkt):
        name = text(attribut(feature, "haltnam"))
        station = geom.lineLocatePoint(QgsGeometry.fromPointXY(punkt))
        if name and station >= 0:
            treffer.append((name, float(station), float(geom.length())))
    benannt = [t for t in treffer if t[0] == bevorzugt]
    if len(benannt) == 1:
        return benannt[0]
    if len(treffer) > 1:
        raise ValueError("Mehrere Haltungen am Endpunkt. Bitte einen eindeutigen Anschlusspunkt wählen.")
    return treffer[0] if treffer else None


def _schacht_am_punkt(layer, punkt, bevorzugt=""):
    namen = {text(attribut(feature, "schnam"))
             for l in layer for feature, _ in _nahe_features(l, punkt)} - {""}
    if bevorzugt in namen:
        return bevorzugt
    if len(namen) > 1:
        raise ValueError("Mehrere Schächte am Endpunkt. Bitte einen eindeutigen Punkt wählen.")
    return next(iter(namen), None)


def _station(treffer, bisher=None, alt=None):
    """Neue Urstation gegen Fließrichtung; ältere Bestände ggf. abweichend."""
    _, von_start, laenge = treffer
    if alt is not None and bisher is not None and bisher != NULL:
        try:
            _, alt_start, alt_laenge = alt
            if abs(float(bisher) - alt_start) < abs(float(bisher) - (alt_laenge - alt_start)):
                return round(von_start, 3)
        except (TypeError, ValueError):
            pass
    return round(max(0.0, laenge - von_start), 3)


def _endattribute(punkt, index, schachtname):
    suffix = "ob" if index == 0 else "un"
    return {f"xsch{suffix}": punkt.x(), f"ysch{suffix}": punkt.y(),
            "schoben" if index == 0 else "schunten": schachtname}


def attribute_neu(geom, haltung, knoten):
    punkte = linienpunkte(geom)
    start, ende = punkte[0], punkte[-1]
    a, b = _haltung_am_punkt(haltung, start), _haltung_am_punkt(haltung, ende)
    if a and b:
        raise ValueError("Beide Endpunkte liegen auf Haltungen. Die Elternhaltung wäre nicht eindeutig.")
    parent = a or b
    attrs = {"laenge": round(geom.length(), 3)}
    attrs.update(_endattribute(start, 0, _schacht_am_punkt(knoten, start)))
    attrs.update(_endattribute(ende, -1, _schacht_am_punkt(knoten, ende)))
    if parent:
        attrs.update(haltnam=parent[0], urstation=_station(parent))
    return attrs


def attribute_versetzt(feature, neu, index, haltung, knoten):
    """Nur geometrieabhängige Daten des bewegten Endes und Länge aktualisieren."""
    altpunkte = linienpunkte(feature.geometry())
    neuepunkte = linienpunkte(neu)
    gegen = -1 if index == 0 else 0
    altname = text(attribut(feature, "haltnam"))
    schachtfeld = "schoben" if index == 0 else "schunten"
    attrs = _endattribute(neuepunkte[index], index,
                          _schacht_am_punkt(knoten, neuepunkte[index],
                                           text(attribut(feature, schachtfeld))))
    attrs["laenge"] = round(neu.length(), 3)
    # Das gegenüberliegende Ende und dessen Anschlussdaten bleiben erhalten.
    gegen_h = _haltung_am_punkt(haltung, altpunkte[gegen], altname)
    alt_h = _haltung_am_punkt(haltung, altpunkte[index], altname)
    neu_h = _haltung_am_punkt(haltung, neuepunkte[index], altname)
    if altname:
        gegen_passend = bool(gegen_h and gegen_h[0] == altname)
        bewegt_passend = bool(alt_h and alt_h[0] == altname)
        if gegen_passend and bewegt_passend:
            raise ValueError("Die Elternhaltung ist beiden Enden zugeordnet. Bitte Anschlussdaten prüfen.")
        if gegen_passend:
            if neu_h:
                raise ValueError("Das freie Ende würde ebenfalls an eine Haltung angeschlossen.")
            return attrs
        if not bewegt_passend:
            # Bestehende abweichende Bestandszuordnung nicht automatisch überschreiben.
            raise ValueError("Die bisherige Elternhaltung ist geometrisch nicht eindeutig. Bitte Anschlussdaten prüfen.")
    elif gegen_h:
        if neu_h:
            raise ValueError("Beide Endpunkte würden auf Haltungen liegen.")
        # Freies Ende bewegen, fehlende Elternzuordnung am Gegenende nicht ändern.
        return attrs
    if neu_h:
        attrs.update(haltnam=neu_h[0],
                     urstation=_station(neu_h, attribut(feature, "urstation"),
                                        alt_h if altname and alt_h and alt_h[0] == altname else None))
    elif altname:
        attrs.update(haltnam=None, urstation=None)
    return attrs


def feldwerte(layer, attrs):
    """Nur im realen Datenbankschema vorhandene Felder verwenden."""
    return {layer.fields().indexFromName(name): wert for name, wert in attrs.items()
            if layer.fields().indexFromName(name) >= 0}
