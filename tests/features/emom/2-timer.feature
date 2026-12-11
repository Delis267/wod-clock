# language: de
Funktionalität: EMOM – laufende Uhr
  Die Uhr zählt jedes Intervall herunter, dann beginnt die nächste Runde. Was vom Intervall übrig bleibt, ist der Rest.
  Unten steht, wie lange das ganze Workout noch dauert. Ein Tippen auf die Uhr pausiert und setzt fort.

  Szenario: Auf einen Blick
    Angenommen der Countdown ist aus
    Wenn ich "EMOM" starte
    Dann zeigt die Uhr:
      | Anzeige | Wert              |
      | Phase   | WORK              |
      | Zeit    | 1:00              |
      | Runde   | 1                 |
      | von     | 10                |
      | Unten   | Gesamt noch 10:00 |
    Und der Titel lautet "EMOM 10"
    Und in der laufenden Uhr gibt es die Knöpfe "Beenden, Ton an oder aus"
    Und der Hinweis lautet "Uhr antippen pausiert"
    Und die Ablauf-Leiste hat 10 Abschnitte

  Szenario: Jedes Intervall ist eine Runde
    Angenommen der Countdown ist aus
    Wenn ich "EMOM" starte
    Und 150 Sekunden vergehen
    Dann zeigt die Uhr:
      | Anzeige | Wert             |
      | Phase   | WORK             |
      | Zeit    | 0:30             |
      | Runde   | 3                |
      | von     | 10               |
      | Unten   | Gesamt noch 7:30 |
    Und die Ablauf-Leiste steht bei 2:30 von 10:00

  Szenario: Ein Tippen pausiert und setzt fort
    Angenommen der Countdown ist aus
    Wenn ich "EMOM" starte
    Und 20 Sekunden vergehen
    Und ich auf die Uhr tippe
    Dann ist die Uhr pausiert
    Und der Hinweis lautet "Antippen setzt fort"
    Wenn 60 Sekunden vergehen
    Dann zeigt die Uhr:
      | Anzeige | Wert     |
      | Phase   | WORK     |
      | Zeit    | 0:40     |
      | Runde   | 1        |
      | von     | 10       |
      | Unten   | Pausiert |
    Wenn ich auf die Uhr tippe
    Dann läuft die Uhr

  Szenario: Ein anderes Intervall heißt im Titel E2MOM, E3MOM …
    Angenommen der Countdown ist aus
    Und EMOM hat 5 Runden zu je 120 Sekunden
    Wenn ich "EMOM" starte
    Dann lautet der Titel "E2MOM × 5"
    Und die Uhr zeigt die Zeit 2:00

  Szenario: Töne: ein Ton zu Beginn jeder Runde und am Ende
    Angenommen der Countdown ist aus
    Und die Töne sind an
    Und EMOM hat 3 Runden zu je 60 Sekunden
    Wenn ich "EMOM" starte
    Und 180 Sekunden vergehen
    Dann waren diese Töne zu hören: "Work, Work, Work, Ende"
