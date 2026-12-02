"""Registriert die Werkzeuge des Inspektionsmoduls in der QKan-Oberfläche."""

from pathlib import Path

from qgis.core import QgsProject
from qgis.gui import QgisInterface

from qkan import QKan
from qkan.plugin import QKanPlugin

from .atlas_layout import AtlasLayoutBeimLesen
from .befahrungsmedien import BefahrungsmedienPlugin


class Inspektion(QKanPlugin):
    """Stellt die Aktionen des Inspektionsmoduls in QGIS bereit."""

    def __init__(self, iface: QgisInterface):
        """Initialisiert das Inspektionsmodul.

        :param iface: Aktive QGIS-Schnittstelle.
        """
        super().__init__(iface)
        self._atlas_layout = AtlasLayoutBeimLesen()
        self.medienplayer = BefahrungsmedienPlugin(iface)

    def initGui(self):
        """Registriert die Aktionen und Symbole in der QKan-Werkzeugleiste."""

        # M150 Export
        icon_export = str(
            Path(__file__).parent / "res" / "dwa_m150_export.png"
        )

        self.action_befahrung_export = QKan.instance.add_action(
            icon_export,
            text=self.tr("M150 Export"),
            toolbar="QKan-Inspektion",
            callback=self.run_m150_export,
            parent=self.iface.mainWindow(),
        )

        self.action_befahrung_export.setCheckable(False)
        self.iface.action_befahrung_export = self.action_befahrung_export

        # M150 Import
        icon_import = str(
            Path(__file__).parent / "res" / "dwa_m150_import.png"
        )

        self.action_befahrung_import = QKan.instance.add_action(
            icon_import,
            text=self.tr("M150 Import"),
            toolbar="QKan-Inspektion",
            callback=self.run_m150_import,
            parent=self.iface.mainWindow(),
        )

        self.action_befahrung_import.setCheckable(False)
        self.iface.action_befahrung_import = self.action_befahrung_import

        # TV-Befahrung / Medienplayer
        self.medienplayer.initGui()
        projekt = QgsProject.instance()
        projekt.readMapLayer.connect(self._atlas_layout.layer_gelesen)
        projekt.readProject.connect(self._atlas_layout.projekt_gelesen)

    def unload(self) -> None:
        """Bereinigt den integrierten Medienplayer beim Entladen."""
        projekt = QgsProject.instance()
        projekt.readMapLayer.disconnect(self._atlas_layout.layer_gelesen)
        projekt.readProject.disconnect(self._atlas_layout.projekt_gelesen)
        self.medienplayer.unload()
        super().unload()

    def run_m150_export(self):
        """Öffnet den Dialog für den M150-Export."""
        from .m150_export import run_m150_export
        run_m150_export(self.iface)

    def run_m150_import(self):
        """Öffnet den Dialog für den M150-Import."""
        from .m150_import import run_m150_import
        run_m150_import(self.iface)
