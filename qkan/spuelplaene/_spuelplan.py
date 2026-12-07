
from qkan import enums
from qkan.database.dbfunc import DBConnection
from qkan.utils import get_logger, QkanUserError

from qgis.core import (
    QgsProject,
    QgsVectorLayer,
    QgsGeometry,
)
from qgis.utils import iface
from PyQt5.QtWidgets import QAction
from datetime import datetime, date, timedelta
from qgis.core import *
from qgis.utils import iface
import networkx as nx
from qkan import QKan

from qgis.PyQt.QtCore import (
    Qt,
    QDate,
    QTime,
    QVariant
)

from qgis.PyQt.QtWidgets import (
    QDialog,
    QVBoxLayout,
    QHBoxLayout,
    QGridLayout,
    QLabel,
    QPushButton,
    QComboBox,
    QSpinBox,
    QDoubleSpinBox,
    QDateEdit,
    QTimeEdit,
    QCheckBox,
    QProgressBar,
    QMessageBox,
    QGroupBox
)
from qgis.core import (
    QgsProject,
    QgsVectorLayer,
    QgsField,
    QgsFeature,
    QgsSymbol,
    QgsRendererCategory,
    QgsCategorizedSymbolRenderer
)
from qgis.PyQt.QtGui import QColor

import pandas as pd
import geopandas as gpd

from collections import defaultdict, deque
from qgis.core import (
    QgsProject, QgsVectorLayer, QgsFeature,
    QgsField, QgsWkbTypes
)
from qgis.PyQt.QtCore import QVariant


logger = get_logger("QKan.spuelplan")


class Spuel:
    def __init__(self, db_qkan: DBConnection,start, ende, interval, teams, arbeitszeit, hauptkanal):
        self.db_qkan = db_qkan
        # self.check_cb = check_cb
        self.start_date = start
        self.end_date = ende

        self.interval= interval
        self.teams = teams
        self.arbeitszeit = arbeitszeit*60
        self.hauptkanal = hauptkanal
        self.tage_woche = 4

    def run(self):
        start_date = self.start_date.toPyDate()
        end_date = self.end_date.toPyDate()
        interval = int(self.interval)

        # SQLite-Datumsformat
        start_sql = start_date.strftime("%Y-%m-%d")

        if QKan.config.selections.selectedObjects:
            select_s = []
            select_h = []

            sql = f"""
                                SELECT
                                pk
                                from sel_schaechte
                             """

            if not self.db_qkan.sql(sql, "db_qkan: spuelplan"):
                return


            for attr in self.db_qkan.fetchall():
                select_s.append(attr[0])

            sql = f"""
                                            SELECT
                                            pk
                                            from sel_haltungen
                                         """

            if not self.db_qkan.sql(sql, "db_qkan: spuelplan"):
                return

            for attr in self.db_qkan.fetchall():
                select_h.append(attr[0])

            #select_s_t = tuple(select_s)

            #select_h_t = tuple(select_h)

            select_s_t = str(tuple(select_s)).replace(",)", ")")
            select_h_t = str(tuple(select_h)).replace(",)", ")")


            self.abfrage_s_and = f"AND schaechte.pk in {select_s_t}"

            self.abfrage_s_where = f"WHERE schaechte.pk in {select_s_t}"

            self.abfrage_h_and = f"AND h.pk in {select_h_t}"

            self.abfrage_h_where = f"WHERE h.pk in {select_h_t}"

            #self.abfrage_h_sub_and = f"AND h.pk IN {select_h_t}"

        else:
            self.abfrage_s_and = ""
            self.abfrage_s_where = ""
            self.abfrage_h_and = ""
            self.abfrage_h_where = ""
            self.abfrage_h_sub_an = ""

        sql = f"""
        WITH reinigung AS (
            SELECT
                kr.*,
                /* 01.09.2026 wird zu 2026-09-01 */
                CASE
                    WHEN kr.reinigungsdatum IS NOT NULL
                         AND length(trim(kr.reinigungsdatum)) = 10
                    THEN date(
                        substr(trim(kr.reinigungsdatum), 7, 4) || '-' ||
                        substr(trim(kr.reinigungsdatum), 4, 2) || '-' ||
                        substr(trim(kr.reinigungsdatum), 1, 2)
                    )
                    ELSE NULL
                END AS reinigungsdatum_sql
            FROM kanalreinigung AS kr
        ),
        max_datum AS (
            SELECT haltnam, MAX(reinigungsdatum_sql) AS max_datum
            FROM reinigung
            WHERE reinigungsdatum_sql IS NOT NULL
            GROUP BY haltnam
        ),
        max_pk AS (
            SELECT r.haltnam, MAX(r.pk) AS max_pk
            FROM reinigung AS r
            INNER JOIN max_datum AS m
                ON m.haltnam = r.haltnam
               AND m.max_datum = r.reinigungsdatum_sql
            GROUP BY r.haltnam
        ),
        letzte_reinigung AS (
            SELECT r.*
            FROM reinigung AS r
            INNER JOIN max_pk AS p
                ON p.haltnam = r.haltnam
               AND p.max_pk = r.pk
        )

        SELECT
            /* ---------------- HALTUNG ---------------- */
            h.pk, h.haltnam, h.schoben, h.schunten, h.hoehe, h.breite,
            h.laenge, h.aussendurchmesser, h.sohleoben, h.sohleunten,
            h.baujahr, h.eigentum, h.teilgebiet, h.strasse, h.profilnam,
            h.entwart, h.abflussart, h.material, h.profilauskleidung,
            h.innenmaterial, h.ks, h.haltungstyp, h.simstatus, h.rwanschluss,
            h.druckdicht, h.xschob, h.yschob, h.xschun, h.yschun, h.kommentar,
            AsWKT(h.geom) AS geom,
            h.spuelintervall,

            /* ------------- LETZTE REINIGUNG ------------- */
            lr.reinigungsdatum, lr.ablagerungen, lr.reinigungszeit,
            lr.fahrer, lr.beifahrer, lr.bemerkung, lr.kontrolle,

            /* ---------------- FÄLLIG AM ---------------- */
            CASE
                WHEN lr.reinigungsdatum_sql IS NULL THEN '{start_sql}'
                ELSE date(
                    lr.reinigungsdatum_sql,
                    '+' || (h.spuelintervall) || ' months'
                )
            END AS faellig_am,

            /* ------- TAGE SEIT LETZTER REINIGUNG ------- */
            CASE
                WHEN lr.reinigungsdatum_sql IS NULL THEN NULL
                ELSE CAST(
                    julianday('{start_sql}') - julianday(lr.reinigungsdatum_sql)
                    AS INTEGER
                )
            END AS tage_seit,

            /* ------------- PRIORITÄTSWERT ------------- */
            CASE
                /* Noch nie gereinigt */
                WHEN lr.reinigungsdatum_sql IS NULL THEN 100

                /* Überfällig + Ablagerungen */
                WHEN julianday('{start_sql}') - julianday(lr.reinigungsdatum_sql)
                         > h.sp_tage
                     AND lower(trim(COALESCE(lr.ablagerungen, '')))
                         IN ('wahr', 'true', '1', 'ja')
                THEN 95

                /* Überfällig */
                WHEN julianday('{start_sql}') - julianday(lr.reinigungsdatum_sql)
                         > h.sp_tage
                THEN 90

                /* Ablagerungen + innerhalb 90 Tage fällig */
                WHEN (h.sp_tage - (julianday('{start_sql}')
                                   - julianday(lr.reinigungsdatum_sql))) <= 90
                     AND lower(trim(COALESCE(lr.ablagerungen, '')))
                         IN ('wahr', 'true', '1', 'ja')
                THEN 85

                /* Demnächst fällig */
                WHEN (h.sp_tage - (julianday('{start_sql}')
                                   - julianday(lr.reinigungsdatum_sql))) <= 90
                THEN 70

                /* Ablagerungen */
                WHEN lower(trim(COALESCE(lr.ablagerungen, '')))
                         IN ('wahr', 'true', '1', 'ja')
                THEN 85

                /* Mittlere Priorität */
                WHEN (h.sp_tage - (julianday('{start_sql}')
                                   - julianday(lr.reinigungsdatum_sql))) <= 180
                THEN 40

                /* Niedrig */
                ELSE 20
            END AS prioritaetswert,

            /* ---------------- PRIORITÄT ---------------- */
            CASE
                WHEN lr.reinigungsdatum_sql IS NULL THEN 'Noch nie gereinigt'

                WHEN julianday('{start_sql}') - julianday(lr.reinigungsdatum_sql)
                         > h.sp_tage
                     AND lower(trim(COALESCE(lr.ablagerungen, '')))
                         IN ('wahr', 'true', '1', 'ja')
                THEN 'Sehr hoch'

                WHEN julianday('{start_sql}') - julianday(lr.reinigungsdatum_sql)
                         > h.sp_tage
                THEN 'Überfällig'

                WHEN (h.sp_tage - (julianday('{start_sql}')
                                   - julianday(lr.reinigungsdatum_sql))) <= 90
                THEN
                    CASE
                        WHEN lower(trim(COALESCE(lr.ablagerungen, '')))
                             IN ('wahr', 'true', '1', 'ja')
                        THEN 'Hoch'
                        ELSE 'Demnächst fällig'
                    END

                WHEN lower(trim(COALESCE(lr.ablagerungen, '')))
                         IN ('wahr', 'true', '1', 'ja')
                THEN 'Hoch'

                WHEN (h.sp_tage - (julianday('{start_sql}')
                                   - julianday(lr.reinigungsdatum_sql))) <= 180
                THEN 'Mittel'

                ELSE 'Niedrig'
            END AS prioritaet

        FROM (
            SELECT *,
                   COALESCE(NULLIF(spuelintervall, 0), {interval}) AS sp_monate,
                   COALESCE(NULLIF(spuelintervall, 0), {interval}) * 30.4375 AS sp_tage
            FROM haltungen
        ) AS h
        LEFT JOIN letzte_reinigung AS lr
            ON lr.haltnam = h.haltnam

        WHERE
            h.haltnam IS NOT NULL
            {self.abfrage_h_and}

        ORDER BY
            prioritaetswert DESC,
            faellig_am ASC,
            h.haltnam ASC
        """
        print(sql)

        self.db_qkan.sql(
            sql
        )


        column_names=['pk','haltnam','schoben','schunten','hoehe','breite','laenge','aussendurchmesser','sohleoben','sohleunten',
                      'baujahr','eigentum','teilgebiet','strasse','profilnam','entwart','abflussart','material','profilauskleidung',
                      'innenmaterial', 'ks', 'haltungstyp', 'simstatus','rwanschluss','druckdicht','xschob','yschob','xschun',
                      'yschun','kommentar','geom', 'spuelintervall', 'reinigungsdatum','ablagerungen','reinigungszeit','fahrer','beifahrer',
                      'bemerkung','kontrolle','faellig_am','tage_seit','prioritaetswert','prioritaet']


        rows = self.db_qkan.fetchall()

        plan = self.create_plan(rows, interval, start_date, end_date, column_names)

        self.layer_entfernen()
        self.plan_in_db_schreiben(plan)

        cluster, einsatz, anz_schaechte = self.kanalreinigung_starten(plan)

        self.layer_laden()

        return plan, cluster, einsatz, anz_schaechte

    def create_plan(
            self,
            rows,
            interval_days,
            start_date,
            end_date,
            column_names
    ):
        """
        Erstellt den Spülplan aus dem SQL-Ergebnis.

        rows:
            Ergebnis der SQL-Abfrage.

        interval_days:
            Spülintervall in Tagen.

        start_date:
            Beginn des Planungszeitraums.

        end_date:
            Ende des Planungszeitraums.
        """

        start_date = self.to_date(
            start_date
        )

        end_date = self.to_date(
            end_date
        )

        if start_date is None:
            raise Exception(
                "Ungültiges Anfangsdatum."
            )

        if end_date is None:
            raise Exception(
                "Ungültiges Enddatum."
            )

        if end_date < start_date:
            raise Exception(
                "Das Enddatum muss nach "
                "dem Anfangsdatum liegen."
            )

        if interval_days <= 0:
            raise Exception(
                "Das Spülintervall muss größer "
                "als 0 sein."
            )

        records = []
        for row in rows:
            if isinstance(row, tuple):
                # Tuple in Dictionary umwandeln
                record = dict(zip(column_names, row))
            else:
                # Falls row bereits ein Dictionary ist
                record = row
            if record is not None:
                records.append(record)
        # Nur Haltungen, die bis zum Enddatum fällig sind
        vorher = len(records)
        records = [
            r for r in records
            if self.to_date(r.get("faellig_am")) is not None
               and self.to_date(r.get("faellig_am")) <= end_date
        ]
        logger.info(f"Spülplan: {len(records)} von {vorher} Haltungen "
                    f"bis {end_date} fällig.")

        if not records:
            raise Exception(
                "Im gewählten Zeitraum ist keine Haltung fällig. "
                "Prüfen Sie Enddatum und das Feld spuelintervall."
            )


        # SQL sortiert bereits nach Priorität.
        # Sicherheitshalber nochmals in Python sortieren.

        records.sort(
            key=lambda record: (
                -self.number(
                    record.get(
                        "prioritaetswert"
                    ),
                    0
                ),

                self.sort_date(
                    record.get(
                        "faellig_am"
                    )
                ),

                self.text(
                    record.get(
                        "haltnam"
                    )
                )
            )
        )

        # Reihenfolge vergeben

        for index, record in enumerate(
                records,
                start=1
        ):
            record[
                "reihenfolge"
            ] = index

        return records


    def text(
            self,
            value
    ):
        """
        Wandelt einen Wert sicher in Text um.
        """

        if value is None:
            return ""

        return str(
            value
        ).strip()

    def number(
            self,
            value,
            default=0
    ):
        """
        Wandelt einen Wert sicher in eine Zahl um.
        """

        if value is None:
            return default

        try:
            return float(
                value
            )

        except (
                TypeError,
                ValueError
        ):
            return default

    def to_date(
            self,
            value
    ):
        """
        Wandelt verschiedene Datumswerte
        in datetime.date um.
        """

        if value is None:
            return None

        if isinstance(
                value,
                datetime
        ):
            return value.date()

        if isinstance(
                value,
                date
        ):
            return value

        value = str(
            value
        ).strip()

        if not value:
            return None

        formats = (

            "%Y-%m-%d",

            "%Y-%m-%d %H:%M:%S",

            "%Y-%m-%d %H:%M",

            "%d.%m.%Y",

            "%d.%m.%Y %H:%M:%S",

            "%d.%m.%Y %H:%M",

            "%d/%m/%Y",

            "%d/%m/%Y %H:%M:%S",

            "%d/%m/%Y %H:%M",

            "%Y/%m/%d",

        )

        for fmt in formats:

            try:

                return datetime.strptime(
                    value,
                    fmt
                ).date()

            except ValueError:

                continue

        return None

    def sort_date(
            self,
            value
    ):
        """
        Liefert ein Datum für die Sortierung.
        """

        parsed = self.to_date(
            value
        )

        if parsed is None:
            return date.max

        return parsed


    # ==================================================
    # DATEN EINLESEN
    # ==================================================

    def daten_laden(self, plan):
        project = QgsProject.instance()

        layers = project.mapLayersByName('Haltungen')
        if not layers:
            raise QkanUserError(
                "Der Layer 'Haltungen' wurde im Projekt nicht gefunden.",
                "Einsatzplanung"
            )
        haltungen = layers[0]

        # Scores direkt aus dem Plan (statt aus dem Layer "Spülplan")
        scores = {
            str(r["pk"]): float(r["prioritaetswert"])
            for r in plan
            if r.get("pk") is not None and r.get("prioritaetswert") is not None
        }

        daten = {}

        for f in haltungen.getFeatures():

            hid = f["pk"]

            if hid is None or str(hid) not in scores:
                continue

            if f["schoben"] is None or f["schunten"] is None:
                continue

            breite = float(f["breite"] or 0)

            dauer = 30.0

            daten[hid] = {
                "oben": f["schoben"],
                "unten": f["schunten"],
                "breite": breite,
                "score": scores[str(hid)],
                "dauer": dauer,
                "geometry": f.geometry(),
                "attributes": f.attributes(),
                "haltnam": f["haltnam"],
                "straße": f["strasse"]
            }

        return haltungen, daten

    # ==================================================
    # NETZWERK AUFBAUEN
    # ==================================================

    def netzwerk_erstellen(self, daten):

        schacht_map = defaultdict(list)

        for hid, d in daten.items():
            schacht_map[d["oben"]].append(hid)
            schacht_map[d["unten"]].append(hid)

        return schacht_map

    # ==================================================
    # ZUSAMMENHÄNGENDE NETZGEBIETE ERMITTELN
    # ==================================================

    def netzgebiete_bilden(self, daten, schacht_map):

        besucht = set()
        gebiete = []

        for start in daten:

            if start in besucht:
                continue

            stack = [start]
            gebiet = []

            while stack:

                hid = stack.pop()

                if hid in besucht:
                    continue

                besucht.add(hid)
                gebiet.append(hid)

                d = daten[hid]

                for schacht in (d["oben"], d["unten"]):

                    for nachbar in schacht_map[schacht]:

                        if nachbar not in besucht:
                            stack.append(nachbar)

            gebiete.append(gebiet)

        return gebiete

    # ==================================================
    # HAUPTKANÄLE ERMITTELN
    # ==================================================

    def hauptkanaele_ermitteln(self, gebiet, daten):

        hauptkanaele = [
            hid for hid in gebiet
            if daten[hid]["breite"] >= self.hauptkanal
        ]

        return hauptkanaele

    # ==================================================
    # NEBENHALTUNGEN ZUORDNEN
    # ==================================================

    def nebenhaltungen_zuordnen(
            self,
            gebiet,
            hauptkanaele,
            daten,
            schacht_map
    ):

        haupt_set = set(hauptkanaele)

        # Mehrere Hauptkanäle:
        # Zuordnung über kürzesten Weg im Haltungsnetz.
        distanz = {}
        zuordnung = {}

        queue = deque()

        for hid in hauptkanaele:

            for schacht in (
                    daten[hid]["oben"],
                    daten[hid]["unten"]
            ):
                queue.append((schacht, hid, 0))

        besucht = set()

        while queue:

            schacht, haupt, tiefe = queue.popleft()

            if schacht in besucht:
                continue

            besucht.add(schacht)

            for hid in schacht_map[schacht]:

                if hid in haupt_set:
                    continue

                if hid not in distanz or tiefe < distanz[hid]:
                    distanz[hid] = tiefe
                    zuordnung[hid] = haupt

                d = daten[hid]

                anderer_schacht = (
                    d["unten"]
                    if d["oben"] == schacht
                    else d["oben"]
                )

                queue.append((
                    anderer_schacht,
                    haupt,
                    tiefe + 1
                ))

        return zuordnung

    # ==================================================
    # REINIGUNGSREIHENFOLGE
    # ==================================================

    def reinigungsreihenfolge(
            self,
            gebiet,
            hauptkanaele,
            zuordnung
    ):

        folge = []
        for haupt in sorted(hauptkanaele):
            neben = [h for h, m in zuordnung.items() if m == haupt]
            folge += neben[::-1] + [haupt]  # entfernteste zuerst
        rest = [h for h in gebiet if h not in folge]
        return rest + folge

    # ==================================================
    # CLUSTER BILDEN
    # ==================================================

    def cluster_bilden(self, daten, schacht_map):

        gebiete = self.netzgebiete_bilden(
            daten,
            schacht_map
        )

        cluster = {}

        cid = 0
        kapazitaet = int(self.arbeitszeit//30)*self.tage_woche

        for gebiet in gebiete:
            haupt = self.hauptkanaele_ermitteln(
                gebiet,
                daten
            )

            zuordnung = self.nebenhaltungen_zuordnen(
                gebiet,
                haupt,
                daten,
                schacht_map
            )

            reihenfolge = self.reinigungsreihenfolge(
                gebiet,
                haupt,
                zuordnung
            )

            offen = reihenfolge
            while offen:
                n = len(offen)
                if n > kapazitaet:
                    # nach dem letzten Hauptkanal schneiden, der noch in die Woche passt
                    n = max((i + 1 for i, h in enumerate(offen[:kapazitaet]) if h in haupt),
                            default=kapazitaet)
                teil, offen = offen[:n], offen[n:]


                # neuer Cluster, wenn die Woche voll ist
                if not cluster or len(cluster[cid]["reihenfolge"]) + len(teil) > kapazitaet:
                    cid += 1
                    cluster[cid] = {"haltungen": [], "hauptkanaele": [],
                                    "zuordnung": {}, "reihenfolge": []}

                c = cluster[cid]
                c["haltungen"] += teil
                if teil[-1] in haupt:
                    c["reihenfolge"] += teil
                else:
                    c["reihenfolge"][:0] = teil
                c["hauptkanaele"] += [h for h in teil if h in haupt]
                c["zuordnung"].update({h: zuordnung[h] for h in teil if h in zuordnung})

        for c in cluster.values():
            c["avg_score"] = sum(daten[h]["score"] for h in c["haltungen"]) / len(c["haltungen"])
            c["gesamtzeit"] = sum(daten[h]["dauer"] for h in c["haltungen"])

        return cluster

    # ==================================================
    # EINSATZPLANUNG
    # ==================================================

    def _datum_zu_tag(self, tag):
        d = self.start_date.toPyDate()
        while d.weekday() != 0:  # vorher: >= 5
            d += timedelta(days=1)
        n = tag - 1
        while n > 0:
            d += timedelta(days=1)
            if d.weekday() < 4:  # vorher: < 5
                n -= 1
        return d

    def einsatzplanung_erstellen(self, cluster, daten):


        sortiert = sorted(
            cluster.items(),
            key=lambda x: x[1]["avg_score"],
            reverse=True
        )

        kalender = [
            defaultdict(float)
            for _ in range(self.teams)
        ]

        einsatz = []

        for cid, c in sortiert:

            # Team mit frühestem Arbeitsabschluss
            team = min(
                range(self.teams),
                key=lambda t: (
                    max(kalender[t].keys(), default=0),
                    sum(kalender[t].values())
                )
            )

            letzter = max(kalender[team].keys(), default=0)
            w = self.tage_woche
            tag = (letzter + w - 1) // w * w + 1

            reihenfolge = 0

            for hid in c["reihenfolge"]:

                dauer = daten[hid]["dauer"]

                if dauer < 0 or dauer > self.arbeitszeit:
                    raise ValueError(
                        f"Ungültige Reinigungszeit bei Haltung {hid}"
                    )

                if kalender[team][tag] + dauer > self.arbeitszeit:
                    tag += 1

                kalender[team][tag] += dauer

                reihenfolge += 1

                einsatz.append({
                    "id": hid,
                    "cluster": cid,
                    "team": team + 1,
                    "tag": tag,
                    "datum": self._datum_zu_tag(tag),
                    "reihenfolge": reihenfolge,
                    "score": daten[hid]["score"],
                    "haltungsname": daten[hid]["haltnam"],
                    "strasse": daten[hid]["straße"]
                })

        spaet = sum(1 for e in einsatz if e["datum"] > self.end_date.toPyDate())
        if spaet:
            logger.warning(f"{spaet} Einsätze liegen nach dem Enddatum.")

        return einsatz


    # ==================================================
    # DATENBANK-HILFSMETHODEN
    # ==================================================

    def _sql(self, sql, parameters=None):
        if parameters is None:
            ok = self.db_qkan.sql(sql, "db_qkan: spuelplan")
        else:
            ok = self.db_qkan.sql(sql, "db_qkan: spuelplan", parameters=parameters)
        if not ok:
            raise QkanUserError(
                "Datenbankfehler beim Schreiben des Spülplans, siehe QKan-Log.",
                "Spülplan"
            )

    def _srid(self):
        """SRID der Haltungen aus geometry_columns."""
        self._sql(
            "SELECT srid FROM geometry_columns WHERE f_table_name = 'haltungen'"
        )
        row = self.db_qkan.fetchone()
        return int(row[0]) if row else 25832

    def _tabelle_vorbereiten(self, name, spalten, geomtyp, srid, ergaenzen=()):
        """Legt die Tabelle samt Geometriespalte an (falls nötig) und leert sie."""
        self._sql(f"CREATE TABLE IF NOT EXISTS {name} ({spalten})")

        self._sql(f"PRAGMA table_info({name})")
        vorhanden = {r[1] for r in self.db_qkan.fetchall()}
        for spalte, typ in ergaenzen:
            if spalte not in vorhanden:
                self._sql(f"ALTER TABLE {name} ADD COLUMN {spalte} {typ}")

        if "geom" not in vorhanden:  # echte Spalte prüfen
            self._sql(
                f"SELECT 1 FROM geometry_columns "
                f"WHERE f_table_name = '{name}' AND f_geometry_column = 'geom'"
            )
            if self.db_qkan.fetchone():  # verwaisten Eintrag entfernen
                self._sql(f"SELECT DiscardGeometryColumn('{name}', 'geom')")
            self._sql(
                f"SELECT AddGeometryColumn('{name}', 'geom', {srid}, '{geomtyp}', 'XY')"
            )

        self._sql(f"DELETE FROM {name}")

    def _tabelle_schreiben(self, name, spalten, zeilen, srid):
        """
        spalten: Liste der Spaltennamen (ohne geom)
        zeilen:  Liste von (werte_liste, wkt)
        """
        cols = ", ".join(spalten + ["geom"])
        platzhalter = ", ".join(["?"] * len(spalten)) + f", GeomFromText(?, {srid})"
        sql = f"INSERT INTO {name} ({cols}) VALUES ({platzhalter})"

        for werte, wkt in zeilen:

            # QGIS-NULL (QVariant) in None bzw. Python-Wert umwandeln
            bereinigt = [
                (None if w.isNull() else w.value()) if isinstance(w, QVariant) else w
                for w in werte
            ]

            self._sql(sql, parameters=bereinigt + [wkt])

    def plan_in_db_schreiben(self, plan):
        """Schreibt den Spülplan in die Tabelle 'spuelplan'."""

        if not plan:
            raise Exception("Der Spülplan enthält keine Haltungen.")

        srid = self._srid()

        self._tabelle_vorbereiten(
            "spuelplan",
            """pk INTEGER PRIMARY KEY AUTOINCREMENT,
               reihenfolge INTEGER,
               haltungs_pk INTEGER,
               haltnam TEXT,
               schacht_von TEXT,
               schacht_nach TEXT,
               hoehe REAL,
               breite REAL,
               laenge REAL,
               durchmesser REAL,
               material TEXT,
               baujahr INTEGER,
               strasse TEXT,
               teilgebiet TEXT,
               letzte_reinigung TEXT,
               faellig_am TEXT,
               tage_seit INTEGER,
               prioritaet TEXT,
               prior_wert INTEGER,
               ablagerungen TEXT,
               reinigungszeit TEXT,
               fahrer TEXT,
               beifahrer TEXT,
               kontrolle TEXT,
               bemerkung TEXT""",
            "LINESTRING",
            srid
        )

        spalten = [
            "reihenfolge", "haltungs_pk", "haltnam", "schacht_von", "schacht_nach",
            "hoehe", "breite", "laenge", "durchmesser", "material", "baujahr",
            "strasse", "teilgebiet", "letzte_reinigung", "faellig_am", "tage_seit",
            "prioritaet", "prior_wert", "ablagerungen", "reinigungszeit",
            "fahrer", "beifahrer", "kontrolle", "bemerkung",
        ]

        zeilen = []
        for r in plan:
            wkt = r.get("geom")
            if not wkt or not isinstance(wkt, str):
                continue

            def t(key):
                v = r.get(key)
                return None if v is None else str(v)

            werte = [
                r.get("reihenfolge"), r.get("pk"), r.get("haltnam"),
                r.get("schoben"), r.get("schunten"),
                r.get("hoehe"), r.get("breite"), r.get("laenge"),
                r.get("aussendurchmesser"), r.get("material"), r.get("baujahr"),
                r.get("strasse"), r.get("teilgebiet"),
                t("reinigungsdatum"), t("faellig_am"), r.get("tage_seit"),
                r.get("prioritaet"), r.get("prioritaetswert"),
                t("ablagerungen"), t("reinigungszeit"),
                r.get("fahrer"), r.get("beifahrer"), r.get("kontrolle"),
                r.get("bemerkung"),
            ]
            zeilen.append((werte, wkt))

        if not zeilen:
            raise Exception("Keine gültigen Geometrien im Spülplan.")

        self._tabelle_schreiben("spuelplan", spalten, zeilen, srid)
        self.db_qkan.commit()


    def einsatz_in_db_schreiben(self, daten, einsatz):
        """Schreibt die Einsatzplanung in die Tabelle 'einsatzplanung'."""

        srid = self._srid()

        self._tabelle_vorbereiten(
            "einsatzplanung",
            """pk INTEGER PRIMARY KEY AUTOINCREMENT,
               haltungs_pk TEXT,
               cluster INTEGER,
               team INTEGER,
               woche INTEGER,
               tag INTEGER,
               datum TEXT,
               reihenfolge INTEGER,
               score REAL,
               haltungsname TEXT,
               strasse TEXT""",
            "LINESTRING",
            srid,
            ergaenzen=[("datum", "TEXT"), ("woche", "INTEGER")]
        )

        spalten = ["haltungs_pk", "cluster", "team", "woche", "tag","datum", "reihenfolge",
                   "score", "haltungsname", "strasse"]

        zeilen = []
        for e in einsatz:
            g = daten[e["id"]]["geometry"]
            if g is None or g.isEmpty():
                continue

            werte = [
                str(e["id"]),
                e["cluster"],
                e["team"],
                (e["tag"] - 1) // self.tage_woche + 1,  # woche
                e["tag"],
                e["datum"].strftime("%Y-%m-%d"),
                e["reihenfolge"],
                e["score"],
                e["haltungsname"],
                e["strasse"],
            ]
            zeilen.append((werte, g.asWkt()))

        self._tabelle_schreiben("einsatzplanung", spalten, zeilen, srid)
        self.db_qkan.commit()

    def schaechte_in_db_schreiben(self, cluster, daten, einsatz):
        """Schreibt Anfangs-/Endschächte je Cluster/Team/Tag in 'einsatz_schaechte'."""

        project = QgsProject.instance()

        layers = project.mapLayersByName("Schächte")
        if not layers:
            raise QkanUserError(
                "Der Layer 'Schächte' wurde im Projekt nicht gefunden.",
                "Einsatzplanung"
            )

        geom = {
            str(f["schnam"]): f.geometry()
            for f in layers[0].getFeatures()
        }

        srid = self._srid()

        self._tabelle_vorbereiten(
            "einsatz_schaechte",
            """pk INTEGER PRIMARY KEY AUTOINCREMENT,
               cluster INTEGER,
               team INTEGER,
               tag INTEGER,
               schacht TEXT,
               typ TEXT,
               anz_haltungen INTEGER""",
            "POINT",
            srid,
            ergaenzen=[("datum", "TEXT")]
        )

        gruppen = defaultdict(list)
        for e in einsatz:
            gruppen[(e["cluster"], e["team"], e["tag"])].append(e["id"])

        zeilen = []

        for (cid, team, tag), hids in sorted(
                gruppen.items(), key=lambda x: (x[0][1], x[0][2], x[0][0])):

            oben = {str(daten[h]["oben"]) for h in hids}
            unten = {str(daten[h]["unten"]) for h in hids}

            for typ, menge in (("Anfang", oben - unten), ("Ende", unten - oben)):
                for schacht in sorted(menge):

                    g = geom.get(schacht)
                    if g is None or g.isEmpty():
                        logger.warning(
                            f"Schacht '{schacht}' hat keine Geometrie "
                            f"(Cluster {cid}, Team {team}, Tag {tag})."
                        )
                        continue

                    # Falls die Schachtgeometrie kein Punkt ist: Mittelpunkt nehmen
                    if g.type() != QgsWkbTypes.PointGeometry:
                        g = g.centroid()

                    zeilen.append((
                        [cid, team, tag, schacht, typ, len(hids)],
                        g.asWkt()
                    ))

        self._tabelle_schreiben(
            "einsatz_schaechte",
            ["cluster", "team", "tag", "schacht", "typ", "anz_haltungen"],
            zeilen,
            srid
        )
        self.db_qkan.commit()

        return len(zeilen)

    GRUPPE = "Spülplan-Ergebnis"

    def layer_entfernen(self):
        project = QgsProject.instance()
        root = project.layerTreeRoot()
        gruppe = root.findGroup(self.GRUPPE)
        if gruppe:
            for k in gruppe.findLayers():
                project.removeMapLayer(k.layerId())
            root.removeChildNode(gruppe)

    def layer_laden(self):
        """Lädt die Ergebnistabellen aus der DB als gestaltete Layer."""
        project = QgsProject.instance()
        self.layer_entfernen()
        pfad = getattr(self.db_qkan, "dbname", None) or QKan.config.database.qkan

        def laden(tabelle, name, feld, kategorien, groesse, label, linie):
            uri = QgsDataSourceUri()
            uri.setDatabase(pfad)
            uri.setDataSource("", tabelle, "geom")
            layer = QgsVectorLayer(uri.uri(), name, "spatialite")
            if not layer.isValid() or layer.featureCount() == 0:
                return None

            if kategorien is None:  # Teams aus den Daten
                farben = ["#1F78B4", "#E31A1C", "#33A02C", "#FF7F00",
                          "#6A3D9A", "#B15928", "#00A5A8", "#E7298A"]
                teams = sorted(layer.uniqueValues(layer.fields().indexOf(feld)))
                kategorien = [(t, farben[i % len(farben)], f"Team {t}")
                              for i, t in enumerate(teams)]

            cats = []
            for wert, farbe, text in kategorien:
                sym = QgsSymbol.defaultSymbol(layer.geometryType())
                sym.setColor(QColor(farbe))
                if linie:
                    sym.setWidth(groesse)
                else:
                    sym.setSize(groesse)
                    sym.symbolLayer(0).setStrokeColor(QColor("white"))
                cats.append(QgsRendererCategory(wert, sym, text))
            layer.setRenderer(QgsCategorizedSymbolRenderer(feld, cats))

            s = QgsPalLayerSettings()
            s.fieldName, s.isExpression = label, True
            fmt, puffer = QgsTextFormat(), QgsTextBufferSettings()
            fmt.setSize(8)
            puffer.setEnabled(True)
            puffer.setSize(1)
            fmt.setBuffer(puffer)
            s.setFormat(fmt)
            if linie:
                s.placement = QgsPalLayerSettings.Line
            s.scaleVisibility, s.minimumScale = True, 2000  # Labels ab 1:2000
            layer.setLabeling(QgsVectorLayerSimpleLabeling(s))
            layer.setLabelsEnabled(True)
            return layer

        schaechte = laden("einsatz_schaechte", "Einsatz_Schaechte", "typ", [
            ("Anfang", "#2CA02C", "Anfangsschacht"),
            ("Ende", "#D62728", "Endschacht"),
        ], 3.5, '"schacht"', False)

        einsatz = laden("einsatzplanung", "Einsatzplanung", "team", None, 1.2,
                        "'Tag ' || \"tag\" || ' · ' || \"reihenfolge\"", True)

        spuelplan = laden("spuelplan", "Spülplan", "prioritaet", [
            ("Noch nie gereinigt", "#7030A0", "Noch nie gereinigt"),
            ("Sehr hoch", "#8B0000", "Sehr hoch"),
            ("Überfällig", "#E31A1C", "Überfällig"),
            ("Hoch", "#FF7F00", "Hoch"),
            ("Demnächst fällig", "#F2C500", "Demnächst fällig"),
            ("Mittel", "#A6D96A", "Mittel"),
            ("Niedrig", "#1A9641", "Niedrig"),
        ], 0.8, '"haltnam"', True)

        layers = [(l, v) for l, v in (
            (schaechte, True), (einsatz, True), (spuelplan, einsatz is None)
        ) if l]

        if not layers:
            raise QkanUserError(
                "Keine Ergebnisse in der Datenbank. Bitte zuerst den Spülplan erstellen.",
                "Spülplan"
            )

        gruppe = project.layerTreeRoot().insertGroup(0, self.GRUPPE)
        for l, v in layers:
            project.addMapLayer(l, False)
            gruppe.addLayer(l).setItemVisibilityChecked(v)

    # ==================================================
    # HAUPTPROGRAMM
    # ==================================================

    def kanalreinigung_starten(self, plan):
        haltungen, daten = self.daten_laden(plan)

        schacht_map = self.netzwerk_erstellen(daten)

        cluster = self.cluster_bilden(
            daten,
            schacht_map
        )

        einsatz = self.einsatzplanung_erstellen(
            cluster,
            daten
        )

        self.einsatz_in_db_schreiben(daten, einsatz)

        anz_schaechte = self.schaechte_in_db_schreiben(cluster, daten, einsatz)


        return cluster, einsatz, anz_schaechte
