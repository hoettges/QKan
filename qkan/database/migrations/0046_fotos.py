from qkan.database.dbfunc import DBConnection
from qkan.utils import get_logger

VERSION = "3.4.24"  # must be higher than previous one and correspond with QKan.dbVersion

logger = get_logger("QKan.database.migrations.0044")


def run(dbcon: DBConnection) -> bool:
    # Ergänzung der M150-Inspektionsfelder Reinigung, Auskleidung und Verbindung

    if "station" not in dbcon.attrlist("fotos"):
        try:
            if not dbcon.alter_table(
                tabnam="haltungen_untersucht",
                attributes_new=[
                    "name TEXT",
                    "untersuchtag TEXT",
                    "kuerzel TEXT",
                    "station REAL",
                    "objekt TEXT            /* Auswahl... Schacht, Haltung, Anschlussleitung */ ",
                    "datei TEXT             /* relativ zu Rootpath */",
                    "createdat TEXT DEFAULT CURRENT_TIMESTAMP",
                ],
            ):
                return False
        except Exception as err:
            logger.error_code(
                f"Fehlgeschlagen: migration_0046, station, kuerzel in fotos ergaenzen: {err}"
            )
            return False

    return True
