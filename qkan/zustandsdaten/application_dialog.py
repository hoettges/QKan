from typing import Callable, Optional
from qgis.PyQt.QtWidgets import QWidget, QDialog

# uic.loadUiType() entfällt

class _Dialog(QDialog):
    def __init__(
        self,
        default_dir: str,
        tr: Callable,
        parent: Optional[QWidget] = None,
    ):
        # noinspection PyArgumentList
        super().__init__(parent)
        self.default_dir = str(default_dir)
        self.tr = tr


class FilterZustandDialog(_Dialog):  # type: ignore

    def __init__(self,
        default_dir: str,
        tr: Callable,
        parent: Optional[QWidget] = None,
    ):
        super().__init__(default_dir, tr, parent)
