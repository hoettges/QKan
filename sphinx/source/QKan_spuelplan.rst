Spülplan
=================

.. index:: Spülplan 
   
Spülplan
-----------------------
							 
Das Tool ermittelt aus Haltungen und bisherigen Reinigungen, welche Haltungen im gewählten Zeitraum fällig sind, und priorisiert sie. 
Daraus bildet es Wochenpakete (Cluster, 4 Tage von Montag bis Donnerstag), die möglichst im Hauptkanal enden, und verteilt sie auf die Teams. 
Die Ergebnisse werden in der QKan-Datenbank gespeichert und als Layer in QGIS angezeigt.

Kurzanleitung:

- QKan-Projekt mit den Layern „Haltungen“ und „Schächte“ öffnen, bei Bedarf Haltungen auswählen.
- Tool „Spülplan“ starten.
- Anfangs- und Enddatum, Spülintervall (Monate), Anzahl Teams, Arbeitszeit (Stunden pro Tag) und Mindestbreite für Hauptkanäle eingeben.
- Mit OK bestätigen.
- Ergebnis in der Layergruppe „Spülplan-Ergebnis“ prüfen.


Hinweis: Jeder Lauf überschreibt das vorherige Ergebnis. Pro Haltung werden 30 Minuten angesetzt, Feiertage werden nicht berücksichtigt.
						
