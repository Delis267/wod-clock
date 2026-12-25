# Technik

## Überblick

- Vanilla JavaScript als ES-Module, kein Framework, kein Build-Schritt
- Töne werden live mit der Web Audio API erzeugt, keine Sounddateien
- Speicherung in `localStorage`, kein Server, kein Tracking
- Offline-fähig über einen Service Worker (`sw.js`), installierbar als Web-App (`manifest.webmanifest`)
- Schriften: Archivo und Barlow Condensed über Google Fonts (SIL Open Font License)

## Lokal starten

Die App über einen Webserver öffnen, z. B. `npx serve`. Über `file://` laden die Module nicht.

Tests: `node tests/run.js`, siehe [tests.md](tests.md).

## Projektstruktur

```
wod-clock/
├── .github/workflows/
│   └── pages.yml          # Specs, Build und Deploy auf GitHub Pages
├── index.html             # HTML-Gerüst aller Screens
├── css/app.css            # Styles
├── js/
│   ├── main.js            # Einstieg: lädt die Screens, Theme, Service Worker
│   ├── util.js            # Helfer: DOM, Zeitformat, localStorage
│   ├── led.js             # 7-Segment-Anzeige
│   ├── state.js           # Einstellungen, Ergebnisse, Favoriten, Verlauf, Zähler
│   ├── workout.js         # Fachlogik ohne DOM: Modi, Bezeichnungen, Ablauf
│   ├── sound.js           # Töne, Vibration, Bildschirm wach halten
│   ├── wheel.js           # Scrollrad-Dialog
│   ├── setup.js           # Screen „Timer einstellen“
│   ├── splits.js          # Rundenzeiten und Kurzfassung eines Ergebnisses
│   ├── progress.js        # Ablauf-Leiste in der laufenden Uhr
│   ├── saved.js           # Screen „Gespeichert“
│   └── run.js             # laufender Timer und Ergebnis-Screen
├── docs/
│   ├── technik.md         # diese Datei
│   └── tests.md           # Teststrategie und Beispiel
├── tests/
│   ├── features/          # Specs: alle-modi, ein Ordner pro Typ, gespeichert
│   ├── steps.js           # Glue-Code: verbindet jeden Satz mit der App
│   ├── run.js             # startet Test-Server und Chrome, gibt das Ergebnis aus
│   ├── screenshots.js     # erzeugt die Bilder in screenshots/ neu
│   └── lib/               # Mini-Gherkin-Parser, simulierte Uhr, Runner-Seite, Screenshot-Szenen
├── sw.js                  # Service Worker für Offline-Nutzung
├── manifest.webmanifest   # Name, Icons, Vollbild für den Home-Bildschirm
├── .nojekyll              # nur nötig, falls ohne Actions direkt aus dem Branch veröffentlicht wird
├── icons/                 # App-Icons und Favicon
├── screenshots/           # Bilder für die README (erzeugt, nicht von Hand bearbeiten)
├── VERSION                # Major.Minor, von Hand; Patch zählt das Deploy
├── README.md
└── LICENSE
```

## Auf GitHub Pages veröffentlichen

Der Workflow `.github/workflows/pages.yml` („Specs und Deploy“) führt bei jedem Push auf `main` zuerst die
Specs aus und veröffentlicht die Seite nur, wenn alle bestehen. Bei Pull Requests laufen nur die Specs.

Einmalig einrichten:

1. Öffentliches Repository anlegen und alle Dateien hochladen, inklusive `.github/`
2. **Settings → Pages → Build and deployment → Source: GitHub Actions**
3. Unter **Actions** läuft „Specs und Deploy“, nach ca. 1 Minute ist der Timer erreichbar unter
   `https://delis267.github.io/wod-clock/`

### Updates und Cache

Datei ändern, committen, pushen. Der Workflow setzt bei jedem Deploy automatisch eine neue Cache-Version
in `sw.js` (Commit-Hash). So kommt das Update auf dem Handy an:

- Beim Öffnen und beim Zurückholen der App fragt `js/main.js` nach einer neuen Version (iOS lädt eine
  Home-Bildschirm-App beim Zurückholen sonst nicht neu).
- Der neue Service Worker lädt alle Dateien am Browser-Cache vorbei in einen eigenen Cache und übernimmt.
- Die App lädt sich danach einmal neu, aber nie während eines Workouts oder auf dem Ergebnis-Screen.
- Ausgeliefert wird nur aus dem Cache der aktiven Version, alte und neue Dateien mischen sich nicht.

Welche Version läuft, steht unter „Gespeichert“ unter den Einstellungen, z. B. „Version 1.4.2“.

### Versionsnummer

Die Version hat die Form Major.Minor.Patch:

- **Major.Minor** steht in der Datei `VERSION` (z. B. `1.4`) und wird von Hand geändert, gern im Pull Request
  zu einer größeren Änderung.
- **Patch** zählt das Deploy selbst: die Änderungen auf `main` seit der letzten Änderung an `VERSION`.
  Nach dem Merge, der `VERSION` auf `1.5` setzt, läuft also `1.5.0`, danach `1.5.1`, `1.5.2` und so weiter.

Die Nummer ist zugleich der Name des Offline-Caches in `sw.js`, gesetzt vom Workflow `pages.yml`.

**Neue Datei angelegt?** Dann an zwei Stellen eintragen, sonst fehlt sie online bzw. offline:
in `sw.js` unter `ASSETS` und, falls sie in einem neuen Ordner liegt, im `cp`-Befehl von `pages.yml`.

<details>
<summary>Alternative ohne Actions</summary>

Settings → Pages → Source: **Deploy from a branch**, Branch `main`, Ordner `/ (root)`.
Dann bei jedem Update in `sw.js` die Versionsnummer von Hand erhöhen, z. B. `wod-clock-v3`.
Die Specs laufen in diesem Fall nicht automatisch.
</details>

## Screenshots

Die Bilder in `screenshots/` werden aus der echten App erzeugt, nicht von Hand gemacht:

```
node tests/screenshots.js             # alle Bilder
node tests/screenshots.js ergebnis    # nur Bilder mit „ergebnis“ im Namen
```

Jedes Bild ist eine Szene in `tests/lib/scenes.js`: Einstellungen setzen, die App mit der simulierten Uhr bedienen,
fotografieren (iPhone-Größe, Dunkelmodus). Datum und Uhrzeit sind fest, deshalb bleiben die Bilder gleich, solange
sich die Oberfläche nicht ändert.

Chrome rendert die Leuchteffekte der LED-Ziffern nicht immer pixelgleich. Damit dieses Rauschen keine neuen Bilder
erzeugt, ersetzt ein neues Bild das vorhandene nur, wenn es sich sichtbar unterscheidet: `tests/lib/png.js` vergleicht
beide in 4×4-Blöcken, Rauschen bleibt darunter, ein geänderter Text oder eine andere Ziffer nicht. Ein neues Bild braucht eine Szene in `scenes.js` und einen Eintrag in `SHOTS` in
`tests/screenshots.js`.

In jedem Pull Request erzeugt der Job `test` in `.github/workflows/pages.yml` die Bilder direkt nach den Specs neu,
im selben Durchlauf. Specs und Bilder nutzen denselben Stand: den Merge aus Branch und aktuellem `main`, also das, was
nach dem Merge auf `main` liegt. Geänderte Bilder landen als „Screenshots aktualisieren“ auf dem PR-Branch. So sieht
man sie im Diff und prüft sie mit, und auf `main` entstehen keine Bot-Commits. Lokal muss man sie nicht selbst
aktualisieren.

- Bilder entstehen nur bei grünen Specs. Scheitert nur ihr Push (etwa weil parallel gepusht wurde), bleibt `test`
  grün mit einer Warnung, der nächste Lauf holt es nach.

- Vor dem nächsten eigenen Push nach so einem Commit erst `git pull`.
- Der Bot-Commit startet keine Workflows (Regel von GitHub für den `GITHUB_TOKEN`) und hat daher keinen eigenen
  Haken der Specs. Er ändert nur Bilder.
- Bei Pull Requests aus Forks läuft der Schritt nicht, dort darf die Action nicht pushen.
- Von Hand für jeden Branch: Actions → Screenshots → Run workflow (`.github/workflows/screenshots.yml`).
