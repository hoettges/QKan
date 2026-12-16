import os
import site
import subprocess
from pathlib import Path
from typing import TYPE_CHECKING, Optional

from qgis.gui import QgsProjectionSelectionWidget
from qgis.PyQt import uic
from qgis.PyQt.QtWidgets import (
    QDialogButtonBox,
    QFileDialog,
    QLineEdit,
    QPushButton,
    QRadioButton,
    QCheckBox,
    QWidget,
)

from qkan import QKan

from . import QKanDialog, logger

if TYPE_CHECKING:
    from qkan.tools.application import QKanTools

FORM_CLASS_qkanoptions, _ = uic.loadUiType(
    os.path.join(os.path.dirname(__file__), "..", "res", "application_qkanoptions.ui")
)


class QKanOptionsDialog(QKanDialog, FORM_CLASS_qkanoptions):  # type: ignore
    button_box: QDialogButtonBox

    pb_fangradiusDefault: QPushButton
    pb_abstand_zustandstexte_default: QPushButton
    pb_abstand_zustandsbloecke_default: QPushButton
    pb_abstand_knoten_anfDefault: QPushButton
    pb_abstand_knoten_1Default: QPushButton
    pb_abstand_knoten_2Default: QPushButton
    pb_abstand_knoten_endDefault: QPushButton
    pb_versatz_anschlusstexte: QPushButton
    pb_max_loopsDefault: QPushButton
    pb_mindestflaecheDefault: QPushButton
    pb_openLogfile: QPushButton
    pb_openOptionsfile: QPushButton
    pb_selectLogeditor: QPushButton
    pb_selectfotopath: QPushButton
    pb_selectvideopath: QPushButton
    cb_textposition_akt: QCheckBox

    qsw_epsg: QgsProjectionSelectionWidget

    rb_postgis: QRadioButton
    rb_spatialite: QRadioButton

    cb_trigger_fang_schacht: QCheckBox
    rb_trigger_fang_schacht_nul: QRadioButton
    rb_trigger_fang_schacht_all: QRadioButton
    cb_trigger_referenztabellen: QCheckBox

    tf_fangradius: QLineEdit
    tf_abstand_zustandstexte: QLineEdit
    tf_abstand_zustandsbloecke: QLineEdit
    tf_abstand_knoten_anf: QLineEdit
    tf_abstand_knoten_1: QLineEdit
    tf_abstand_knoten_2: QLineEdit
    tf_abstand_knoten_end: QLineEdit
    tf_versatz_anschlusstexte: QLineEdit
    tf_logeditor: QLineEdit
    tf_max_loops: QLineEdit
    tf_fotopath: QLineEdit
    tf_videopath: QLineEdit

    def __init__(self, plugin: "QKanTools", parent: Optional[QWidget] = None):
        super().__init__(plugin, parent)

        self.pb_fangradiusDefault.clicked.connect(self.click_reset_fangradius)
        self.pb_abstand_zustandstexte_default.clicked.connect(self.click_reset_abstand_zustandstexte)
        self.pb_abstand_zustandsbloecke_default.clicked.connect(self.click_reset_abstand_zustandsbloecke)
        self.pb_abstand_knoten_default.clicked.connect(self.click_reset_abstand_knoten)
        self.pb_mindestflaecheDefault.clicked.connect(self.click_reset_mindestflaeche)
        self.pb_max_loopsDefault.clicked.connect(self.click_reset_max_loops)
        self.pb_openLogfile.clicked.connect(self.click_open_log)
        self.pb_openOptionsfile.clicked.connect(self.click_open_settings)
        self.pb_selectLogeditor.clicked.connect(self.select_log_editor)
        # self.rb_itwh.toggled.connect(self.dlgro_activatedyna)
        self.tf_fangradius.textChanged.connect(self.changed_tf_fangradius)
        self.tf_abstand_zustandstexte.textChanged.connect(self.changed_tf_abstand_zustandstexte)
        self.tf_abstand_zustandsbloecke.textChanged.connect(self.changed_tf_abstand_zustandsbloecke)

        self.cb_textposition_akt.clicked.connect(self.click_textpositions_akt)

        self.pb_selectfotopath.clicked.connect(self.fotopath)
        self.pb_selectvideopath.clicked.connect(self.videopath)

        self.button_box.helpRequested.connect(self.click_help)

        self.lf_warning1.setText("")
        self.lf_warning2.setText("")
        self.lf_warning3.setText("")

    def click_reset_fangradius(self) -> None:
        self.tf_fangradius.setText("0.35")

    def click_reset_mindestflaeche(self) -> None:
        self.tf_mindestflaeche.setText("0.5")

    def click_reset_abstand_zustandstexte(self) -> None:
        self.tf_abstand_zustandstexte.setText("0.45")

    def click_reset_abstand_zustandsbloecke(self) -> None:
        self.tf_abstand_zustandsbloecke.setText("0.1")

    def click_reset_abstand_knoten(self) -> None:
        self.tf_abstand_knoten_anf.setText("0")
        self.tf_abstand_knoten_1.setText("1.0")
        self.tf_abstand_knoten_2.setText("1.5")
        self.tf_abstand_knoten_end.setText("4.0")
        self.tf_versatz_anschlusstexte.setText("3.0")

    def click_reset_max_loops(self) -> None:
        self.tf_max_loops.setText("1000")

    def click_open_log(self) -> None:
        """
        Öffnet die Log-Datei mit dem Standard-Editor für Log-Dateien
        oder einem gewählten Editor
        """

        if QKan.config.tools.logeditor == "":
            os.startfile(QKan.instance.log_path, "open")
        else:
            command = '"{}" "{}"'.format(
                os.path.normpath(QKan.config.tools.logeditor),
                os.path.normcase(QKan.instance.log_path),
            )
            res = subprocess.call(command)
            logger.debug("command: %s\nres: %s", command, res)

    @staticmethod
    def click_open_settings() -> None:
        """
        Öffnet die Optionen-Datei (*.json) mit dem Standard-Editor für
        Log-Dateien oder einem gewählten Editor
        """

        config_file = Path(site.getuserbase()) / "qkan" / "qkan.json"

        if QKan.config.tools.logeditor == "":
            os.startfile(config_file, "open")
        else:
            command = '"{}" "{}"'.format(
                os.path.normpath(QKan.config.tools.logeditor),
                os.path.normcase(config_file),
            )
            res = subprocess.call(command)
            logger.debug("command: %s\nres: %s", command, res)

    def select_log_editor(self) -> None:
        """Alternativen Text-Editor auswählen"""

        # Textfeld wieder deaktivieren
        self.tf_logeditor.setEnabled(True)

        # noinspection PyArgumentList,PyCallByClass
        filename, __ = QFileDialog.getOpenFileName(
            self, "Alternativen Texteditor auswählen", "c:/", "*.exe"
        )
        QKan.config.tools.logeditor = filename
        self.tf_logeditor.setText(filename)
        if os.path.dirname(filename) == "":
            # Textfeld wieder deaktivieren
            self.tf_logeditor.setEnabled(False)

    def changed_tf_fangradius(self) -> None:
        """Gibt eine Warnung, falls Fangradius zu groß"""
        try:
            fangradius = float(self.tf_fangradius.text().replace(",", "."))
        except:
            return
        if fangradius > 0.5:
            self.tf_fangradius.setStyleSheet("border: 2px solid red; color: red")
            self.lf_warning1.setText("Wert zu groß!")
            self.lf_warning1.setStyleSheet("color: red; font: bold;")
            self.lf_unit_fangradius.setStyleSheet("color: red")
        else:
            self.tf_fangradius.setStyleSheet("border: 1px solid black;")
            self.lf_warning1.setText("")
            self.lf_warning1.setStyleSheet("color: black; font: bold;")
            self.lf_unit_fangradius.setStyleSheet("color: black")

    def changed_tf_abstand_zustandstexte(self):
        """Gibt eine Warnung, falls Fangradius unsinnig"""
        try:
            abstand_zustandstexte = float(self.tf_abstand_zustandstexte.text().replace(",", "."))
            abstand_zustandsbloecke = float(self.tf_abstand_zustandsbloecke.text().replace(",", "."))
        except:
            return
        if abstand_zustandstexte > 5:
            self.tf_abstand_zustandstexte.setStyleSheet("border: 2px solid red; color: red")
            self.lf_warning2.setText("Wert zu groß!")
            self.lf_warning2.setStyleSheet("color: red; font: bold;")
            self.lf_unit_abstand_zustandstexte.setStyleSheet("color: red")
        elif abstand_zustandstexte < 0.01:
            self.tf_abstand_zustandstexte.setStyleSheet("border: 2px solid red; color: red")
            self.lf_warning2.setText("Wert zu klein!")
            self.lf_warning2.setStyleSheet("color: red; font: bold;")
            self.lf_unit_abstand_zustandstexte.setStyleSheet("color: red")
        elif abstand_zustandstexte > abstand_zustandsbloecke:
            self.tf_abstand_zustandstexte.setStyleSheet("border: 2px solid red; color: red")
            self.lf_warning2.setText("Wert sollte nicht größer als Abstand zwischen Textblöcken sein!")
            self.lf_warning2.setStyleSheet("color: red; font: bold;")
            self.lf_unit_abstand_zustandstexte.setStyleSheet("color: red")
        else:
            self.tf_abstand_zustandstexte.setStyleSheet("border: 1px solid black;")
            self.lf_warning2.setText("")
            self.lf_warning2.setStyleSheet("color: black; font: bold;")
            self.lf_unit_abstand_zustandstexte.setStyleSheet("color: black")

    def changed_tf_abstand_zustandsbloecke(self):
        """Gibt eine Warnung, falls Fangradius unsinnig"""
        try:
            abstand_zustandstexte = float(self.tf_abstand_zustandstexte.text().replace(",", "."))
            abstand_zustandsbloecke = float(self.tf_abstand_zustandsbloecke.text().replace(",", "."))
        except:
            return
        if abstand_zustandsbloecke > 7:
            self.tf_abstand_zustandsbloecke.setStyleSheet("border: 2px solid red; color: red")
            self.lf_warning2.setText("Wert zu groß!")
            self.lf_warning2.setStyleSheet("color: red; font: bold;")
            self.tf_abstand_zustandsbloecke.setStyleSheet("color: red")
        elif abstand_zustandsbloecke < 0.01:
            self.tf_abstand_zustandsbloecke.setStyleSheet("border: 2px solid red; color: red")
            self.lf_warning2.setText("Wert zu klein!")
            self.lf_warning2.setStyleSheet("color: red; font: bold;")
            self.tf_abstand_zustandsbloecke.setStyleSheet("color: red")
        elif abstand_zustandsbloecke < abstand_zustandstexte:
            self.tf_abstand_zustandsbloecke.setStyleSheet("border: 2px solid red; color: red")
            self.lf_warning2.setText("Wert sollte nicht kleiner als Abstand zwischen Zustandstexten sein!")
            self.lf_warning2.setStyleSheet("color: red; font: bold;")
            self.tf_abstand_zustandsbloecke.setStyleSheet("color: red")
        else:
            self.tf_abstand_zustandsbloecke.setStyleSheet("border: 1px solid black;")
            self.lf_warning2.setText("")
            self.lf_warning2.setStyleSheet("color: black; font: bold;")
            self.tf_abstand_zustandsbloecke.setStyleSheet("color: black")

    def click_textpositions_akt(self, clicked: bool):
        """Warnung anzeigen"""
        if clicked:
            self.lf_warning3.setText("Das Aktualisieren der Schadenstext kann einige Minuten dauern!")
            self.lf_warning3.setStyleSheet("color: orange; font: bold;")
        else:
            self.lf_warning3.setText("")
            self.lf_warning3.setStyleSheet("color: black; font: bold;")

    def fotopath(self):
        ordner = QFileDialog.getExistingDirectory(
            self,
            self.tr("Hauptverzeichnis der Fotos"),

        )
        if ordner:
            self.tf_fotopath.setText(ordner)


    def videopath(self):
        ordner = QFileDialog.getExistingDirectory(
            self,
            self.tr("Hauptverzeichnis der Fotos"),

        )
        if ordner:
            self.tf_videopath.setText(ordner)


    def click_help(self) -> None:
        """Reaktion auf Klick auf Help-Schaltfläche"""

        help_file = "https://qkan.eu//QKan_Formulare_Allgemein.html"
        os.startfile(help_file)
