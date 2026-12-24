# Konzept MyGrimoire

## Ziel
Ein kurzes, unterhaltsames Self-Assessment: Nutzer:innen beantworten Fragen zu ihrem Verhalten
und ihren Vorlieben und erfahren, welches Magie-Attribut am besten zu ihrer Persönlichkeit passt.

## Zielgruppe
- Fans von „Black Clover“ und Anime allgemein, ca. 14 bis 30 Jahre
- nutzen die App spontan, z. B. unterwegs oder mit Freunden, Dauer etwa 3 bis 5 Minuten
- erwarten ein Ergebnis, das sie teilen und vergleichen können

## Nutzungsszenario
Eine Person sieht die App bei einer Freundin, will selbst wissen, welches Grimoire sie bekäme,
spielt den Test einmal durch und vergleicht das Ergebnis mit anderen.

## Funktionen
Pflicht (laut Aufgabenstellung):
1. Einleitender Screen mit der Zielsetzung des Tests
2. Mehrere aufeinanderfolgende Frage-Screens
3. Anzeige des Ergebnisses

Geplant darüber hinaus:
- Namenseingabe, damit das Grimoire personalisiert ist
- Zwei Fragetypen: Einfachauswahl und Schieberegler
- Ergebnis als Grimoire mit Attribut, Beschreibung und Balkendiagramm aller Attribute
- Nebenattribut („Feuer mit Wind-Einschlag“)
- Easter Egg: vierblättriges Grimoire bei sehr ausgeglichenem Profil,
  fünfblättriges bei extrem einseitigem Profil

Bewusst nicht geplant: Benutzerkonten, Online-Funktionen, Speicherung von Verläufen.

## Magie-Attribute
| Attribut   | Persönlichkeit                          |
|------------|-----------------------------------------|
| Feuer      | leidenschaftlich, impulsiv, mitreißend  |
| Wasser     | ruhig, anpassungsfähig, einfühlsam      |
| Wind       | freiheitsliebend, spontan, neugierig    |
| Erde       | beständig, zuverlässig, geduldig        |
| Licht      | idealistisch, ehrgeizig, gerecht        |
| Dunkelheit | nachdenklich, unabhängig, geheimnisvoll |

## Auswertungsregeln
- Jede Antwort vergibt Punkte an ein oder mehrere Attribute. Beim Schieberegler werden
  die Punkte beider Enden anteilig nach der Position verteilt (5 Stufen).
- Pro Attribut wird der Anteil an der erreichbaren Höchstpunktzahl berechnet.
  Ein Test stellt sicher, dass alle Attribute dieselbe Höchstpunktzahl haben.
- Hauptattribut: höchste Punktzahl. Bei Gleichstand gewinnt das Attribut, das öfter
  erste Wahl einer Antwort war; danach entscheidet die feste Reihenfolge.
- Nebenattribut: Platz 2.
- Vierblättriges Grimoire: Abstand zwischen höchstem und niedrigstem Anteil höchstens 20 Prozentpunkte.
- Fünfblättriges Grimoire: Hauptattribut erreicht mindestens 90 % seiner Höchstpunktzahl.
- Sonst: dreiblättriges Grimoire.
- Die Schwellen wurden per Simulation mit 20.000 Durchläufen gewählt: Bei zufälligen
  Antworten erhalten ca. 7 % ein vierblättriges und praktisch niemand ein fünfblättriges
  Grimoire; sehr konsequente Antworten führen häufig zum fünften Blatt.

## Gestaltung
- Keine Bilder aus dem Anime (Urheberrecht), stattdessen SF Symbols, eigene Farben und Formen
- Dunkle, „magische“ Farbwelt, jedes Attribut mit eigener Farbe
- Große, gut lesbare Bedienelemente; Fortschritt immer sichtbar

