# language: de
Funktionalität: For Time – Ergebnis
  Das Ergebnis zeigt die eigene Zeit, bei getippten Runden auch deren Anzahl und alle Rundenzeiten.
  Wird der Time Cap erreicht, zeigt es „Time Cap“ und die geschafften Runden.
  Hat die letzte Runde des Rundenziels das Workout beendet, lässt sie sich zurücknehmen, falls sie ein Fehltipp war.
  Die Uhr läuft danach einfach weiter.

  Szenario: Mit Rundenziel: Zeit, Runden und Rundenzeiten
    Angenommen der Countdown ist aus
    Und For Time hat 3 Runden als Ziel und kein Cap
    Wenn ich "For Time" starte
    Und ich tippe Runden bei 1:00, 2:10 und 3:30
    Dann erscheint das Ergebnis "Time!" für "3 RFT"
    Und das Ergebnis zeigt:
      | Zeile      | Wert |
      | Deine Zeit | 3:30 |
      | Runden     | 3    |
    Und die Rundenliste im Ergebnis lautet:
      | Runde | Zeit | Gesamt |
      | 1     | 1:00 | 1:00   |
      | 2     | 1:10 | 2:10   |
      | 3     | 1:20 | 3:30   |
    Und im Ergebnis ist Runde 1 als schnellste markiert
    Und im Ergebnis gibt es die Knöpfe "Versehentlich? Letzte Runde zurück, Zum Timer, Nochmal"

  Szenario: Nach „Fertig“: Zeit und getippte Runden
    Angenommen der Countdown ist aus
    Und For Time hat kein Cap und kein Rundenziel
    Wenn ich "For Time" starte
    Und ich tippe Runden bei 0:40 und 1:30
    Und 30 Sekunden vergehen
    Und ich auf "Fertig" tippe
    Und ich auf "Sicher? Nochmal tippen" tippe
    Dann erscheint das Ergebnis "Time!" für "For Time"
    Und das Ergebnis zeigt:
      | Zeile      | Wert |
      | Deine Zeit | 2:00 |
      | Runden     | 2    |
    Und die Rundenliste im Ergebnis lautet:
      | Runde | Zeit | Gesamt |
      | 1     | 0:40 | 0:40   |
      | 2     | 0:50 | 1:30   |
    Und im Ergebnis gibt es die Knöpfe "Zum Timer, Nochmal"

  Szenario: Ohne getippte Runde gibt es nur die Zeit
    Angenommen der Countdown ist aus
    Und For Time hat kein Cap und kein Rundenziel
    Wenn ich "For Time" starte
    Und 60 Sekunden vergehen
    Und ich auf "Fertig" tippe
    Und ich auf "Sicher? Nochmal tippen" tippe
    Dann erscheint das Ergebnis "Time!" für "For Time"
    Und das Ergebnis zeigt:
      | Zeile      | Wert |
      | Deine Zeit | 1:00 |
    Und im Ergebnis gibt es keine Rundenliste

  Szenario: Am Time Cap: geschaffte Runden
    Angenommen der Countdown ist aus
    Und For Time hat kein Rundenziel und 1 Minute Cap
    Wenn ich "For Time" starte
    Und ich tippe Runden bei 0:20 und 0:45
    Und 15 Sekunden vergehen
    Dann erscheint das Ergebnis "Time Cap" für "For Time"
    Und das Ergebnis zeigt:
      | Zeile            | Wert |
      | Runden geschafft | 2    |
    Und die Rundenliste im Ergebnis lautet:
      | Runde | Zeit | Gesamt |
      | 1     | 0:20 | 0:20   |
      | 2     | 0:25 | 0:45   |

  Szenario: Die letzte Runde lässt sich zurücknehmen, die Uhr läuft weiter
    Angenommen der Countdown ist aus
    Und For Time hat 2 Runden als Ziel und kein Cap
    Wenn ich "For Time" starte
    Und ich tippe Runden bei 0:30 und 1:00
    Und ich auf "Versehentlich? Letzte Runde zurück" tippe
    Dann sehe ich den Screen "Laufende Uhr"
    Und die Uhr läuft
    Und der Rundenzähler zeigt 1
    Wenn ich tippe Runden bei 1:30
    Dann erscheint das Ergebnis "Time!" für "2 RFT"
    Und das Ergebnis zeigt:
      | Zeile      | Wert |
      | Deine Zeit | 1:30 |
      | Runden     | 2    |
