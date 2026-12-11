# Tests

## Strategie

Das Verhalten der App ist als lesbare Spezifikation in `tests/features/` beschrieben, auf Deutsch
im Gherkin-Stil. Diese Specs sind gleichzeitig die Tests: Sie bedienen die echte App wie ein Mensch und
prüfen, was sichtbar ist. Interne Funktionen werden nicht einzeln getestet.

- Keine Abhängigkeiten, nur Node und Chrome oder Edge.
- Die Uhr läuft im Test simuliert, Wartezeiten dauern also keine echte Zeit.
- Die Tests greifen über sichtbare Texte, `aria-label` und eigene `data-*`-Haken auf die App zu, nicht über
  CSS-Klassen. Das Design lässt sich ändern, ohne Tests anzupassen.
- In der CI laufen sie vor jedem Deploy und bei Pull Requests. Veröffentlicht wird nur, wenn alle bestehen.

## Aufbau

Die Ordner folgen der App: erst die gemeinsamen Funktionen, dann ein Ordner pro Workout-Typ, dann „Gespeichert“.
In jedem Typ-Ordner stehen die drei Schritte, die man als Mensch durchläuft.

```
tests/features/
├── alle-modi/        # was für jeden Typ gleich ist: Typ wählen, Countdown, Beenden, Ton, Zum Timer / Nochmal
│   ├── 1-einstellen.feature
│   ├── 2-timer.feature
│   └── 3-ergebnis.feature
├── for-time/         # je Typ: 1-einstellen, 2-timer (die laufende Uhr), 3-ergebnis
├── amrap/
├── emom/
├── tabata/
└── gespeichert/      # Überblick, Ergebnisse, Favoriten und Verlauf, Einstellungen
```

Jede Datei beginnt mit dem Szenario **„Auf einen Blick“**. Es zählt alles auf, was man auf diesem Screen
einstellen, sehen oder antippen kann, zum Beispiel:

```gherkin
Szenario: Auf einen Blick
  Wenn ich den Modus "AMRAP" wähle
  Dann gibt es diese Einstellungen:
    | Einstellung       | Wert                                  |
    | Dauer             | 12:00                                 |
    | Schnellwahl Dauer | 5 min, 10 min, 12 min, 15 min, 20 min |
    | Sätze             | 1                                     |
```

Diese Listen sind vollständig gemeint: Kommt in der App eine Einstellung, ein Knopf oder eine Anzeige dazu,
schlägt „Auf einen Blick“ fehl, bis die Spec ergänzt ist. So bleibt die Spec der Ort, an dem jede Funktion steht.

### Eine neue Funktion hinzufügen

1. Den Ordner wählen: betrifft sie einen Typ, dessen Ordner, sonst `alle-modi` oder `gespeichert`.
2. Die Datei nach dem Schritt wählen: Einstellen, laufende Uhr oder Ergebnis.
3. „Auf einen Blick“ ergänzen und ein Szenario schreiben, das zeigt, was die Funktion für den Menschen bewirkt.
4. Fehlt ein Satz im Glue-Code, meldet der Lauf das. Dann eine `step(...)`-Zeile in `tests/steps.js` ergänzen.

Die Specs beschreiben fachliches Verhalten: was man sieht, hört und tippt. Sie nennen keine Funktionen,
Dateien oder CSS-Klassen. Damit lässt sich der Code umbauen, ohne die Specs anzufassen.

Eine Abkürzung gibt es: `Angenommen der Countdown ist aus` spart in vielen Szenarien die 10 Sekunden Countdown.
In der App selbst gibt es nur 3, 5, 10 oder 30 Sekunden.

## Grenzen

Bei Tönen prüfen die Specs, welcher Ton wann ausgelöst wird (`window.__snd`, nur im Test vorhanden), nicht den Klang.
Nicht abgedeckt: der Klang selbst, Vibration, echtes Zeitverhalten im Hintergrund und das iPhone selbst.

## So funktioniert es

`node tests/run.js` startet einen kleinen Webserver und einen unsichtbaren Chrome. Für jedes Szenario wird
die App frisch geladen, jeder Satz wird über `tests/steps.js` (Glue-Code) in Klicks oder Prüfungen übersetzt.
Am Ende stehen ✓ oder ✗ im Terminal.

```
node tests/run.js              # alle Specs
node tests/run.js amrap        # nur Dateien mit „amrap“ im Pfad
node tests/run.js --alle       # jeden Schritt ausgeben
```

## Beispiel

Spec in `tests/features/for-time/2-timer.feature`:

```gherkin
Szenario: Der zweite Tipp löscht, die Runde verschmilzt mit der nächsten
  Wenn ich auf das × von Runde 2 tippe
  Und ich auf das × von Runde 2 tippe
  Dann zeigt der Rundenzähler 2
```

Glue-Code in `tests/steps.js` (vereinfacht):

```js
step('ich auf das × von Runde {int} tippe', (w, n) => w.$(`#rInfo [data-del="${n-1}"]`).click());
step('zeigt der Rundenzähler {int}', (w, n) => eq(w.$('#ledR').getAttribute('aria-label'), String(n), 'Rundenzähler'));
```

Ein neuer Satz in einer Spec braucht eine passende `step(...)`-Zeile. Fehlt sie, meldet der Lauf das.
