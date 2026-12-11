# language: de
Funktionalität: Gespeichert – Ergebnisse
  Unter „Ergebnisse“ stehen die letzten 10 geschafften Workouts, das neueste oben, mit Name und Ergebnis.
  Abgebrochene Workouts landen nicht in der Liste. Bei AMRAP und For Time lässt sich ein Eintrag aufklappen
  und zeigt die Rundenzeiten. „Leeren“ löscht die Liste, erst nach einem zweiten Tippen.

  Szenario: Ein geschafftes Workout steht oben in den Ergebnissen
    Angenommen der Countdown ist aus
    Und For Time hat 3 Runden als Ziel und kein Cap
    Wenn ich "For Time" starte
    Und ich tippe Runden bei 1:00, 2:10 und 3:30
    Und ich auf "Zum Timer" tippe
    Und ich auf "Favoriten und Verlauf" tippe
    Dann hat die Ergebnisliste 1 Eintrag
    Und das oberste Ergebnis ist "3 RFT" mit "3:30 · 3 Runden"

  Szenariogrundriss: So steht ein <Modus> in den Ergebnissen
    Angenommen der Countdown ist aus
    Und <Einstellung>
    Wenn ich "<Modus>" starte
    Und <Sekunden> Sekunden vergehen
    Und ich auf "Zum Timer" tippe
    Und ich auf "Favoriten und Verlauf" tippe
    Dann ist das oberste Ergebnis "<Name>" mit "<Ergebnis>"

    Beispiele:
      | Modus    | Einstellung                                                                | Sekunden | Name      | Ergebnis              |
      | For Time | For Time hat kein Rundenziel und 1 Minute Cap                              | 60       | For Time  | Time Cap · 0 Runden   |
      | AMRAP    | AMRAP dauert 1 Minute                                                      | 60       | AMRAP 1   | 0 Runden              |
      | EMOM     | EMOM hat 3 Runden zu je 60 Sekunden                                        | 180      | EMOM 3    | Work 3:00             |
      | Tabata   | Tabata ist eingestellt auf 20 Sekunden Work, 10 Sekunden Rest und 2 Runden | 50       | 20/10 × 2 | Work 0:40             |

  Szenario: Eine einzelne Runde heißt „1 Runde“
    Angenommen der Countdown ist aus
    Und For Time hat 1 Runden als Ziel und kein Cap
    Wenn ich "For Time" starte
    Und ich tippe Runden bei 1:30
    Und ich auf "Zum Timer" tippe
    Und ich auf "Favoriten und Verlauf" tippe
    Dann ist das oberste Ergebnis "1 RFT" mit "1:30 · 1 Runde"

  Szenario: Ein abgebrochenes Workout landet nicht in den Ergebnissen
    Angenommen der Countdown ist aus
    Wenn ich "AMRAP" starte
    Und ich tippe Runden bei 2:00
    Und ich auf "Beenden" tippe
    Und ich auf "Beenden" tippe
    Und ich auf "Favoriten und Verlauf" tippe
    Dann hat die Ergebnisliste 0 Einträge
    Und ich sehe "Noch keine Ergebnisse"

  Szenario: „Letzte Runde zurück“ nimmt das Ergebnis wieder heraus
    Angenommen der Countdown ist aus
    Und For Time hat 2 Runden als Ziel und kein Cap
    Wenn ich "For Time" starte
    Und ich tippe Runden bei 0:30 und 1:00
    Und ich auf "Versehentlich? Letzte Runde zurück" tippe
    Und ich auf "Beenden" tippe
    Und ich auf "Beenden" tippe
    Und ich auf "Favoriten und Verlauf" tippe
    Dann hat die Ergebnisliste 0 Einträge

  Szenario: Die Liste behält nur die letzten 10 Workouts
    Angenommen der Countdown ist aus
    Und die Ergebnisliste enthält 10 Workouts
    Und AMRAP dauert 1 Minute
    Wenn ich "AMRAP" starte
    Und ich tippe Runden bei 0:20 und 0:45
    Und 15 Sekunden vergehen
    Und ich auf "Zum Timer" tippe
    Und ich auf "Favoriten und Verlauf" tippe
    Dann hat die Ergebnisliste 10 Einträge
    Und das oberste Ergebnis ist "AMRAP 1" mit "2 Runden"

  Szenario: Aufklappen zeigt die Rundenzeiten
    Angenommen der Countdown ist aus
    Und AMRAP dauert 2 Minuten
    Und AMRAP hat 2 Sätze mit 60 Sekunden Rest dazwischen
    Wenn ich "AMRAP" starte
    Und ich tippe Runden bei 0:50, 1:40, 3:45 und 4:30
    Und 30 Sekunden vergehen
    Und ich auf "Zum Timer" tippe
    Und ich auf "Favoriten und Verlauf" tippe
    Dann ist das oberste Ergebnis "2 × AMRAP 2" mit "4 Runden"
    Und es sind keine Rundenzeiten aufgeklappt
    Wenn ich das oberste Ergebnis aufklappe
    Dann lauten die Rundenzeiten des obersten Ergebnisses:
      | Satz | Runde | Zeit | Gesamt |
      | 1    | 1     | 0:50 | 0:50   |
      | 1    | 2     | 0:50 | 1:40   |
      | 2    | 1     | 0:45 | 0:45   |
      | 2    | 2     | 0:45 | 1:30   |
    Wenn ich das oberste Ergebnis aufklappe
    Dann sind keine Rundenzeiten aufgeklappt

  Szenario: „Leeren“ löscht die Ergebnisse nach einem zweiten Tippen
    Angenommen die Ergebnisliste enthält 3 Workouts
    Wenn ich auf "Favoriten und Verlauf" tippe
    Und ich bei "Ergebnisse" auf "Leeren" tippe
    Dann steht bei "Ergebnisse" der Knopf "Wirklich?"
    Und die Ergebnisliste hat 3 Einträge
    Wenn ich bei "Ergebnisse" auf "Wirklich?" tippe
    Dann hat die Ergebnisliste 0 Einträge
    Und ich sehe "Noch keine Ergebnisse"

  Szenario: Ohne zweites Tippen bleiben die Ergebnisse
    Angenommen die Ergebnisliste enthält 3 Workouts
    Wenn ich auf "Favoriten und Verlauf" tippe
    Und ich bei "Ergebnisse" auf "Leeren" tippe
    Und 3 Sekunden vergehen
    Dann steht bei "Ergebnisse" der Knopf "Leeren"
    Und die Ergebnisliste hat 3 Einträge
