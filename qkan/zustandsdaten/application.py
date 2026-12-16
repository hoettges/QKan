from qgis.gui import QgisInterface
from PyQt5.QtWidgets import QToolBar, QToolButton, QMenu, QAction
from PyQt5.QtGui import QIcon
from qkan import QKan
from qkan.plugin import QKanPlugin

from qkan.utils import get_logger
logger = get_logger("QKan")

from ._filterzustand import Filter
from .application_dialog import FilterZustandDialog

# noinspection PyUnresolvedReferences
from . import resources  # noqa: F401

class FilterZustand(QKanPlugin):
    def __init__(self, iface: QgisInterface):
        super().__init__(iface)

        self.select_dlg = FilterZustandDialog(default_dir=self.default_dir, tr=self.tr)

        self.toolbar = None

    # noinspection PyPep8Naming
    def initGui(self) -> None:
        icon_import = ":/plugins/qkan/zustandsdaten/res/icon_filter.png"
        QKan.instance.add_action(
            icon_import,
            text=self.tr("Anzeigefilter Zustandsdaten"),
            toolbar='QKan-Inspektion',
            callback=self.run,
            parent=self.iface.mainWindow(),
        )

        toolbar_name = 'QKan-Inspektion'
        self.toolbar = self.iface.mainWindow().findChild(QToolBar, toolbar_name)
        # Abbruch für automatisierte Tests
        if self.toolbar is None:
            return

        action_to_remove = None
        for action in self.toolbar.actions():
            if action.text() == "Anzeigefilter Zustandsdaten":
                action_to_remove = action
                break

        if action_to_remove:
            self.toolbar.removeAction(action_to_remove)

        dropdown_button = QToolButton()
        icon = QIcon(icon_import)
        dropdown_button.setIcon(icon)
        # dropdown_button.setText("Mein Button")  # Text des Buttons
        dropdown_button.setToolTip("Anzeigefilter Zustandsdaten")  # Tooltip
        dropdown_button.setPopupMode(QToolButton.InstantPopup)
        dropdown_button.setMenu(QMenu())

        dropdown_menu = dropdown_button.menu()

        action1 = QAction("Alle Zustandsdaten", dropdown_menu)
        action1.setStatusTip("Alle Zustandsdaten anzeigen")
        action1.triggered.connect(self.alleDaten_clicked)
        dropdown_menu.addAction(action1)

        action2 = QAction("Aktuelle Zustandsdaten", dropdown_menu)
        action2.setStatusTip("Aktuelle Zustandsdaten anzeigen")
        action2.triggered.connect(self.alleAktuell_clicked)
        dropdown_menu.addAction(action2)

        action3 = QAction("Zustandsdaten für Inspektionsdatum", dropdown_menu)
        action3.setStatusTip("Zustandsdaten für Inspektionsdatum anzeigen")
        action3.triggered.connect(self.alleInspektionsdatum_clicked)
        dropdown_menu.addAction(action3)

        action4 = QAction("Alle Zustandsdaten zum gewählten Objekt", dropdown_menu)
        action4.setStatusTip("Bitte ein Objekt auswählen")
        action4.triggered.connect(self.objektDaten_clicked)
        dropdown_menu.addAction(action4)

        action5 = QAction("Aktuelle Zustandsdaten zum gewählten Objekt", dropdown_menu)
        action5.setStatusTip("Bitte ein Objekt auswählen")
        action5.triggered.connect(self.objectAktuell_clicked)
        dropdown_menu.addAction(action5)

        action6 = QAction("Zustandsdaten für Inspektionsdatum zum gewählten Objekt", dropdown_menu)
        action6.setStatusTip("Bitte ein Objekt auswählen")
        action6.triggered.connect(self.objectInspektionsdatum_clicked)
        dropdown_menu.addAction(action6)

        action7 = QAction("Anzeigefilter deaktivieren", dropdown_menu)
        action7.setStatusTip("Anzeigefilter deaktivieren")
        action7.triggered.connect(self.unload)
        dropdown_menu.addAction(action7)

        self.toolbar.addWidget(dropdown_button)

    def alleDaten_clicked(self):
        imp = Filter()
        imp.filter_off()

    def alleAktuell_clicked(self):
        imp = Filter(selected_aktuell=True)
        imp.filter_set()

    def alleInspektionsdatum_clicked(self):
        imp = Filter(selected_inspektionsdatum=True)
        imp.filter_set()

    def objektDaten_clicked(self):
        imp = Filter(selected_object=True)
        imp.filter_set()

    def objectAktuell_clicked(self):
        imp = Filter(selected_object=True, selected_aktuell=True)
        imp.filter_set()

    def objectInspektionsdatum_clicked(self):
        imp = Filter(selected_object=True, selected_inspektionsdatum=True)
        imp.filter_set()

    def unload(self) -> None:
        imp = Filter()
        imp.release_filter()

    def run(self):
        pass
