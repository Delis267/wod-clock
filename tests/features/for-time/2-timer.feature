# language: de
Funktionalität: For Time – laufende Uhr
  Die Uhr läuft hoch. Ein Tippen auf die Uhr zählt eine Runde, langes Drücken pausiert.
  Unter der Uhr stehen die Runden mit Zwischenzeit, die neueste oben, die schnellste markiert.
  Ein Fehltipp lässt sich mit × löschen, erst nach einem zweiten Tippen. Die gelöschte Runde verschmilzt mit der nächsten.
  „Fertig“ unter der Uhr beendet das Workout, ebenfalls erst nach einem zweiten Tippen.
  Mit Rundenziel endet das Workout nach der letzten Runde, mit Time Cap spätestens am Cap.

  Szenario: Auf einen Blick
    Angenommen der Countdown ist aus
    Und For Time hat 5 Runden als Ziel und 20 Minuten Cap
    Wenn ich "For Time" starte
    Dann zeigt die Uhr:
      | Anzeige | Wert      |
      | Phase   | WORK      |
      | Zeit    | 0:00      |
      | Runden  | 0         |
      | Ziel    | 5         |
      | Unten   | Cap 20:00 |
    Und der Titel lautet "5 RFT"
    Und in der laufenden Uhr gibt es die Knöpfe "Beenden, Ton an oder aus, Fertig"
    Und der Hinweis lautet "Tippen zählt eine Runde, lange halten pausiert"

  Szenario: Ohne Rundenziel und ohne Cap läuft die Uhr einfach hoch
    Angenommen der Countdown ist aus
    Und For Time hat kein Cap und kein Rundenziel
    Wenn ich "For Time" starte
    Und 95 Sekunden vergehen
    Dann zeigt die Uhr:
      | Anzeige | Wert     |
      | Phase   | WORK     |
      | Zeit    | 1:35     |
      | Runden  | 0        |
      | Unten   | ohne Cap |
    Und der Titel lautet "For Time"

  Szenario: Ein Tippen zählt eine Runde
    Angenommen der Countdown ist aus
    Und For Time hat kein Cap und kein Rundenziel
    Wenn ich "For Time" starte
    Und ich tippe Runden bei 1:00 und 2:10
    Dann zeigt die Uhr:
      | Anzeige | Wert                |
      | Phase   | WORK                |
      | Zeit    | 2:10                |
      | Runden  | 2                   |
      | Unten   | Letzte Runde 1:10   |
    Und die Uhr läuft
    Und die Rundenliste lautet:
      | Runde | Zeit | Gesamt |
      | 2     | 1:10 | 2:10   |
      | 1     | 1:00 | 1:00   |

  Szenario: Die schnellste Runde ist markiert
    Angenommen der Countdown ist aus
    Und For Time hat kein Cap und kein Rundenziel
    Wenn ich "For Time" starte
    Und ich tippe Runden bei 1:00, 1:40 und 3:00
    Dann ist in der Rundenliste Runde 2 als schnellste markiert

  Szenario: Langes Drücken pausiert, ein Tippen zählt dann keine Runde
    Angenommen der Countdown ist aus
    Und For Time hat kein Cap und kein Rundenziel
    Wenn ich "For Time" starte
    Und 30 Sekunden vergehen
    Und ich die Uhr lange drücke
    Dann ist die Uhr pausiert
    Und der Hinweis lautet "Lange halten setzt fort"
    Wenn 60 Sekunden vergehen
    Und ich auf die Uhr tippe
    Dann ist die Uhr pausiert
    Und der Rundenzähler zeigt 0
    Und die Uhr zeigt die Zeit 0:30
    Wenn ich die Uhr lange drücke
    Dann läuft die Uhr

  Szenario: Der erste Tipp aufs × markiert die Runde nur
    Angenommen der Countdown ist aus
    Und For Time hat kein Cap und kein Rundenziel
    Wenn ich "For Time" starte
    Und ich tippe Runden bei 2:00, 2:05 und 4:10
    Und ich auf das × von Runde 2 tippe
    Dann ist Runde 2 zum Löschen markiert
    Und der Rundenzähler zeigt 3

  Szenario: Der zweite Tipp löscht, die Runde verschmilzt mit der nächsten
    Angenommen der Countdown ist aus
    Und For Time hat kein Cap und kein Rundenziel
    Wenn ich "For Time" starte
    Und ich tippe Runden bei 2:00, 2:05 und 4:10
    Und ich auf das × von Runde 2 tippe
    Und ich auf das × von Runde 2 tippe
    Dann zeigt der Rundenzähler 2
    Und die Rundenliste lautet:
      | Runde | Zeit | Gesamt |
      | 2     | 2:10 | 4:10   |
      | 1     | 2:00 | 2:00   |

  Szenario: Ohne zweiten Tipp verfällt die Markierung nach 2,5 Sekunden
    Angenommen der Countdown ist aus
    Und For Time hat kein Cap und kein Rundenziel
    Wenn ich "For Time" starte
    Und ich tippe Runden bei 2:00, 2:05 und 4:10
    Und ich auf das × von Runde 2 tippe
    Und 3 Sekunden vergehen
    Dann ist keine Runde zum Löschen markiert
    Und der Rundenzähler zeigt 3

  Szenario: Auch in der Pause lässt sich eine Runde löschen
    Angenommen der Countdown ist aus
    Und For Time hat kein Cap und kein Rundenziel
    Wenn ich "For Time" starte
    Und ich tippe Runden bei 2:00, 2:05 und 4:10
    Und ich die Uhr lange drücke
    Und ich auf das × von Runde 1 tippe
    Und ich auf das × von Runde 1 tippe
    Dann ist die Uhr pausiert
    Und die Rundenliste lautet:
      | Runde | Zeit | Gesamt |
      | 2     | 2:05 | 4:10   |
      | 1     | 2:05 | 2:05   |

  Szenario: Im Countdown gibt es noch kein „Fertig“
    Angenommen der Countdown ist 5 Sekunden
    Und For Time hat kein Cap und kein Rundenziel
    Wenn ich "For Time" starte
    Dann gibt es in der laufenden Uhr die Knöpfe "Beenden, Ton an oder aus"
    Wenn 5 Sekunden vergehen
    Dann gibt es in der laufenden Uhr die Knöpfe "Beenden, Ton an oder aus, Fertig"

  Szenario: „Fertig“ braucht ein zweites Tippen
    Angenommen der Countdown ist aus
    Und For Time hat kein Cap und kein Rundenziel
    Wenn ich "For Time" starte
    Und 90 Sekunden vergehen
    Und ich auf "Fertig" tippe
    Dann steht auf dem Knopf "Sicher? Nochmal tippen"
    Und es ist kein Ergebnis zu sehen
    Wenn ich auf "Sicher? Nochmal tippen" tippe
    Dann erscheint das Ergebnis "Time!" für "For Time"

  Szenario: Ohne zweites Tippen springt „Fertig“ zurück
    Angenommen der Countdown ist aus
    Und For Time hat kein Cap und kein Rundenziel
    Wenn ich "For Time" starte
    Und ich auf "Fertig" tippe
    Und 3 Sekunden vergehen
    Dann steht auf dem Knopf "Fertig"
    Und es ist kein Ergebnis zu sehen

  Szenario: Mit Rundenziel endet das Workout nach der letzten Runde
    Angenommen der Countdown ist aus
    Und For Time hat 3 Runden als Ziel und kein Cap
    Wenn ich "For Time" starte
    Und ich tippe Runden bei 1:00 und 2:10
    Dann zeigt der Rundenzähler 2
    Und es ist kein Ergebnis zu sehen
    Wenn ich tippe Runden bei 3:30
    Dann erscheint das Ergebnis "Time!" für "3 RFT"

  Szenario: Mit Time Cap endet das Workout spätestens am Cap
    Angenommen der Countdown ist aus
    Und For Time hat kein Rundenziel und 1 Minute Cap
    Wenn ich "For Time" starte
    Und 59 Sekunden vergehen
    Dann ist kein Ergebnis zu sehen
    Wenn 1 Sekunde vergeht
    Dann erscheint das Ergebnis "Time Cap" für "For Time"

  Szenario: Töne: Start, jede Runde und das Ende
    Angenommen der Countdown ist aus
    Und die Töne sind an
    Und For Time hat 2 Runden als Ziel und kein Cap
    Wenn ich "For Time" starte
    Und ich tippe Runden bei 0:30 und 1:00
    Dann waren diese Töne zu hören: "Work, Runde, Runde, Ende"

  Szenario: Ablauf-Leiste mit Time Cap und Rundenziel: der Cap verteilt sich auf die Runden
    Angenommen der Countdown ist aus
    Und For Time hat 5 Runden als Ziel und 20 Minuten Cap
    Wenn ich "For Time" starte
    Dann zeigt die Ablauf-Leiste die Abschnitte "Work 4:00, Work 4:00, Work 4:00, Work 4:00, Work 4:00"
    Wenn ich tippe Runden bei 4:30 und 7:50
    Und 70 Sekunden vergehen
    Dann steht die Ablauf-Leiste bei 9:00 von 20:00
    Und die Ablauf-Leiste zeigt Rundenstriche bei 4:30 und 7:50

  Szenario: Ablauf-Leiste nur mit Time Cap: ein Balken bis zum Cap
    Angenommen der Countdown ist aus
    Und For Time hat kein Rundenziel und 10 Minuten Cap
    Wenn ich "For Time" starte
    Und ich tippe Runden bei 2:00
    Dann zeigt die Ablauf-Leiste die Abschnitte "Work 10:00"
    Und die Ablauf-Leiste zeigt Rundenstriche bei 2:00

  Szenario: Ablauf-Leiste nur mit Rundenziel: erledigte Runden, ohne Zeit
    Angenommen der Countdown ist aus
    Und For Time hat 5 Runden als Ziel und kein Cap
    Wenn ich "For Time" starte
    Und ich tippe Runden bei 2:00 und 4:10
    Dann hat die Ablauf-Leiste 5 Abschnitte
    Und in der Ablauf-Leiste sind 2 Runden erledigt

  Szenario: Ohne Cap und ohne Rundenziel gibt es keine Ablauf-Leiste
    Angenommen der Countdown ist aus
    Und For Time hat kein Cap und kein Rundenziel
    Wenn ich "For Time" starte
    Dann gibt es keine Ablauf-Leiste
