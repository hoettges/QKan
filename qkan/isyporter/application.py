from pathlib import Path

from qgis.core import Qgis, QgsCoordinateReferenceSystem, QgsProject
from qgis.gui import QgisInterface
from qgis.utils import pluginDirectory

from qkan import QKan
from qkan.database.dbfunc import DBConnection
from qkan.tools.qkan_utils import fehlermeldung, get_database_QKan
from qkan.plugin import QKanPlugin
from qkan.tools.k_qgsadapt import qgsadapt

# noinspection PyUnresolvedReferences
from . import resources  # noqa: F401
from ._export import ExportTask
from ._import import ImportTask
from .application_dialog import ExportDialog, ImportDialog


class IsyPorter(QKanPlugin):
    def __init__(self, iface: QgisInterface):
        super().__init__(iface)

        self.export_dlg = ExportDialog(default_dir=self.default_dir, tr=self.tr)
        self.import_dlg = ImportDialog(default_dir=self.default_dir, tr=self.tr)

    # noinspection PyPep8Naming
    def initGui(self) -> None:
        icon_export = ":/plugins/qkan/isyporter/res/icon_export.png"
        QKan.instance.add_action(
            icon_export,
            text=self.tr("Export nach ISYBAU-XML"),
            toolbar='QKan-Datenaustausch',
            callback=self.run_export,
            parent=self.iface.mainWindow(),
        )
        icon_import = ":/plugins/qkan/isyporter/res/icon_import.png"
        QKan.instance.add_action(
            icon_import,
            text=self.tr("Import aus ISYBAU-XML"),
            toolbar='QKan-Datenaustausch',
            callback=self.run_import,
            parent=self.iface.mainWindow(),
        )

    def unload(self) -> None:
        self.export_dlg.close()
        self.import_dlg.close()

    def run_export(self) -> None:
        if not self.export_dlg.prepareDialog(self.iface):
            return
        self.export_dlg.show()

        # Fill dialog with current info
        get_database_QKan()
        self.database_qkan = QKan.config.database.qkan
        if self.database_qkan:
            self.export_dlg.tf_database.setText(self.database_qkan)
        else:
            self.log.error("Bitte zunächst ein Projekt öffnen!")
            raise Exception(f"{self.__class__.__name__}: {self.database_qkan}")

        if self.export_dlg.exec_():

            # Save to config
            QKan.config.database.qkan = str(self.database_qkan)
            QKan.config.xml.export_file = self.export_dlg.tf_export.text()
            QKan.config.xml.vorlage = self.export_dlg.tf_export_2.text()

            QKan.config.check_export.schaechte = (
                self.export_dlg.cb_export_schaechte.isChecked()
            )
            QKan.config.check_export.auslaesse = (
                self.export_dlg.cb_export_auslaesse.isChecked()
            )
            QKan.config.check_export.speicher = (
                self.export_dlg.cb_export_speicher.isChecked()
            )
            QKan.config.check_export.haltungen = (
                self.export_dlg.cb_export_haltungen.isChecked()
            )
            QKan.config.check_export.anschlussleitungen = (
                self.export_dlg.cb_export_anschlussleitungen.isChecked()
            )
            QKan.config.check_export.pumpen = (
                self.export_dlg.cb_export_pumpen.isChecked()
            )
            QKan.config.check_export.wehre = (
                self.export_dlg.cb_export_wehre.isChecked()
            )

            QKan.config.check_export.zustandsdaten = (
                self.export_dlg.cb_export_zustandsdaten.isChecked()
            )
            QKan.config.selections.selectedObjects = (
                self.export_dlg.cb_selectedObjects.isChecked()
            )

            QKan.config.save()

            self._doexport()

    def _doexport(self):
        """Start des Export in eine M150-XML-Datei

        Einspringpunkt für Test
        """

        auswahl_zustand = self.export_dlg.comboBox.currentText()
        #auswahl_zustand = None
        stamm_k = self.export_dlg.lineEdit.text()
        hyd_k = self.export_dlg.lineEdit_6.text()
        zus_k = self.export_dlg.lineEdit_11.text()
        auftrag_bez = self.export_dlg.lineEdit_12.text()
        auftrag_num = self.export_dlg.lineEdit_13.text()

        with DBConnection(dbname=QKan.config.database.qkan) as db_qkan:
            if not db_qkan.connected:
                self.log.error(
                    "Fehler im XML-Export\n"
                    f"QKan-Datenbank {QKan.config.database.qkan} wurde nicht gefunden!\nAbbruch!",
                )
                raise Exception(f"{self.__class__.__name__}: {QKan.config.database.qkan} wurde nicht gefunden!")

            # Run export
            ExportTask(db_qkan, QKan.config.xml.export_file, QKan.config.xml.vorlage, auswahl_zustand , stamm_k, hyd_k, zus_k, auftrag_bez, auftrag_num).run()

    def run_import(self) -> None:
        """Anzeigen des Importformulars ISYBAU-XML und anschließender Start des Import"""

        self.import_dlg.show()

        if self.import_dlg.exec_():
            # Read from form and save to config
            QKan.config.database.qkan = self.import_dlg.tf_database.text()
            QKan.config.project.file = self.import_dlg.tf_project.text()
            #QKan.config.xml.richt_choice = self.import_dlg.comboBox.currentText()
            QKan.config.xml.data_choice = self.import_dlg.comboBox_2.currentText()
            QKan.config.fotoRootPath = self.import_dlg.tf_ordnerFotos.text()
            QKan.config.videoRootPath = self.import_dlg.tf_ordnervideo.text()

            QKan.config.xml.import_stamm = (
                self.import_dlg.checkBox.isChecked()
            )

            QKan.config.xml.import_haus = (
                self.import_dlg.checkBox_2.isChecked()
            )

            QKan.config.xml.import_zustand = (
                self.import_dlg.checkBox_3.isChecked()
            )

            QKan.config.xml.import_teilbefahrung = (
                self.import_dlg.cb_teilbefahrung.isChecked()
            )

            QKan.config.save()

            QKan.config.xml.import_file = self.import_dlg.tf_import.text()
            if not QKan.config.xml.import_file:
                fehlermeldung("Fehler beim Import", "Es wurde keine Datei ausgewählt!")
                self.iface.messageBar().pushMessage(
                    "Fehler beim Import",
                    "Es wurde keine Datei ausgewählt!",
                    level=Qgis.MessageLevel.Critical,
                )
                return
            else:
                crs: QgsCoordinateReferenceSystem = self.import_dlg.epsg.crs()

                try:
                    epsg = int(crs.postgisSrid())
                except ValueError:
                    # TODO: Reporting this to the user might be preferable
                    self.log.exception(
                        "Failed to parse selected CRS %s\nauthid:%s\n"
                        "description:%s\nproj:%s\npostgisSrid:%s\nsrsid:%s\nacronym:%s",
                        crs,
                        crs.authid(),
                        crs.description(),
                        crs.findMatchingProj(),
                        crs.postgisSrid(),
                        crs.srsid(),
                        crs.ellipsoidAcronym(),
                    )
                else:
                    # TODO: This should all be run in a QgsTask to prevent the main
                    #  thread/GUI from hanging. However this seems to either not work
                    #  or crash QGIS currently. (QGIS 3.10.3/0e1f846438)
                    QKan.config.epsg = epsg

                    QKan.config.save()

                    self._doimport()


    def _doimport(self) -> bool:
        """Start des Import aus einer ISYBAU-XML-Datei

        Einspringpunkt für Test
        """
        #QKan.config.xml.richt_choice = self.import_dlg.comboBox.currentText()
        QKan.config.xml.data_choice = self.import_dlg.comboBox_2.currentText()
        QKan.config.fotoRootPath = self.import_dlg.tf_ordnerFotos.text()
        QKan.config.videoRootPath = self.import_dlg.tf_ordnervideo.text()

        self.log.info("Creating DB")
        with DBConnection(
            dbname=QKan.config.database.qkan, epsg=QKan.config.epsg
        ) as db_qkan:
            if not db_qkan.connected:
                fehlermeldung(
                    "Fehler im XML-Import",
                    f"QKan-Datenbank {QKan.config.database.qkan} wurde nicht gefunden!\nAbbruch!",
                )
                self.iface.messageBar().pushMessage(
                    "Fehler im XML-Import",
                    f"QKan-Datenbank {QKan.config.database.qkan} wurde nicht gefunden!\nAbbruch!",
                    level=Qgis.MessageLevel.Critical,
                )
                return False

            self.log.info("DB creation finished, starting importer")

            db_qkan.loadmodule("isyporter")

            imp = ImportTask(
                db_qkan,
                QKan.config.xml.import_file,
                QKan.config.xml.data_choice,
                QKan.config.fotoRootPath,
                QKan.config.videoRootPath)
            imp.run()
            del imp

            # Write and load new project file, only if new project
            if QgsProject.instance().fileName() == '':
                QKan.config.project.template = str(
                    Path(pluginDirectory("qkan")) / "templates" / "Projekt.qgs"
                )
                qgsadapt(
                    QKan.config.database.qkan,
                    db_qkan,
                    QKan.config.project.file,
                    QKan.config.project.template,
                    QKan.config.epsg,
                )

                # Load generated project
                # noinspection PyArgumentList
                project = QgsProject.instance()
                project.read(QKan.config.project.file)
                project.reloadAllLayers()

            # TODO: Some layers don't have a valid EPSG attached or wrong coordinates

        self.log.debug("Closed DB")

        return True
