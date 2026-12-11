# language: de
Funktionalität: Ergebnis – für alle Workout-Typen
  Ist ein Workout fertig, ertönt der Buzzer und das Ergebnis erscheint. Was darin steht, hängt vom Workout-Typ ab
  und steht in dessen Ordner, z. B. amrap/3-ergebnis.feature.
  „Zum Timer“ führt zurück zum Einstellen, „Nochmal“ startet dasselbe Workout neu, mit Countdown.

  Szenario: „Zum Timer“ führt zurück zum Einstellen
    Angenommen der Countdown ist aus
    Und AMRAP dauert 1 Minute
    Wenn ich "AMRAP" starte
    Und 60 Sekunden vergehen
    Dann erscheint das Ergebnis "Time!" für "AMRAP 1"
    Und im Ergebnis gibt es die Knöpfe "Zum Timer, Nochmal"
    Wenn ich auf "Zum Timer" tippe
    Dann sehe ich den Screen "Timer einstellen"
    Und der Workout-Typ "AMRAP" ist gewählt

  Szenario: „Nochmal“ startet dasselbe Workout neu
    Angenommen der Countdown ist 3 Sekunden
    Und AMRAP dauert 1 Minute
    Wenn ich "AMRAP" starte
    Und 63 Sekunden vergehen
    Und ich auf "Nochmal" tippe
    Dann sehe ich den Screen "Laufende Uhr"
    Und die Uhr zeigt keine Phase
    Und die Uhr zeigt die Zeit 0:03
    Und der Titel lautet "AMRAP 1"
