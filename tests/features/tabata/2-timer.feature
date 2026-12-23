# language: de
Funktionalität: Tabata – laufende Uhr
  Work und Rest wechseln sich ab, die Uhr zählt jeden Abschnitt herunter: WORK in Rot, REST in Grün.
  Unten steht, was als Nächstes kommt bzw. in welchem Satz man ist. Ein Tippen auf die Uhr pausiert und setzt fort.

  Szenario: Auf einen Blick
    Angenommen der Countdown ist aus
    Und Tabata ist eingestellt auf 20 Sekunden Work, 10 Sekunden Rest und 3 Runden
    Wenn ich "Tabata" starte
    Dann zeigt die Uhr:
      | Anzeige | Wert             |
      | Phase   | WORK             |
      | Zeit    | 0:20             |
      | Runde   | 1                |
      | von     | 3                |
      | Unten   | Danach 0:10 Rest |
    Und der Titel lautet "20/10 × 3"
    Und in der laufenden Uhr gibt es die Knöpfe "Beenden, Ton an oder aus"
    Und der Hinweis lautet "Uhr antippen pausiert"
    Und die Ablauf-Leiste zeigt die Abschnitte "Work 0:20, Rest 0:10, Work 0:20, Rest 0:10, Work 0:20"

  Szenario: Work und Rest wechseln sich ab
    Angenommen der Countdown ist aus
    Wenn ich "Tabata" starte
    Und 20 Sekunden vergehen
    Dann zeigt die Uhr:
      | Anzeige | Wert |
      | Phase   | REST |
      | Zeit    | 0:10 |
      | Runde   | 1    |
      | von     | 8    |
      | Unten   | –    |
    Wenn 10 Sekunden vergehen
    Dann zeigt die Uhr "WORK"
    Und der Rundenzähler zeigt 2
    Und die Ablauf-Leiste steht bei 0:30 von 3:50

  Szenario: Mehrere Sätze: Rest zwischen den Sätzen
    Angenommen der Countdown ist aus
    Und Tabata ist eingestellt auf 20 Sekunden Work, 10 Sekunden Rest und 2 Runden
    Und Tabata hat 2 Sätze mit 60 Sekunden Rest dazwischen
    Wenn ich "Tabata" starte
    Dann lautet der Titel "2 × 20/10 × 2"
    Und die Uhr zeigt:
      | Anzeige | Wert         |
      | Phase   | WORK         |
      | Zeit    | 0:20         |
      | Runde   | 1            |
      | von     | 2            |
      | Unten   | Satz 1 von 2 |
    Wenn 50 Sekunden vergehen
    Dann zeigt die Uhr:
      | Anzeige | Wert                 |
      | Phase   | REST                 |
      | Zeit    | 1:00                 |
      | Runde   | 2                    |
      | von     | 2                    |
      | Unten   | Rest zwischen Sätzen |
    Wenn 60 Sekunden vergehen
    Dann zeigt die Uhr:
      | Anzeige | Wert         |
      | Phase   | WORK         |
      | Zeit    | 0:20         |
      | Runde   | 1            |
      | von     | 2            |
      | Unten   | Satz 2 von 2 |

  Szenario: Mehrere Sätze mit Rest nach der letzten Runde: eine längere Pause, am Ende kein Rest
    Angenommen der Countdown ist aus
    Und Tabata ist eingestellt auf 20 Sekunden Work, 10 Sekunden Rest und 2 Runden
    Und Tabata hat 2 Sätze mit 60 Sekunden Rest dazwischen
    Und Tabata nimmt den Rest nach der letzten Runde mit
    Wenn ich "Tabata" starte
    Dann zeigt die Ablauf-Leiste die Abschnitte "Work 0:20, Rest 0:10, Work 0:20, Rest 0:10, Rest 1:00, Work 0:20, Rest 0:10, Work 0:20"
    Wenn 50 Sekunden vergehen
    Dann zeigt die Uhr:
      | Anzeige | Wert                 |
      | Phase   | REST                 |
      | Zeit    | 1:10                 |
      | Runde   | 2                    |
      | von     | 2                    |
      | Unten   | Rest zwischen Sätzen |
    Wenn 70 Sekunden vergehen
    Dann zeigt die Uhr "WORK"

  Szenariogrundriss: Ein Tippen pausiert und setzt fort, auch im <Phase>
    Angenommen der Countdown ist aus
    Wenn ich "Tabata" starte
    Und <Sekunden> Sekunden vergehen
    Und ich auf die Uhr tippe
    Dann ist die Uhr pausiert
    Und der Hinweis lautet "Antippen setzt fort"
    Wenn 30 Sekunden vergehen
    Dann zeigt die Uhr "<Phase>"
    Und die Uhr zeigt die Zeit <Zeit>
    Wenn ich auf die Uhr tippe
    Dann läuft die Uhr

    Beispiele:
      | Phase | Sekunden | Zeit |
      | WORK  | 5        | 0:15 |
      | REST  | 25       | 0:05 |

  Szenario: Töne: ein Ton bei jedem Wechsel und am Ende
    Angenommen der Countdown ist aus
    Und die Töne sind an
    Und Tabata ist eingestellt auf 20 Sekunden Work, 10 Sekunden Rest und 2 Runden
    Wenn ich "Tabata" starte
    Und 50 Sekunden vergehen
    Dann waren diese Töne zu hören: "Work, Rest, Work, Ende"
