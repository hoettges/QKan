"""Ermittelt die Datenquelle der QKan-Bearbeitungslayer ohne Auswahldialog."""

from qkan.inspektion.datenquelle import (
    datenquelle_hat_tabellen,
    layerdaten,
    layer_finden,
)


_BEARBEITUNGSLAYER = {
    "schaechte": ("Schächte",),
    "haltungen": ("Haltungen",),
    "anschlussleitungen": ("HA-Leitungen", "Anschlussleitungen"),
}


def datenquelle_des_projekts(
    projekt, erforderliche_tabellen, bevorzugte_datenquelle=None,
    *, tabellen_direkt_pruefen=True,
):
    """Verwendet ausschließlich die Quelle des eigentlichen Bearbeitungslayers.

    Die erste erforderliche Tabelle bezeichnet das zu bearbeitende Objekt.
    Andere geladene Datenbanken sind keine Auswahlkandidaten. Bei mehrdeutigen
    Bearbeitungslayern wird keine Datenquelle geraten. Ein aktives Werkzeug
    bleibt an seine bisherige Datenquelle gebunden.
    """
    tabellen = tuple(dict.fromkeys(erforderliche_tabellen))
    if not tabellen or tabellen[0] not in _BEARBEITUNGSLAYER:
        return None

    tabelle = tabellen[0]
    kandidaten = set()
    for name in _BEARBEITUNGSLAYER[tabelle]:
        for layer in projekt.mapLayersByName(name):
            daten = layerdaten(layer)
            if daten is not None and daten[0] == tabelle:
                kandidaten.add(daten[1])

    if bevorzugte_datenquelle is not None:
        if bevorzugte_datenquelle not in kandidaten:
            return None
        quelle = bevorzugte_datenquelle
    elif len(kandidaten) == 1:
        quelle = next(iter(kandidaten))
    else:
        return None

    if layer_finden(projekt, tabelle, quelle) is None:
        return None
    if tabellen_direkt_pruefen and not datenquelle_hat_tabellen(quelle, tabellen):
        return None
    return quelle
