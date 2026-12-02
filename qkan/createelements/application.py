"""Registriert die Werkzeuge zur Elementerzeugung in QKan."""

from pathlib import Path

from qgis.PyQt.QtCore import QCoreApplication, QSettings
from qgis.gui import QgisInterface

from qkan import QKan
from qkan.plugin import QKanPlugin


_ELEMENT_AKTIONEN = (
    "Schacht erstellen",
    "Haltung erstellen",
    "Schacht verschieben",
    "Haltung verschieben",
)


def _toolbar_einstellungen_uebernehmen(settings, titel):
    """Übernimmt bisherige Einstellungen, ohne neue Einstellungen zu überschreiben."""
    alt = "QKan-Inspektion"
    neu = "QKan-Elementerzeugung"
    for name in titel:
        alt_key = f"QKan/toolbarButtons/{alt}/{name}"
        neu_key = f"QKan/toolbarButtons/{neu}/{name}"
        if settings.contains(alt_key) and not settings.contains(neu_key):
            settings.setValue(neu_key, settings.value(alt_key, True, type=bool))

    alt_key = f"QKan/toolbarOrder/{alt}"
    neu_key = f"QKan/toolbarOrder/{neu}"
    if settings.contains(alt_key) and not settings.contains(neu_key):
        reihenfolge = settings.value(alt_key, [])
        if isinstance(reihenfolge, str):
            reihenfolge = [reihenfolge]
        if isinstance(reihenfolge, (list, tuple)):
            uebernommen = [name for name in reihenfolge if name in titel]
            if uebernommen:
                settings.setValue(neu_key, uebernommen)


class CreateElements(QKanPlugin):
    """Stellt die Werkzeuge zur Erzeugung und Verschiebung von Elementen bereit."""

    def __init__(self, iface: QgisInterface):
        super().__init__(iface)
        self._tool_hooked = False
        self._running_auto = False

    def tr(self, message: str) -> str:
        # Bisherigen Übersetzungskontext der verschobenen Aktionen erhalten.
        return QCoreApplication.translate("Inspektion", message)

    def initGui(self):
        """Registriert die Aktionen in der vorhandenen Elementerzeugungsleiste."""
        _toolbar_einstellungen_uebernehmen(
            QSettings(), tuple(self.tr(name) for name in _ELEMENT_AKTIONEN)
        )

        # Schacht erstellen
        icon_create_schacht = str(
            Path(__file__).parent / "res" / "icon_create_schacht.png"
        )

        self.action_create_schacht = QKan.instance.add_action(
            icon_create_schacht,
            text=self.tr("Schacht erstellen"),
            toolbar="QKan-Elementerzeugung",
            callback=self.run_create_schacht,
            parent=self.iface.mainWindow(),
        )
        self.action_create_schacht.setCheckable(True)
        self.iface.action_create_schacht = self.action_create_schacht

        # Haltung erstellen
        icon_create_haltung = str(
            Path(__file__).parent / "res" / "icon_create_haltung.png"
        )

        self.action_create_haltung = QKan.instance.add_action(
            icon_create_haltung,
            text=self.tr("Haltung erstellen"),
            toolbar="QKan-Elementerzeugung",
            callback=self.run_create_haltung,
            parent=self.iface.mainWindow(),
        )
        self.action_create_haltung.setCheckable(True)
        self.iface.action_create_haltung = self.action_create_haltung

        # Schacht ändern
        icon_change_schacht = str(
            Path(__file__).parent / "res" / "icon_change_schacht.png"
        )

        self.action_change_schacht = QKan.instance.add_action(
            icon_change_schacht,
            text=self.tr("Schacht verschieben"),
            toolbar="QKan-Elementerzeugung",
            callback=self.run_change_schacht,
            parent=self.iface.mainWindow(),
        )
        self.action_change_schacht.setCheckable(True)
        self.iface.action_change_schacht = self.action_change_schacht

        # Haltung ändern
        icon_change_haltung = str(
            Path(__file__).parent / "res" / "icon_change_haltung.png"
        )

        self.action_change_haltung = QKan.instance.add_action(
            icon_change_haltung,
            text=self.tr("Haltung verschieben"),
            toolbar="QKan-Elementerzeugung",
            callback=self.run_change_haltung,
            parent=self.iface.mainWindow(),
        )
        self.action_change_haltung.setCheckable(True)
        self.iface.action_change_haltung = self.action_change_haltung

        # Dieser Teil verhindert das Default-Verhalten beim Bearbeiten
        # des Layers "Haltungen". Stattdessen wird create_haltung
        # erzwungen: mehr Kontrolle über UI-Formular und Daten.
        """
        def on_tool_changed(new_tool, old_tool):

            if self._running_auto:
                return

            tool_name = new_tool.__class__.__name__

            if tool_name != "QgsMapToolDigitizeFeature":
                return

            layer = iface.activeLayer()
            if not layer or layer.name() not in ["Haltungen", "haltungen"]:
                return

            self._running_auto = True

            try:
                iface.actionPan().trigger()

                from .create_haltung import create_haltung
                create_haltung()

            finally:
                self._running_auto = False

        if not self._tool_hooked:
            iface.mapCanvas().mapToolSet.connect(on_tool_changed)
            self._tool_hooked = True
        """

    def run_create_schacht(self):
        """Startet das Werkzeug zum Erstellen eines Schachts."""
        from .create_schacht import create_schacht
        create_schacht()

    def run_create_haltung(self):
        """Startet das Werkzeug zum Erstellen einer Haltung."""
        from .create_haltung import create_haltung
        create_haltung()

    def run_change_schacht(self):
        """Startet das Werkzeug zum Verschieben eines Schachts."""
        from .move_schacht import change_schacht
        change_schacht()

    def run_change_haltung(self):
        """Startet das Werkzeug zum Verschieben einer Haltung."""
        from .move_haltung import change_haltung
        change_haltung()
