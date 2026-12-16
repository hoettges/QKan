Zustandsdaten
=============

Schadensdaten können für Haltungen, Schächte, und Anschlussleitungen verarbeitet werden. 

Anzeige von Schadensdaten
+++++++++++++++++++++++++

Nach dem Import von Untersuchungsdaten mit einer der in QKan enthaltenen Importfunktionen werden automatisch 
für jedes untersuchte Objekt in der Gruppe :guilabel:`Inspektionsdaten` zwei Layer angelegt. Der erste 
enthält je Inspektion ein Objekt und der zweite für jeden einzelnen erfassten Schaden einen Datensatz. 

.. image:: ./QKan_Bilder/Gruppe_Inspektionsdaten.png 

Anzeige von Schadensfotos und -videos
+++++++++++++++++++++++++++++++++++++

Fotos und Videos können auf zwei Wegen angezeigt werden.

1. Mit dem Werkzeug :guilabel:`Inspektionen` ist 
eine Beareitung aller Untersuchungsdaten für eine gewählte Haltung möglich. Zusätzlich können Haltungsberichte 
als PDF-Dateien erzeugt werden. 

2. Für die Layer mit den "Einzelschäden" stehen Aktionen zur Anzeige des mit dem Schaden verbundenen Fotos bzw. 
Videos zur Verfügung. 

Anzeige mit Layeraktionen
-------------------------

Fotos und Videos können mit Hilfe von Layeraktionen angezeigt werden. Dazu muss zunächst ein Layer 
**Einzelschäden_Haltungen** oder entsprechend für Schächte bzw. Anschlussleitungen ausgewählt werden. 
Anschließend kann mit dem Icon :guilabel:`Aktion ausführen` zunächst die gewünschte Funktion ausgewählt 
und dann durch Klick auf eine untersuchte Haltung (bzw. Schacht, Anschlussleitung) das Foto/video 
angezeigt werden.

.. image:: ./QKan_Bilder/Aktionen_Einzhelschaeden.png
    :name: Aktionen zur Anzeige von Schadensfotos und -videos

Insbesondere für den Fall, dass zu viele Schadensdaten angezeigt werden und die Darstellung unübersichtlich 
wird, kann die Anzeige auf ein einzelnes Objekt und eine einzelne Untersuchung reduziert werden. 


Wartungsfunktion: Aktualisierung der Schadensdaten
+++++++++++++++++++++++++++++++++++++++++++++++++

Die Schadensdaten werden in QKan durch geknickte Verbindungslinien an den untersuchten Objekten angezeigt. Diese 
Grafikobjekte können nachträglich erzeugt oder oder mit geänderten Abstaänden angepasst werden. Dies ist 
beispielsweise dann notwendig, wenn manuell Schadensdaten in der QKan-Datenbank hinzugefügt werden. 

.. image:: ./QKan_Bilder/Schadenstext.png

Dazu rufen Sie die Funktion |Tool_Optionen| :guilabel:`QKan` > :guilabel:`Allgemein` > :guilabel:`Optionen` auf 
und wechseln zur Karteikarte :guilabel:`Darstellung`

.. |Tool_Optionen| image:: ./QKan_Bilder/Tool_optionen.png
                             :width: 1.25 em

.. image:: ./QKan_Bilder/optionen2.png
    :name: Optionen zur Darstellung

Dort stehen mehrere Parameter zur Festlegung der Abstände der Schadenstexte zur Verfügung. Da die Neuberechnung 
einige Minuten in Anspruch nehmen kann, muss dazu extra das Schaltkästchen :guilabel:`Textoptionen aktualisieren` 
angeklickt werden. Dabei erscheint eine entsprechende Warnung. 
