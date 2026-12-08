"""Registriert die Werkzeuge zur Elementerzeugung in QKan."""

from pathlib import Path
from xml.etree import ElementTree

from qgis.core import Qgis, QgsDefaultValue, QgsEditFormConfig, QgsEditorWidgetSetup, QgsField, QgsProject

from qgis.PyQt.QtCore import QCoreApplication, QEvent, QObject, QSettings, QTimer, QVariant, Qt
from qgis.gui import QgisInterface, QgsAttributeForm, QgsAttributeEditorContext
from qgis.PyQt.QtWidgets import QApplication, QMenu, QToolButton
from qgis.PyQt import sip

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


class _KompakteAttributdialoge(QObject):
    """Setzt nur die drei QKan-Formulare beim Öffnen auf ihre natürliche Höhe."""

    def __init__(self, werkzeugwechsel):
        super().__init__()
        self._werkzeugwechsel = werkzeugwechsel
        self._aktiv = True
        QApplication.instance().installEventFilter(self)

    def eventFilter(self, obj, event):
        if not self._aktiv or event.type() != QEvent.Show:
            return False
        # Auch generische QDialog-Wrapper erkennen, aber ausschließlich die
        # drei QKan-Attributformulare behandeln.
        from qgis.PyQt.QtWidgets import QDialog
        if not isinstance(obj, QDialog):
            return False
        form = obj.findChild(QgsAttributeForm)
        if form is None:
            return False
        layer = form.layer()
        if layer is None or Path(layer.editFormConfig().uiForm()).name not in (
                "qkan_schaechte.ui", "qkan_haltungen.ui", "qkan_anschlussleitungen.ui"):
            return False
        if form.mode() == QgsAttributeEditorContext.AddFeatureMode:
            self._werkzeugwechsel.erfassungsdialog(obj, layer)
        # QgsAttributeDialog stellt die gespeicherte Größe in showEvent wieder
        # her. Der am Dialog gebundene Timer läuft erst danach.
        timer = QTimer(obj)
        timer.setSingleShot(True)

        def anpassen():
            if sip.isdeleted(obj):
                return
            try:
                if not self._aktiv or not obj.isVisible() or sip.isdeleted(form):
                    return
                if obj.isMaximized():
                    obj.setWindowState(obj.windowState() & ~Qt.WindowMaximized)
                # Die Mindesthöhe des Inhalts statt des (ggf. großen)
                # sizeHint des äußeren QGIS-Dialogs verwenden. Breite und
                # manuelles späteres Vergrößern bleiben erhalten.
                for widget in (form, obj):
                    widget.updateGeometry()
                    layout = widget.layout()
                    if layout is not None:
                        layout.invalidate()
                        layout.activate()
                layout = obj.layout()
                if layout is not None:
                    minimum = layout.minimumSize().expandedTo(obj.minimumSizeHint())
                else:
                    minimum = obj.minimumSizeHint()
                minimum = minimum.expandedTo(obj.minimumSize())
                if minimum.height() > 0:
                    obj.resize(max(obj.width(), minimum.width()), minimum.height())
            finally:
                if not sip.isdeleted(timer):
                    timer.deleteLater()

        timer.timeout.connect(anpassen)
        timer.start(0)
        return False

    def close(self):
        if self._aktiv:
            self._aktiv = False
            QApplication.instance().removeEventFilter(self)


class _Werkzeugwechsel(QObject):
    """Beendet QKan-Werkzeuge auch beim Wechsel über native QGIS-Aktionen."""

    def __init__(self, modul):
        super().__init__()
        self.modul = modul
        self.iface = modul.iface
        self.canvas = self.iface.mapCanvas()
        self.session = None
        self.wechsel = False
        self._offene_layer = []
        self._abschluss_timer = QTimer(self)
        self._abschluss_timer.setSingleShot(True)
        self._abschluss_timer.timeout.connect(self._bearbeitungen_abschliessen)
        self.canvas.mapToolSet.connect(self._kartenwerkzeug_gewechselt)
        self.iface.currentLayerChanged.connect(self._layer_gewechselt)
        self.canvas.installEventFilter(self)

    @staticmethod
    def _editierbare_layer():
        return {layer.id(): layer for layer in QgsProject.instance().mapLayers().values()
                if hasattr(layer, "isEditable") and layer.isEditable()}

    def starten(self, action, callback, funktion=None):
        if self.wechsel:
            return
        self.wechsel = True
        try:
            bisher = self.session
            self._beenden(pan=True)
            # Vor dem nächsten Werkzeug alte, selbst eröffnete Editiersitzungen
            # abschließen; ein verspäteter Timer darf keine neue Sitzung schließen.
            if not self._bearbeitungen_abschliessen():
                action.setChecked(False)
                return
            if bisher is not None and bisher[0] is action:
                action.setChecked(False)
                return
            action.setChecked(False)
            vorher = self._editierbare_layer()
            try:
                callback()
            except Exception:
                action.setChecked(False)
                if funktion is not None:
                    self._signale_trennen(funktion, self.iface.activeLayer())
                self._abschluss_planen(self._neu_geoeffnet(vorher))
                raise
            tool = self.canvas.mapTool()
            geoeffnet = self._neu_geoeffnet(vorher)
            if action.isChecked() and tool is not None:
                layer = self.iface.activeLayer()
                self.session = (action, tool, layer, funktion, geoeffnet)
                if layer is not None and not sip.isdeleted(layer):
                    layer.editingStopped.connect(self._bearbeitung_beendet)
            else:
                if funktion is not None and getattr(funktion, "_active", False):
                    self._signale_trennen(funktion, self.iface.activeLayer())
                self._abschluss_planen(geoeffnet)
        finally:
            self.wechsel = False

    def _neu_geoeffnet(self, vorher):
        return [layer for key, layer in self._editierbare_layer().items()
                if key not in vorher]

    def _abschluss_planen(self, layer):
        for item in layer:
            if item not in self._offene_layer:
                self._offene_layer.append(item)
        if self._offene_layer:
            # featureAdded/mapToolSet können mitten in einem QGIS-Editierkommando
            # ausgelöst werden. Erst nach Rückkehr in die Ereignisschleife beenden.
            self._abschluss_timer.start(0)

    def _bearbeitungen_abschliessen(self):
        self._abschluss_timer.stop()
        layer, self._offene_layer = self._offene_layer, []
        erfolgreich = True
        wechsel, self.wechsel = self.wechsel, True
        try:
            # In QGIS-Transaktionsgruppen kann das Beenden eines Layers auch
            # andere Layer betreffen. Fremde Sitzungen dann nicht anfassen.
            if layer and self._fremde_transaktion(layer):
                self.iface.messageBar().pushWarning(
                    "QKan", "Gemeinsame Transaktion bleibt zur Sicherung anderer Bearbeitungen aktiv.")
                return False
            for item in layer:
                if sip.isdeleted(item) or not item.isEditable():
                    continue
                # QGIS entscheidet über Speichern/Verwerfen; bestehende fremde
                # Bearbeitungssitzungen sind nicht in dieser Liste enthalten.
                if not self.iface.vectorLayerTools().stopEditing(item, True):
                    erfolgreich = False
                    self.iface.messageBar().pushWarning(
                        "QKan", "Bearbeitungsmodus bleibt zur Sicherung der Änderungen aktiv.")
                    break
        finally:
            self.wechsel = wechsel
        return erfolgreich

    def _fremde_transaktion(self, eigene):
        if QgsProject.instance().transactionMode() == Qgis.TransactionMode.Disabled:
            return False
        ids = {layer.id() for layer in eigene if not sip.isdeleted(layer)}
        return any(key not in ids for key in self._editierbare_layer())

    def erfassungsdialog(self, dialog, layer):
        session = self.session
        if session is None or session[2] is not layer or session[0] not in (
                self.modul.action_create_schacht, self.modul.action_create_haltung,
                self.modul.action_create_anschlussleitung):
            return
        if dialog.property("qkanElementAbbruchVerbunden"):
            return
        dialog.setProperty("qkanElementAbbruchVerbunden", True)

        def abgebrochen():
            # Nach der nativen Dialogbehandlung beenden; nicht während eines
            # laufenden addFeature-Aufrufs den Editierpuffer schließen.
            QTimer.singleShot(0, lambda: self._dialog_abgebrochen(session))

        dialog.rejected.connect(abgebrochen)

    def _dialog_abgebrochen(self, session):
        if self.session is session:
            self._beenden(pan=True)

    @staticmethod
    def _signale_trennen(funktion, layer):
        # Die alten Werkzeuge verwalten ihren Zustand in Funktionsattributen.
        # Beim Kartenwerkzeugwechsel keine fremden Editierpuffer speichern.
        funktion._active = False
        funktion._datenquelle = None
        for name, signal in (("_feature_added_handler", "featureAdded"),
                             ("_geometry_handler", "geometryChanged")):
            handler = getattr(funktion, name, None)
            if handler is not None and layer is not None and not sip.isdeleted(layer):
                try:
                    getattr(layer, signal).disconnect(handler)
                except (TypeError, RuntimeError):
                    pass
            if handler is not None:
                setattr(funktion, name, None)
        if hasattr(funktion, "_geometrie_speicher"):
            funktion._geometrie_speicher = {}
        if hasattr(funktion, "_gestartete_layer"):
            funktion._gestartete_layer = []

    def _beenden(self, pan=False):
        session, self.session = self.session, None
        if session is None:
            return
        action, tool, layer, funktion, geoeffnet = session
        if layer is not None and not sip.isdeleted(layer):
            try:
                layer.editingStopped.disconnect(self._bearbeitung_beendet)
            except (TypeError, RuntimeError):
                pass
        if funktion is not None:
            self._signale_trennen(funktion, layer)
        action.setChecked(False)
        if pan and self.canvas.mapTool() is tool:
            self.iface.actionPan().trigger()
        if self.modul._anschluss_tool is tool:
            self.modul._anschluss_tool_entfernen()
        if self.modul._schachtgeom_tool is tool:
            self.modul._schachtgeom_tool_entfernen()
        self._abschluss_planen(geoeffnet)

    def _kartenwerkzeug_gewechselt(self, neu, alt=None):
        if not self.wechsel and self.session is not None and neu is not self.session[1]:
            self._beenden()

    def _layer_gewechselt(self, layer):
        if not self.wechsel and self.session is not None and layer is not self.session[2]:
            self._beenden(pan=True)

    def _bearbeitung_beendet(self):
        if not self.wechsel:
            self._beenden(pan=True)

    def eventFilter(self, obj, event):
        if (obj is self.canvas and self.session is not None
                and event.type() == QEvent.KeyPress and event.key() == Qt.Key_Escape):
            self._beenden(pan=True)
            return True
        return False

    def close(self):
        self._beenden(pan=True)
        self._abschluss_timer.stop()
        # Beim Plugin-Unload keine Speicherdialoge erzwingen. Unveränderte
        # eigene Sitzungen schließen, geänderte Puffer QGIS überlassen.
        # Eine gemeinsame Transaktion darf beim Entladen nicht indirekt
        # geänderte oder fremde Puffer abschließen.
        if QgsProject.instance().transactionMode() == Qgis.TransactionMode.Disabled:
            for layer in self._offene_layer:
                if not sip.isdeleted(layer) and layer.isEditable() and not layer.isModified():
                    self.iface.vectorLayerTools().stopEditing(layer, True)
        self._offene_layer = []
        self.canvas.removeEventFilter(self)
        self.canvas.mapToolSet.disconnect(self._kartenwerkzeug_gewechselt)
        self.iface.currentLayerChanged.disconnect(self._layer_gewechselt)


class CreateElements(QKanPlugin):
    """Stellt die Werkzeuge zur Erzeugung und Verschiebung von Elementen bereit."""

    def __init__(self, iface: QgisInterface):
        super().__init__(iface)
        self._anschluss_tool = None
        self._anschluss_erstellen = None
        self._schachtgeom_tool = None
        self._kompakte_dialoge = None
        self._werkzeugwechsel = None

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
            add_to_toolbar=False,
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
            add_to_toolbar=False,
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
            add_to_toolbar=False,
            callback=self.run_change_schacht,
            parent=self.iface.mainWindow(),
        )
        self.action_change_schacht.setCheckable(True)
        self.iface.action_change_schacht = self.action_change_schacht

        self.action_change_geom_schacht = QKan.instance.add_action(
            str(Path(__file__).parent / "res/icon_change_geom_schacht.png"),
            text=self.tr("Schachtgeometrie bearbeiten"),
            toolbar="QKan-Elementerzeugung", add_to_toolbar=False,
            callback=self.run_change_geom_schacht,
            parent=self.iface.mainWindow(), checkable=True,
        )

        # Haltung ändern
        icon_change_haltung = str(
            Path(__file__).parent / "res" / "icon_change_haltung.png"
        )

        self.action_change_haltung = QKan.instance.add_action(
            icon_change_haltung,
            text=self.tr("Haltung verschieben"),
            toolbar="QKan-Elementerzeugung",
            add_to_toolbar=False,
            callback=self.run_change_haltung,
            parent=self.iface.mainWindow(),
        )
        self.action_change_haltung.setCheckable(True)
        self.iface.action_change_haltung = self.action_change_haltung

        # Zwei neue Aktionen, im Hauptmenü einzeln und in der Leiste gruppiert.
        res = Path(__file__).parent / "res"
        self.action_create_anschlussleitung = QKan.instance.add_action(
            str(res / "icon_create_anschlussleitung.png"),
            text=self.tr("Anschlussleitung erstellen"),
            toolbar="QKan-Elementerzeugung", add_to_toolbar=False,
            callback=self.run_create_anschlussleitung,
            parent=self.iface.mainWindow(), checkable=True,
        )
        self.action_change_anschlussleitung = QKan.instance.add_action(
            str(res / "icon_change_anschlussleitung.png"),
            text=self.tr("Anschlussleitung verschieben"),
            toolbar="QKan-Elementerzeugung", add_to_toolbar=False,
            callback=self.run_change_anschlussleitung,
            parent=self.iface.mainWindow(), checkable=True,
        )
        self._dropdowns_anlegen()
        self._werkzeugwechsel = _Werkzeugwechsel(self)
        self._kompakte_dialoge = _KompakteAttributdialoge(self._werkzeugwechsel)

        # Formularinitialisierung und native Haltungserfassung aus PR #63.
        self.iface.actionAddFeature().triggered.connect(self._prepare_haltung_form)
        self.iface.currentLayerChanged.connect(self._capture_layer_changed)
        self.iface.projectRead.connect(self._prepare_project_forms)
        self._prepare_project_forms()
        self.iface.actionAddFeature().changed.connect(self._sync_haltung_button)
        self._sync_haltung_button()

    def run_create_schacht(self):
        """Startet das Werkzeug zum Erstellen eines Schachts."""
        from .create_schacht import create_schacht
        self._werkzeugwechsel.starten(self.action_create_schacht, create_schacht, create_schacht)

    def run_create_haltung(self, checked=True):
        self._werkzeugwechsel.starten(self.action_create_haltung, self._haltung_starten)

    def _haltung_starten(self):
        """Startet das native QGIS-Werkzeug zum Erstellen einer Haltung."""
        from .datenquelle import datenquelle_des_projekts, layer_finden

        # Erst nach erfolgreicher Aktivierung als gedrückt anzeigen.
        self.action_create_haltung.setChecked(False)
        project = QgsProject.instance()
        source = datenquelle_des_projekts(
            project, ("haltungen", "schaechte"), tabellen_direkt_pruefen=False,
        )
        if source is None:
            self.iface.messageBar().pushWarning("QKan", "Kein eindeutiger QKan-Layer Haltungen gefunden.")
            return
        layer = layer_finden(project, "haltungen", source)
        if layer is None or layer_finden(project, "schaechte", source) is None:
            self.iface.messageBar().pushWarning("QKan", "Bitte Haltungen und Schächte laden.")
            return
        self.iface.setActiveLayer(layer)
        if not layer.isEditable() and not layer.startEditing():
            self.iface.messageBar().pushWarning("QKan", "Bearbeitungsmodus konnte nicht gestartet werden.")
            return
        capture = self.iface.actionAddFeature()
        if not capture.isEnabled():
            self.iface.messageBar().pushWarning("QKan", "Linienerfassung ist für diesen Layer deaktiviert.")
            return
        self._prepare_haltung_form()
        if not capture.isChecked():
            capture.trigger()
        self._sync_haltung_button()
        if self.action_create_haltung.isChecked():
            self.iface.digitizeToolBar().show()
            dock = self.iface.cadDockWidget()
            dock.show()
            enable = dock.enableAction()
            if enable and enable.isEnabled() and not enable.isChecked():
                enable.trigger()

    def run_change_schacht(self):
        """Startet das Werkzeug zum Verschieben eines Schachts."""
        from .move_schacht import change_schacht
        self._werkzeugwechsel.starten(self.action_change_schacht, change_schacht, change_schacht)

    def run_change_geom_schacht(self):
        self._werkzeugwechsel.starten(self.action_change_geom_schacht,
                                     self._schachtgeom_starten)

    def _schachtgeom_starten(self):
        from .change_geom_schacht import (
            SchachtgeometrieBearbeiten, modus_waehlen, schachtlayer,
            _formular_vorbereiten, warnung,
        )
        action = self.action_change_geom_schacht
        try:
            anlegen = modus_waehlen()
            if anlegen is None:
                return
            punkte, layer = schachtlayer()
            _formular_vorbereiten(punkte, layer)
            bereits_editierbar = layer.isEditable()
            if not bereits_editierbar and not layer.startEditing():
                raise ValueError("Bearbeitungsmodus für 'Geometrien' konnte nicht gestartet werden.")
            self.iface.setActiveLayer(layer)
            for ziel in (punkte, layer):
                node = QgsProject.instance().layerTreeRoot().findLayer(ziel.id())
                if node is not None:
                    node.setItemVisibilityCheckedParentRecursive(True)
            self._schachtgeom_tool_entfernen()
            tool = SchachtgeometrieBearbeiten(punkte, layer, anlegen)
            self._schachtgeom_tool = tool
            tool.setAction(action)
            self.iface.mapCanvas().setMapTool(tool)
            action.setChecked(True)
            self.iface.digitizeToolBar().show()
            dock = self.iface.cadDockWidget()
            dock.show()
            enable = dock.enableAction()
            if enable and enable.isEnabled() and not enable.isChecked():
                enable.trigger()
            if bereits_editierbar:
                self.iface.messageBar().pushWarning(
                    "QKan", "Vorhandene Bearbeitung bleibt aktiv; bitte Änderungen über QGIS speichern.")
        except (ValueError, RuntimeError) as err:
            self._schachtgeom_tool_entfernen()
            action.setChecked(False)
            warnung(str(err))

    def _schachtgeom_tool_entfernen(self):
        tool = self._schachtgeom_tool
        self._schachtgeom_tool = None
        if tool is None:
            return
        if self.iface.mapCanvas().mapTool() is tool:
            self.iface.actionPan().trigger()
        tool.dispose()
        tool.deleteLater()

    def run_change_haltung(self):
        """Startet das Werkzeug zum Verschieben einer Haltung."""
        from .move_haltung import change_haltung
        self._werkzeugwechsel.starten(self.action_change_haltung, change_haltung, change_haltung)

    def _prepare_project_forms(self):
        for layer in QgsProject.instance().mapLayers().values():
            self._prepare_standard_form(layer)

    def _prepare_standard_form(self, layer):
        """Übernimmt das Namensfeld aus dem mitgelieferten Feldstil."""
        from .datenquelle import layerdaten

        forms = {
            "Schächte": ("schaechte", "schnam", "Schächte.qml"),
            "Haltungen": ("haltungen", "haltnam", "Haltungen.qml"),
            "HA-Leitungen": ("anschlussleitungen", "leitnam", "HA-Leitungen.qml"),
            "Anschlussleitungen": ("anschlussleitungen", "leitnam", "HA-Leitungen.qml"),
        }
        if layer is None or layer.name() not in forms or not layer.isValid():
            return
        table, field, style_file = forms[layer.name()]
        source = layerdaten(layer)
        if not source or source[0] != table:
            return
        index = layer.fields().indexFromName(field)
        if index < 0:
            return
        marker = "qkan/standardFormVersion"
        directory = Path(__file__).resolve().parents[1]
        editor = layer.editorWidgetSetup(index)
        if layer.customProperty(marker, "") != "3.4.23.5" or editor.type() == "QKanObjektname":
            style = ElementTree.parse(directory / "templates/qml" / style_file)
            widget = style.find(f"fieldConfiguration/field[@name='{field}']/editWidget")
            default = style.find(f"defaults/default[@field='{field}']")
            if editor.type() != widget.get("type"):
                layer.setEditorWidgetSetup(index, QgsEditorWidgetSetup(widget.get("type"), {}))
            expr = default.get("expression")
            if table == "haltungen":
                from qgis.core import QgsExpression
                from .datenquelle import layer_finden
                nodes = layer_finden(QgsProject.instance(), "schaechte", source[1])
                if nodes is not None:
                    expr = expr.replace("coalesce(layer_property('schaechte20161220162259105','id'), 'Schächte')",
                                        QgsExpression.quotedString(nodes.id()))
            definition = QgsDefaultValue(expr, default.get("applyOnUpdate") == "1")
            if layer.defaultValueDefinition(index) != definition:
                layer.setDefaultValueDefinition(index, definition)
            layer.setCustomProperty(marker, "3.4.23.5")

        # Auch bereits migrierte Projekte können einen veralteten Formularpfad
        # oder ein anderes Layout gespeichert haben. Die Versionsmarkierung
        # darf nur die Migration der Feldvorgaben überspringen.
        config = layer.editFormConfig()
        path = str(directory / "forms" / ("qkan_" + table + ".ui"))
        if (config.uiForm() != path
                or config.layout() != QgsEditFormConfig.UiFileLayout
                or config.suppress() != QgsEditFormConfig.SuppressOff):
            config.setUiForm(path)
            config.setLayout(QgsEditFormConfig.UiFileLayout)
            config.setSuppress(QgsEditFormConfig.SuppressOff)
            layer.setEditFormConfig(config)

    def _sync_haltung_button(self):
        from .datenquelle import layerdaten

        capture = self.iface.actionAddFeature()
        layer = self.iface.activeLayer()
        active = False
        if capture.isEnabled() and capture.isChecked() and layer and layer.name() == "Haltungen":
            source = layerdaten(layer)
            active = bool(source and source[0] == "haltungen" and layer.isEditable())
        self.action_create_haltung.setChecked(active)

    def _capture_layer_changed(self, layer):
        self._sync_haltung_button()
        if self.iface.actionAddFeature().isChecked():
            self._prepare_haltung_form()

    def _prepare_haltung_form(self, checked=False):
        """Aktiviert das Erfassungsformular auch bei älteren Projekteinstellungen."""
        from .datenquelle import layerdaten, layer_finden

        layer = self.iface.activeLayer()
        self._prepare_standard_form(layer)
        source = layerdaten(layer)
        if source and source[0] == "anschlussleitungen" and layer.name() in ("HA-Leitungen", "Anschlussleitungen"):
            self._prepare_anschlussleitung(layer, source[1])
            return
        if not source or source[0] != "haltungen" or layer.name() != "Haltungen":
            return

        plugin_dir = Path(__file__).resolve().parents[1]
        config = layer.editFormConfig()
        path = str(plugin_dir / "forms" / "qkan_haltungen.ui")
        if config.uiForm() != path or config.suppress() != QgsEditFormConfig.SuppressOff or config.layout() != QgsEditFormConfig.UiFileLayout:
            config.setUiForm(path)
            config.setLayout(QgsEditFormConfig.UiFileLayout)
            config.setSuppress(QgsEditFormConfig.SuppressOff)
            layer.setEditFormConfig(config)

        manholes = layer_finden(QgsProject.instance(), "schaechte", source[1])
        if manholes is None:
            return

        # Die Ausdrücke bleiben im Layerstil. Projektbezogene Layer-IDs
        # werden erst beim Übernehmen der Konfiguration aufgelöst.
        if not hasattr(self, "_haltung_style"):
            self._haltung_style = ElementTree.parse(plugin_dir / "templates" / "qml" / "Haltungen.qml")
        style = self._haltung_style
        template_ref = "coalesce(layer_property('schaechte20161220162259105','id'), 'Schächte')"
        from qgis.core import QgsExpression
        layer_ref = QgsExpression.quotedString(manholes.id())
        for default in style.findall("defaults/default"):
            expression = default.get("expression")
            index = layer.fields().indexFromName(default.get("field"))
            if expression and index >= 0:
                definition = QgsDefaultValue(expression.replace(template_ref, layer_ref))
                if layer.defaultValueDefinition(index) != definition:
                    layer.setDefaultValueDefinition(index, definition)

        for field in style.findall("expressionfields/field"):
            name = field.get("name")
            if not name.startswith("schacht_"):
                continue
            expression = field.get("expression").replace(template_ref, layer_ref)
            index = layer.fields().indexFromName(name)
            if index < 0:
                layer.addExpressionField(expression, QgsField(name, QVariant.Double))
            elif layer.expressionField(index) and layer.expressionField(index) != expression:
                layer.updateExpressionField(index, expression)

        for name in ("schoben", "schunten"):
            index = layer.fields().indexFromName(name)
            if index < 0:
                continue
            setup = layer.editorWidgetSetup(index)
            options = setup.config()
            binding = dict(Layer=manholes.id(), LayerName=manholes.name(),
                           LayerSource=manholes.source(), LayerProviderName=manholes.providerType(),
                           Key="schnam", Value="schnam", AllowNull=True)
            if setup.type() != "ValueRelation" or any(options.get(k) != v for k, v in binding.items()):
                options.update(binding)
                layer.setEditorWidgetSetup(index, QgsEditorWidgetSetup("ValueRelation", options))

    def _prepare_anschlussleitung(self, layer, source):
        """Bindet Erfassungsvorgaben an die Layer der gewählten Datenquelle."""
        from qgis.core import QgsExpression
        from .datenquelle import layer_finden

        project = QgsProject.instance()
        manholes = layer_finden(project, "schaechte", source)
        pipes = layer_finden(project, "haltungen", source)
        directory = Path(__file__).resolve().parents[1]
        if not hasattr(self, "_anschluss_style"):
            self._anschluss_style = ElementTree.parse(directory / "templates/qml/HA-Leitungen.qml")
        for field in ("haltnam", "schoben", "schunten"):
            index = layer.fields().indexFromName(field)
            if index < 0:
                continue
            expr = self._anschluss_style.find(f"defaults/default[@field='{field}']").get("expression")
            for template_id, target in (("schaechte20161220162259105", manholes), ("haltungen20161016203756230", pipes)):
                expr = expr.replace(QgsExpression.quotedString(template_id),
                                    QgsExpression.quotedString(target.id()) if target else "NULL")
            default = QgsDefaultValue(expr)
            if layer.defaultValueDefinition(index) != default:
                layer.setDefaultValueDefinition(index, default)
            setup = layer.editorWidgetSetup(index)
            if field != "haltnam":
                if setup.type() != "TextEdit":
                    layer.setEditorWidgetSetup(index, QgsEditorWidgetSetup("TextEdit", {}))
            elif pipes:
                options = dict(setup.config(), Layer=pipes.id(), LayerName=pipes.name(),
                               LayerSource=pipes.source(), LayerProviderName=pipes.providerType(),
                               Key="haltnam", Value="haltnam", AllowNull=True)
                if setup.type() != "ValueRelation" or setup.config() != options:
                    layer.setEditorWidgetSetup(index, QgsEditorWidgetSetup("ValueRelation", options))
        config = layer.editFormConfig()
        path = str(directory / "forms/qkan_anschlussleitungen.ui")
        if config.uiForm() != path or config.layout() != QgsEditFormConfig.UiFileLayout or config.suppress() != QgsEditFormConfig.SuppressOff:
            config.setUiForm(path)
            config.setLayout(QgsEditFormConfig.UiFileLayout)
            config.setSuppress(QgsEditFormConfig.SuppressOff)
            layer.setEditFormConfig(config)

    def _dropdowns_anlegen(self):
        """Die Menüaktionen als drei Toolbar-Dropdowns anbieten."""
        toolbar = QKan.instance.toolbar_5
        if toolbar is None:
            return
        settings = QSettings()
        gruppen = (
            ("Schacht", self.action_create_schacht, self.action_change_schacht,
             self.action_change_geom_schacht),
            ("Haltung", self.action_create_haltung, self.action_change_haltung),
            ("Anschlussleitung", self.action_create_anschlussleitung,
             self.action_change_anschlussleitung),
        )
        # Bisherige Einzeleinstellungen auf die neuen Gruppen abbilden.
        # Sind beide früheren Buttons ausgeblendet, bleibt die Gruppe ausgeblendet.
        prefix = "QKan/toolbarButtons/QKan-Elementerzeugung/"
        for name, erstellen, verschieben, *weitere in gruppen:
            aktionen = (erstellen, verschieben, *weitere)
            titel = self.tr(name)
            if not settings.contains(prefix + titel):
                keys = [prefix + a.text() for a in (erstellen, verschieben)]
                if any(settings.contains(key) for key in keys):
                    settings.setValue(prefix + titel,
                                      any(settings.value(key, True, type=bool) for key in keys))
            button = QToolButton(toolbar)
            button.setIcon(erstellen.icon())
            button.setToolTip(titel)
            button.setAutoRaise(True)
            button.setIconSize(toolbar.iconSize())
            toolbar.iconSizeChanged.connect(button.setIconSize)
            button.setPopupMode(QToolButton.InstantPopup)
            menu = QMenu(button)
            for action in aktionen:
                menu.addAction(action)
            button.setMenu(menu)
            button.setCheckable(True)

            def aktualisieren(_checked=False, b=button, e=erstellen, a=aktionen, t=titel):
                aktiv = next((item for item in reversed(a) if item.isChecked()), None)
                b.setChecked(aktiv is not None)
                b.setIcon((aktiv or e).icon())
                b.setToolTip(aktiv.text() + " (aktiv)" if aktiv is not None else t)

            for action in aktionen:
                action.toggled.connect(aktualisieren)
            aktualisieren()
            widget_action = toolbar.addWidget(button)
            widget_action.setText(titel)
            # ToolbarManager kennt QWidgetAction bereits (Netzverfolgung).

    def _anschlusswerkzeug_starten(self, erstellen):
        from .anschlussleitung import netzlayer, warnung
        canvas = self.iface.mapCanvas()
        action = (self.action_create_anschlussleitung if erstellen
                  else self.action_change_anschlussleitung)
        try:
            layer, haltung, knoten = netzlayer()
            if not layer.isEditable() and not layer.startEditing():
                raise ValueError("Der Bearbeitungsmodus konnte nicht gestartet werden.")
            self._anschluss_tool_entfernen()
            if erstellen:
                # Das eigene MapTool löst actionAddFeature nicht aus.
                from .datenquelle import layerdaten
                self._prepare_standard_form(layer)
                source = layerdaten(layer)
                if source is None:
                    raise ValueError("Die Datenquelle der Anschlussleitung ist nicht eindeutig.")
                self._prepare_anschlussleitung(layer, source[1])
                from .create_anschlussleitung import AnschlussleitungErstellen
                tool = AnschlussleitungErstellen(layer, haltung, knoten)
            else:
                from .move_anschlussleitung import AnschlussleitungVersetzen
                tool = AnschlussleitungVersetzen(layer, haltung, knoten)
            self.iface.setActiveLayer(layer)
            tool.setAction(action)
            self._anschluss_tool = tool
            self._anschluss_erstellen = erstellen
            canvas.setMapTool(tool)
            action.setChecked(True)
            self.iface.digitizeToolBar().show()
            dock = self.iface.cadDockWidget()
            dock.show()
            enable = dock.enableAction()
            if enable and enable.isEnabled() and not enable.isChecked():
                enable.trigger()
        except (ValueError, RuntimeError) as err:
            self._anschluss_tool_entfernen()
            action.setChecked(False)
            warnung(str(err))

    def run_create_anschlussleitung(self):
        self._werkzeugwechsel.starten(self.action_create_anschlussleitung,
                                     lambda: self._anschlusswerkzeug_starten(True))

    def run_change_anschlussleitung(self):
        self._werkzeugwechsel.starten(self.action_change_anschlussleitung,
                                     lambda: self._anschlusswerkzeug_starten(False))

    def _anschluss_tool_entfernen(self):
        tool = self._anschluss_tool
        self._anschluss_tool = None
        self._anschluss_erstellen = None
        if tool is None:
            return
        if self.iface.mapCanvas().mapTool() is tool:
            self.iface.actionPan().trigger()
        if hasattr(tool, "dispose"):
            tool.dispose()
        tool.deleteLater()

    def unload(self):
        if self._werkzeugwechsel is not None:
            self._werkzeugwechsel.close()
            self._werkzeugwechsel = None
        if self._kompakte_dialoge is not None:
            self._kompakte_dialoge.close()
            self._kompakte_dialoge = None
        self.iface.actionAddFeature().triggered.disconnect(self._prepare_haltung_form)
        self.iface.currentLayerChanged.disconnect(self._capture_layer_changed)
        self.iface.projectRead.disconnect(self._prepare_project_forms)
        self.iface.actionAddFeature().changed.disconnect(self._sync_haltung_button)
        self._anschluss_tool_entfernen()
        self._schachtgeom_tool_entfernen()
        super().unload()
