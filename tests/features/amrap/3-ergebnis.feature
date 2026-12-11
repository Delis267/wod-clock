# language: de
Funktionalität: AMRAP – Ergebnis
  Das Ergebnis zeigt, wie viele Runden in der Zeit geschafft wurden, und alle Rundenzeiten, Runde 1 oben.
  Bei mehreren Sätzen stehen die Runden je Satz und gesamt da, die Rundenzeiten zählen ab Beginn des Satzes.

  Szenario: Runden und Rundenzeiten
    Angenommen der Countdown ist aus
    Und AMRAP dauert 5 Minuten
    Wenn ich "AMRAP" starte
    Und ich tippe Runden bei 1:00, 2:10 und 3:30
    Und 90 Sekunden vergehen
    Dann erscheint das Ergebnis "Time!" für "AMRAP 5"
    Und das Ergebnis zeigt:
      | Zeile          | Wert |
      | Runden in 5:00 | 3    |
    Und die Rundenliste im Ergebnis lautet:
      | Runde | Zeit | Gesamt |
      | 1     | 1:00 | 1:00   |
      | 2     | 1:10 | 2:10   |
      | 3     | 1:20 | 3:30   |
    Und im Ergebnis gibt es die Knöpfe "Zum Timer, Nochmal"

  Szenario: Mehrere Sätze: Runden je Satz und gesamt
    Angenommen der Countdown ist aus
    Und AMRAP dauert 2 Minuten
    Und AMRAP hat 2 Sätze mit 60 Sekunden Rest dazwischen
    Wenn ich "AMRAP" starte
    Und ich tippe Runden bei 0:50, 1:40, 3:45 und 4:30
    Und 30 Sekunden vergehen
    Dann erscheint das Ergebnis "Time!" für "2 × AMRAP 2"
    Und das Ergebnis zeigt:
      | Zeile  | Wert     |
      | Satz 1 | 2 Runden |
      | Satz 2 | 2 Runden |
      | Gesamt | 4 Runden |
    Und die Rundenliste im Ergebnis lautet:
      | Satz | Runde | Zeit | Gesamt |
      | 1    | 1     | 0:50 | 0:50   |
      | 1    | 2     | 0:50 | 1:40   |
      | 2    | 1     | 0:45 | 0:45   |
      | 2    | 2     | 0:45 | 1:30   |

  Szenario: Eine einzelne Runde heißt „1 Runde“
    Angenommen der Countdown ist aus
    Und AMRAP dauert 2 Minuten
    Und AMRAP hat 2 Sätze mit 60 Sekunden Rest dazwischen
    Wenn ich "AMRAP" starte
    Und ich tippe Runden bei 1:00
    Und 240 Sekunden vergehen
    Dann erscheint das Ergebnis "Time!" für "2 × AMRAP 2"
    Und das Ergebnis zeigt:
      | Zeile  | Wert     |
      | Satz 1 | 1 Runde  |
      | Satz 2 | 0 Runden |
      | Gesamt | 1 Runde  |

  Szenario: Ohne getippte Runde gibt es keine Rundenliste
    Angenommen der Countdown ist aus
    Und AMRAP dauert 1 Minute
    Wenn ich "AMRAP" starte
    Und 60 Sekunden vergehen
    Dann erscheint das Ergebnis "Time!" für "AMRAP 1"
    Und das Ergebnis zeigt:
      | Zeile          | Wert |
      | Runden in 1:00 | 0    |
    Und im Ergebnis gibt es keine Rundenliste

  Szenario: Auch ein AMRAP über 10 Sekunden hat ein Ergebnis
    Angenommen der Countdown ist aus
    Wenn ich den Modus "AMRAP" wähle
    Und ich "Dauer" im Scrollrad auf 0:10 stelle
    Und ich auf "Start" tippe
    Und 10 Sekunden vergehen
    Dann erscheint das Ergebnis "Time!" für "AMRAP 0:10"
    Und das Ergebnis zeigt:
      | Zeile          | Wert |
      | Runden in 0:10 | 0    |
