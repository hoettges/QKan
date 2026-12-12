from qgis.gui import QgisInterface
from PyQt5.QtWidgets import QToolBar, QToolButton, QMenu, QAction
from PyQt5.QtCore import Qt
from PyQt5.QtGui import QIcon
from qkan import QKan
from qkan.database.dbfunc import DBConnection
from qkan.plugin import QKanPlugin
from qkan.utils import QkanUserError, QkanAbortError

from qkan.utils import get_logger
from qkan.tools.qkan_utils import get_database_QKan
logger = get_logger("QKan")

from ._spuelplan import Spuel
from .application_dialog import SpuelDialog

# noinspection PyUnresolvedReferences
from . import resources  # noqa: F401

class Spuelplan(QKanPlugin):
    def __init__(self, iface: QgisInterface):
        super().__init__(iface)

        self.select_dlg = SpuelDialog(default_dir=self.default_dir, tr=self.tr)

        self.toolbar = None
        self.auswahl = []


    # noinspection PyPep8Naming
    def initGui(self) -> None:
        icon_import = ":/plugins/qkan/spuelplaene/res/icon_spuelplan.png"
        QKan.instance.add_action(
            icon_import,
            text=self.tr("Spuelpläne"),
            toolbar='QKan-Allgemein',
            callback=self.run,
            parent=self.iface.mainWindow(),
        )

    def unload(self) -> None:
        self.select_dlg.close()


    def run(self) -> None:
        if not self.select_dlg.prepareDialog(self.iface):
            return

        self.select_dlg.show()

        if self.select_dlg.exec_():
            interval = self.select_dlg.spinBox.value()
            start = self.select_dlg.dateEdit.date()
            ende = self.select_dlg.dateEdit_2.date()
            teams = self.select_dlg.spinBox_3.value()
            arbeitszeit = self.select_dlg.spinBox_2.value()
            hauptkanal = self.select_dlg.spinBox_4.value()

            QKan.config.selections.selectedObjects = (
                self.select_dlg.cb_selectedObjects.isChecked()
            )
            QKan.config.save()
            get_database_QKan()
            database_qkan, epsg = QKan.config.database.qkan, QKan.config.epsg
            if not database_qkan:
                logger.error_data(
                    "selection.application: database_QKan konnte nicht aus den Layern ermittelt werden. Abbruch!"
                )
                raise QkanAbortError

            with DBConnection(
                    dbname=database_qkan, epsg=epsg
            ) as db_qkan:
                if not db_qkan.connected:
                    logger.error_code(
                        "selection.application: Datenbank konnte nicht geöffnet werden. Abbruch!"
                    )
                    raise QkanAbortError

                imp = Spuel(
                    db_qkan, start, ende, interval, teams, arbeitszeit, hauptkanal)
                try:
                    imp.run()
                except QkanUserError as e:
                    # Anwenderfehler werden im Modul gemeldet, deshalb hier keine Meldung mehr
                    logger.debug(f"Anwenderfehler bei Tool Spülpläne: {e}")
                except Exception as e:
                    logger.error_code(f"Fehler bei Tool Spülpläne: {e}")
                    raise QkanAbortError

