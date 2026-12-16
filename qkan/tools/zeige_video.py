from qgis.PyQt.QtWidgets import QDialog
from qkan.tools.vlc_error import VlcLoadError
from qkan.utils import get_logger

import os
from qkan import QKan
from qkan.database.dbfunc import DBConnection
from qkan.tools.videoplayer import Videoplayer
from qkan.tools.qkan_utils import get_database_QKan
import sys
import matplotlib.pyplot as plt
import matplotlib.image as mpimg

logger = get_logger("QKan.tools.zeige_video")

class ShowVideo(QDialog):
    """Zeigt Haltungsschäden an"""
    def __init__(self, name: str, untersuchtag, video_offset, time_code, art, foto_ordner):
        super(ShowVideo, self).__init__()

        self.name = name
        self.untersuchtag = untersuchtag
        self.art = art
        self.foto_ordner = foto_ordner
        if video_offset in ['', None, 'NULL']:
            self.video_offset = 0
        else:
            self.video_offset = float(video_offset)

        if time_code in ['', None, 'NULL']:
            self.time_code = 0
        else:
            self.time_code = float(time_code)

        #self.show()

    def show(self):
        """Aktualisiert die Schadensliste"""
        # self.showschaedencolumns = 100
        # self.showlist()

        ordner = QKan.config.videoRootPath
        get_database_QKan()
        with DBConnection(dbname=QKan.config.database.qkan) as db_qkan:

            try:
                name = self.name
                datum = self.untersuchtag
                sql = f"""select datei from videos where name= '{name}' and untersuchtag = '{datum}' and objekt = '{self.art}'"""

                db_qkan.sql(sql)
                data = db_qkan.fetchone()
                if data is None:
                    logger.warning_user(f'Kein Video für Haltung {name} und Datum {datum} gefunden')
                    return
                else:
                    datei = data[0]
                    datei = datei.lstrip("\\/")

                video = os.path.normpath(os.path.join(ordner, datei))
                video = video.lower()
                time_h = 0
                timecode = self.time_code
                if timecode > 0:
                    time_h = int(timecode / 1000000) if timecode > 1000000 else 0
                time_m = (int(timecode / 10000) if timecode > 10000 else 0) - (time_h * 100)
                time_s = (int(timecode / 100) if timecode > 100 else 0) - (time_h * 10000) - (time_m * 100)

                video_offset = self.video_offset
                time = float(time_h / 3600 + time_m / 60 + time_s + video_offset)

                try:
                    window = Videoplayer(video=video, time=time)
                except VlcLoadError:
                    logger.error_user("Could not open/find VLC. Is it installed?")
                else:
                    window.show()
                    window.open_file()
                    window.exec_()

            except ImportError:
                raise Exception(
                    "The QKan main plugin has to be installed for this to work."
                )

    def show_panoramo(self):

        ordner = QKan.config.videoRootPath

        get_database_QKan()
        with DBConnection(dbname=QKan.config.database.qkan) as db_qkan:

            name = self.name
            datum = self.untersuchtag
            sql = f"""select datei from videos where name= '{name}' and untersuchtag = '{datum}' and objekt = '{self.art}'"""

            db_qkan.sql(sql)
            data = db_qkan.fetchone()
            if data is None:
                logger.warning_user(f'Kein Video für Haltung {name} und Datum {datum} gefunden')
                return
            else:
                datei = data[0]
                datei = datei.lstrip("\\/")
            video = os.path.normpath(os.path.join(ordner, datei))
            video = video.lower()
            system = sys.platform

            try:
                if system == "Windows":
                    os.startfile(video)  # Windows öffnet die Datei mit Standardprogramm
                elif system == "Darwin":  # macOS
                    os.system(f"open '{video}'")
                else:  # Linux
                    os.system(f"xdg-open '{video}'")
            except:
                logger.warning_user(f"Video {video} existiert nicht")
                return

    def show_bild(self):

        ordner = QKan.config.fotoRootPath

        # Fenster zur Anzeige des Fotos mit der Taste [ESC] schliessen
        def hide_foto(k):
            if k.key == 'escape':
                plt.close()

        # Foto laden
        foto = self.foto_ordner
        if foto != '':
            foto_path = os.path.normpath(os.path.join(ordner, foto))
            foto_path = foto_path.lower()
            try:
                img = mpimg.imread(foto_path)
            except:
                logger.warning_user(f"Foto {foto_path} existiert nicht")
                return

            # Foto anzeigen
            plt.imshow(img)
            # plt.axis("off")
            plt.connect('key_press_event', hide_foto)
            plt.show()

class ShowMedien(QDialog):
    """ersetzt langfristig die alte Bezeichnung"""
    """Zeigt Haltungsschäden an"""
    def __init__(self, filepath_relative, art, time_code = 0, video_offset = 0):
        super(ShowMedien, self).__init__()

        self.art = art

        self.filepath_relative = filepath_relative

        if video_offset in ['', None, 'NULL']:
            self.video_offset = 0
        else:
            self.video_offset = float(video_offset)

        if time_code in ['', None, 'NULL']:
            self.time_code = 0
        else:
            self.time_code = float(time_code)

        #self.show()

    def show_foto(self):
        """Zeigt ein Schadensfoto an"""

        # Fenster zur Anzeige des Fotos mit der Taste [ESC] schliessen
        def hide_foto(k):
            if k.key == 'escape':
                plt.close()

        ordner = QKan.config.fotoRootPath

        # Foto laden
        if self.filepath_relative == '':
            return

        foto_path = os.path.normpath(os.path.join(ordner, self.filepath_relative)).lower()
        try:
            # Foto anzeigen
            # plt.axis("off")
            if plt.get_fignums() != []:
                plt.close()
            img = mpimg.imread(foto_path)
            plt.imshow(img)
            plt.connect('key_press_event', hide_foto)
            plt.show()
        except:
            logger.warning_user(f"Foto {foto_path} existiert nicht")
            return

    def show_video(self):
        """Zeigt ein SchadensVideo an"""

        ordner = QKan.config.videoRootPath

        try:
            video = os.path.normpath(os.path.join(ordner, self.filepath_relative))
            video = video.lower()
            time_h = 0
            timecode = self.time_code
            if timecode > 0:
                time_h = int(timecode / 1000000) if timecode > 1000000 else 0
            time_m = (int(timecode / 10000) if timecode > 10000 else 0) - (time_h * 100)
            time_s = (int(timecode / 100) if timecode > 100 else 0) - (time_h * 10000) - (time_m * 100)

            video_offset = self.video_offset
            time = float(time_h / 3600 + time_m / 60 + time_s + video_offset)

            try:
                window = Videoplayer(video=video, time=time)
            except VlcLoadError:
                logger.error_user("Could not open/find VLC. Is it installed?")
            else:
                window.show()
                window.open_file()
                window.exec_()

        except ImportError:
            raise Exception(
                "The QKan main plugin has to be installed for this to work."
            )


    def show_panoramo(self):

        ordner = QKan.config.videoRootPath

        video = os.path.normpath(os.path.join(ordner, self.filepath_relative))
        video = video.lower()
        if os.path.exists(video):
            system = sys.platform

            try:
                if system == "Windows":
                    os.startfile(video)  # Windows öffnet die Datei mit Standardprogramm
                elif system == "Darwin":  # macOS
                    os.system(f"open '{video}'")
                else:  # Linux
                    os.system(f"xdg-open '{video}'")
            except:
                logger.warning_user(f"Video {video} existiert nicht")
                return
        else:
            logger.warning_user(f"Video {video} existiert nicht")
