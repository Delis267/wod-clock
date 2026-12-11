# language: de
Funktionalität: EMOM – Ergebnis
  Nach der letzten Runde zeigt das Ergebnis die Work-Zeit insgesamt und wie viele Workouts man schon geschafft hat.

  Szenario: Work-Zeit und Zahl der Workouts
    Angenommen der Countdown ist aus
    Und ich habe schon 4 Workouts geschafft
    Und EMOM hat 3 Runden zu je 60 Sekunden
    Wenn ich "EMOM" starte
    Und 180 Sekunden vergehen
    Dann erscheint das Ergebnis "Geschafft" für "EMOM 3"
    Und das Ergebnis zeigt:
      | Zeile              | Wert |
      | Work gesamt        | 3:00 |
      | Workouts insgesamt | 5    |
    Und im Ergebnis gibt es keine Rundenliste
    Und im Ergebnis gibt es die Knöpfe "Zum Timer, Nochmal"
