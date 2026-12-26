# MyGrimoire

Eine iOS-App für ein Self-Assessment im Stil der Grimoire-Zeremonie aus dem Anime „Black Clover“.
Nutzer:innen beantworten Fragen zu ihrer Persönlichkeit und erhalten am Ende ihr eigenes Grimoire
mit dem passenden Magie-Attribut.

Entwickelt im Rahmen des Kurses DLAMSD02 – Apple Mobile Solution Development II (IU Internationale Hochschule).

## Funktionen
- Einleitung mit Zielsetzung und Namenseingabe für ein persönliches Grimoire
- 12 Fragen mit zwei Fragetypen: Einfachauswahl und Schieberegler (5 Stufen)
- Zurückgehen, Antworten ändern, Fortschrittsanzeige, Abbrechen mit Sicherheitsabfrage
- Auswertung nach sechs Magie-Attributen mit Haupt- und Nebenattribut
- Seltene vier- und fünfblättrige Grimoires bei besonders ausgeglichenem oder einseitigem Profil
- Ergebnis als gezeichnetes Grimoire mit Balkendiagramm (Swift Charts) und Teilen-Funktion
- Barrierefreiheit: VoiceOver-Beschriftungen, Dynamic Type, „Bewegung reduzieren“
- 18 automatische Tests (XCTest)

## Screenshots
<p>
  <img src="docs/screenshots/v1.0/01_intro.png" width="200">
  <img src="docs/screenshots/v1.0/03_auswahl.png" width="200">
  <img src="docs/screenshots/v1.0/05_ergebnis.png" width="200">
  <img src="docs/screenshots/v1.0/06_diagramm.png" width="200">
</p>

## Entwicklungsstände
| Tag  | Stand |
|------|-------|
| v0.1 | Erster Prototyp: Ablauf von der Einleitung bis zum Ergebnis |
| v0.2 | Gestaltetes Ergebnis mit Grimoire, Diagramm und Teilen |
| v1.0 | Feinschliff: Farbwelt, App-Icon, Barrierefreiheit, Abschlusstest |

Die Regeln der Auswertung stehen in [docs/KONZEPT.md](docs/KONZEPT.md),
die Testergebnisse in [docs/TESTPROTOKOLL.md](docs/TESTPROTOKOLL.md).

## Voraussetzungen
- Xcode 14.2 oder neuer
- iOS 16.0 oder neuer

## Starten
Projekt `MyGrimoire.xcodeproj` in Xcode öffnen, einen iPhone-Simulator wählen und mit ⌘R starten.

## Hinweis
Fanprojekt ohne kommerzielle Absicht. Nicht offiziell mit „Black Clover“ oder den Rechteinhabern verbunden.
Die App verwendet keine Bilder aus dem Anime.
