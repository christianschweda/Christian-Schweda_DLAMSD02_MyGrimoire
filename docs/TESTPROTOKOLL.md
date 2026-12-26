# Testprotokoll MyGrimoire v1.0

Testumgebung: Xcode 14.2, iOS-Simulator 16.2 (iPhone 14, iPhone SE 3. Generation)
Automatische Tests: 18 Unit-Tests (Fragenkatalog, Navigation, Auswertung)

| Nr. | Testfall | Erwartetes Ergebnis | Ergebnis |
|-----|----------|---------------------|----------|
| 1 | App-Start | Dunkler Startbildschirm ohne weißen Blitz, Intro mit leuchtendem Buch | |
| 2 | Name leer oder nur Leerzeichen | „Weiter“ deaktiviert | |
| 3 | Name eingeben, Enter | Erste Frage erscheint | |
| 4 | Einfachauswahl | „Weiter“ erst nach Auswahl aktiv, Auswahl änderbar | |
| 5 | Schieberegler | Fünf Stufen, Beschriftung wechselt mit | |
| 6 | Zurück | Vorherige Frage mit gespeicherter Antwort | |
| 7 | Zurück auf Frage 1 | Namenseingabe, Name erhalten | |
| 8 | Abbrechen | Sicherheitsabfrage, danach Neustart | |
| 9 | Letzte Frage | Button „Grimoire erhalten“ | |
| 10 | Ergebnis | Enthüllung, Attribut, Beschreibung, Kleeblatt, Diagramm | |
| 11 | Konsequente Antworten | Fünfblättriges Grimoire | |
| 12 | Ausgeglichene Antworten | Vierblättriges Grimoire | |
| 13 | Teilen | Teilen-Menü mit Bild und Text | |
| 14 | Bild sichern | Abfrage, danach Bild in Fotos | |
| 15 | Neue Zeremonie | Zurück zum Intro, alles zurückgesetzt | |
| 16 | iPhone SE | Alle Texte vollständig, Buttons sichtbar | |
| 17 | Größte Schrift | Texte umbrechen, Inhalte scrollbar, nichts abgeschnitten | |
| 18 | Bewegung reduzieren | Kein Leuchten, keine Drehung | |
| 19 | VoiceOver (Accessibility Inspector) | Auswahl „ausgewählt“, Regler mit Klartext, Grimoire als ein Element | |
| 20 | Dunkelheit-Grimoire | Einband hebt sich vom Hintergrund ab | |

