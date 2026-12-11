# language: de
Funktionalität: Tabata – Ergebnis
  Nach der letzten Runde zeigt das Ergebnis die Work-Zeit insgesamt und wie viele Workouts man schon geschafft hat.

  Szenario: Work-Zeit und Zahl der Workouts
    Angenommen der Countdown ist aus
    Und Tabata ist eingestellt auf 20 Sekunden Work, 10 Sekunden Rest und 2 Runden
    Wenn ich "Tabata" starte
    Und 50 Sekunden vergehen
    Dann erscheint das Ergebnis "Geschafft" für "20/10 × 2"
    Und das Ergebnis zeigt:
      | Zeile              | Wert |
      | Work gesamt        | 0:40 |
      | Workouts insgesamt | 1    |
    Und im Ergebnis gibt es keine Rundenliste
    Und im Ergebnis gibt es die Knöpfe "Zum Timer, Nochmal"
