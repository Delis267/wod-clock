# language: de
Funktionalität: Laufende Uhr – für alle Workout-Typen
  Nach dem Start füllt die Uhr den Bildschirm. Zuerst läuft der Countdown: ohne Phase, mit 3-2-1-Piepen am Ende.
  Oben stehen der Name des Workouts, „Beenden“ und der Ton-Schalter. „Beenden“ braucht ein zweites Tippen.
  Was die Uhr je Workout-Typ zeigt und wie man sie bedient, steht im Ordner des Typs, z. B. amrap/2-timer.feature.

  Szenariogrundriss: Countdown vor <Modus>
    Angenommen der Countdown ist 5 Sekunden
    Und die Töne sind an
    Wenn ich "<Modus>" starte
    Dann zeigt die Uhr keine Phase
    Und die Uhr zeigt die Zeit 0:05
    Und der Titel lautet "<Titel>"
    Und der Hinweis lautet "Uhr antippen pausiert"
    Wenn 5 Sekunden vergehen
    Dann zeigt die Uhr "WORK"
    Und diese Töne waren zu hören: "3, 2, 1, Work"

    Beispiele:
      | Modus    | Titel    |
      | For Time | For Time |
      | AMRAP    | AMRAP 12 |
      | EMOM     | EMOM 10  |
      | Tabata   | Tabata   |

  Szenariogrundriss: Im Countdown pausiert ein Tippen auf die Uhr bei <Modus>
    Angenommen der Countdown ist 10 Sekunden
    Wenn ich "<Modus>" starte
    Und ich auf die Uhr tippe
    Dann ist die Uhr pausiert
    Und der Hinweis lautet "Antippen setzt fort"
    Wenn 30 Sekunden vergehen
    Dann zeigt die Uhr die Zeit 0:10
    Wenn ich auf die Uhr tippe
    Dann läuft die Uhr

    Beispiele:
      | Modus    |
      | For Time |
      | AMRAP    |
      | EMOM     |
      | Tabata   |

  Szenario: Der Countdown gehört nicht zur Ablauf-Leiste
    Angenommen der Countdown ist 10 Sekunden
    Und Tabata ist eingestellt auf 20 Sekunden Work, 10 Sekunden Rest und 2 Runden
    Wenn ich "Tabata" starte
    Und 5 Sekunden vergehen
    Dann steht die Ablauf-Leiste bei 0:00 von 0:50
    Wenn 10 Sekunden vergehen
    Dann steht die Ablauf-Leiste bei 0:05 von 0:50

  Szenario: „Beenden“ braucht ein zweites Tippen
    Angenommen der Countdown ist aus
    Wenn ich "EMOM" starte
    Und ich auf "Beenden" tippe
    Dann lautet der Titel "Nochmal tippen zum Beenden"
    Und die Uhr läuft
    Wenn ich auf "Beenden" tippe
    Dann sehe ich den Screen "Timer einstellen"

  Szenario: Ohne zweites Tippen läuft das Workout weiter
    Angenommen der Countdown ist aus
    Wenn ich "EMOM" starte
    Und ich auf "Beenden" tippe
    Und 3 Sekunden vergehen
    Dann lautet der Titel "EMOM 10"
    Und die Uhr läuft

  Szenario: Der Ton lässt sich während des Workouts ausschalten
    Angenommen der Countdown ist aus
    Und die Töne sind an
    Und Tabata ist eingestellt auf 20 Sekunden Work, 10 Sekunden Rest und 2 Runden
    Wenn ich "Tabata" starte
    Und ich auf "Ton an oder aus" tippe
    Und 60 Sekunden vergehen
    Dann waren diese Töne zu hören: "Work"
