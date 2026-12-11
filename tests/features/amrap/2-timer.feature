# language: de
Funktionalität: AMRAP – laufende Uhr
  Die Uhr läuft von der eingestellten Dauer herunter. Ein Tippen auf die Uhr zählt eine Runde, langes Drücken pausiert.
  Unter der Uhr stehen die Runden mit Zwischenzeit. Ein Fehltipp lässt sich mit × löschen, wie bei For Time.
  Bei mehreren Sätzen folgt nach jedem Satz der Rest, danach zählen die Runden neu.

  Szenario: Auf einen Blick
    Angenommen der Countdown ist aus
    Wenn ich "AMRAP" starte
    Dann zeigt die Uhr:
      | Anzeige | Wert  |
      | Phase   | WORK  |
      | Zeit    | 12:00 |
      | Runden  | 0     |
      | Unten   | –     |
    Und der Titel lautet "AMRAP 12"
    Und in der laufenden Uhr gibt es die Knöpfe "Beenden, Ton an oder aus"
    Und der Hinweis lautet "Tippen zählt eine Runde, lange halten pausiert"

  Szenario: Die Uhr läuft herunter, ein Tippen zählt eine Runde
    Angenommen der Countdown ist aus
    Und AMRAP dauert 5 Minuten
    Wenn ich "AMRAP" starte
    Und ich tippe Runden bei 1:00 und 2:10
    Dann zeigt die Uhr:
      | Anzeige | Wert              |
      | Phase   | WORK              |
      | Zeit    | 2:50              |
      | Runden  | 2                 |
      | Unten   | Letzte Runde 1:10 |
    Und die Rundenliste lautet:
      | Runde | Zeit | Gesamt |
      | 2     | 1:10 | 2:10   |
      | 1     | 1:00 | 1:00   |

  Szenario: Ein Fehltipp lässt sich löschen
    Angenommen der Countdown ist aus
    Wenn ich "AMRAP" starte
    Und ich tippe Runden bei 2:00, 2:05 und 4:10
    Und ich auf das × von Runde 2 tippe
    Dann ist Runde 2 zum Löschen markiert
    Wenn ich auf das × von Runde 2 tippe
    Dann zeigt der Rundenzähler 2
    Und die Rundenliste lautet:
      | Runde | Zeit | Gesamt |
      | 2     | 2:10 | 4:10   |
      | 1     | 2:00 | 2:00   |

  Szenario: Langes Drücken pausiert, ein Tippen zählt dann keine Runde
    Angenommen der Countdown ist aus
    Wenn ich "AMRAP" starte
    Und ich die Uhr lange drücke
    Dann ist die Uhr pausiert
    Und der Hinweis lautet "Lange halten setzt fort"
    Wenn ich auf die Uhr tippe
    Dann ist die Uhr pausiert
    Und der Rundenzähler zeigt 0
    Wenn ich die Uhr lange drücke
    Dann läuft die Uhr

  Szenario: Mehrere Sätze: Rest dazwischen, danach zählen die Runden neu
    Angenommen der Countdown ist aus
    Und AMRAP dauert 2 Minuten
    Und AMRAP hat 2 Sätze mit 60 Sekunden Rest dazwischen
    Wenn ich "AMRAP" starte
    Dann lautet der Titel "2 × AMRAP 2"
    Und die Uhr zeigt:
      | Anzeige | Wert           |
      | Phase   | WORK           |
      | Zeit    | 2:00           |
      | Runden  | 0              |
      | Unten   | Satz 1 von 2   |
    Wenn ich tippe Runden bei 0:50
    Und 70 Sekunden vergehen
    Dann zeigt die Uhr:
      | Anzeige | Wert                |
      | Phase   | REST                |
      | Zeit    | 1:00                |
      | Runden  | 1                   |
      | Unten   | Rest, gleich Satz 2 |
    Wenn 60 Sekunden vergehen
    Dann zeigt die Uhr:
      | Anzeige | Wert         |
      | Phase   | WORK         |
      | Zeit    | 2:00         |
      | Runden  | 0            |
      | Unten   | Satz 2 von 2 |

  Szenario: Ablauf-Leiste: Sätze mit Rest, getippte Runden als Striche
    Angenommen der Countdown ist aus
    Und AMRAP dauert 2 Minuten
    Und AMRAP hat 2 Sätze mit 60 Sekunden Rest dazwischen
    Wenn ich "AMRAP" starte
    Dann zeigt die Ablauf-Leiste die Abschnitte "Work 2:00, Rest 1:00, Work 2:00"
    Wenn ich tippe Runden bei 0:50, 1:40 und 3:45
    Dann zeigt die Ablauf-Leiste Rundenstriche bei 0:50, 1:40 und 3:45

  Szenario: Ablauf-Leiste: ein gelöschter Fehltipp verschwindet auch dort
    Angenommen der Countdown ist aus
    Wenn ich "AMRAP" starte
    Und ich tippe Runden bei 2:00, 2:05 und 4:10
    Und ich auf das × von Runde 2 tippe
    Und ich auf das × von Runde 2 tippe
    Dann zeigt die Ablauf-Leiste Rundenstriche bei 2:00 und 4:10

  Szenario: Töne: Start, jede Runde und das Ende
    Angenommen der Countdown ist aus
    Und die Töne sind an
    Und AMRAP dauert 5 Minuten
    Wenn ich "AMRAP" starte
    Und ich tippe Runden bei 2:00 und 4:00
    Und 60 Sekunden vergehen
    Dann waren diese Töne zu hören: "Work, Runde, Runde, Ende"

  Szenario: Töne bei mehreren Sätzen: Wechsel zum Rest und zurück
    Angenommen der Countdown ist aus
    Und die Töne sind an
    Und AMRAP dauert 1 Minute
    Und AMRAP hat 2 Sätze mit 30 Sekunden Rest dazwischen
    Wenn ich "AMRAP" starte
    Und 150 Sekunden vergehen
    Dann waren diese Töne zu hören: "Work, Rest, Work, Ende"

  Szenario: Nach Ablauf der Dauer erscheint das Ergebnis
    Angenommen der Countdown ist aus
    Und AMRAP dauert 1 Minute
    Wenn ich "AMRAP" starte
    Und 59 Sekunden vergehen
    Dann ist kein Ergebnis zu sehen
    Wenn 1 Sekunde vergeht
    Dann erscheint das Ergebnis "Time!" für "AMRAP 1"
