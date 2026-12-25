# language: de
Funktionalität: Gespeichert – Favoriten und Verlauf
  Jeder gestartete Timer landet oben im Verlauf, die letzten 10, ohne doppelte Einträge.
  Der Stern macht einen Timer zum Favoriten oder entfernt ihn wieder. Antippen eines Eintrags lädt den Timer zum Einstellen.
  „Leeren“ löscht den Verlauf, erst nach einem zweiten Tippen. Die Einträge heißen wie im Training üblich, z. B. „EMOM 6“.

  Szenario: Ein gestarteter Timer steht oben im Verlauf
    Angenommen der Countdown ist aus
    Und der Verlauf enthält 3 Workouts
    Wenn ich "AMRAP" starte
    Und ich auf "Beenden" tippe
    Und ich auf "Beenden" tippe
    Und ich auf "Favoriten und Verlauf" tippe
    Dann lautet der Verlauf "AMRAP 12, EMOM 5, EMOM 6, EMOM 7"

  Szenario: Ein Timer, der schon im Verlauf steht, rückt nach oben
    Angenommen der Countdown ist aus
    Und der Verlauf enthält 3 Workouts
    Und EMOM hat 6 Runden zu je 60 Sekunden
    Wenn ich "EMOM" starte
    Und ich auf "Beenden" tippe
    Und ich auf "Beenden" tippe
    Und ich auf "Favoriten und Verlauf" tippe
    Dann lautet der Verlauf "EMOM 6, EMOM 5, EMOM 7"

  Szenario: Ein Tabata aus einer älteren Version gilt als derselbe Timer
    Angenommen der Countdown ist aus
    Und ein klassisches Tabata steht aus einer älteren Version im Verlauf und bei den Favoriten
    Wenn ich "Tabata" starte
    Und ich auf "Beenden" tippe
    Und ich auf "Beenden" tippe
    Und ich auf "Favoriten und Verlauf" tippe
    Dann lautet der Verlauf "Tabata"
    Und "Tabata" ist im Verlauf als Favorit markiert

  Szenario: Ein Schalter, der nichts bewirkt, macht keinen anderen Timer
    Angenommen der Countdown ist aus
    Und ein klassisches Tabata steht aus einer älteren Version im Verlauf und bei den Favoriten
    Und bei Tabata ist „Rest nach jeder Runde“ aus
    Wenn ich "Tabata" starte
    Und ich auf "Beenden" tippe
    Und ich auf "Beenden" tippe
    Und ich auf "Favoriten und Verlauf" tippe
    Dann lautet der Verlauf "Tabata"
    Und "Tabata" ist im Verlauf als Favorit markiert

  Szenario: Der Verlauf behält nur die letzten 10 Timer
    Angenommen der Countdown ist aus
    Und der Verlauf enthält 10 Workouts
    Wenn ich "AMRAP" starte
    Und ich auf "Beenden" tippe
    Und ich auf "Beenden" tippe
    Und ich auf "Favoriten und Verlauf" tippe
    Dann lautet der Verlauf "AMRAP 12, EMOM 5, EMOM 6, EMOM 7, EMOM 8, EMOM 9, EMOM 10, EMOM 11, EMOM 12, EMOM 13"

  Szenario: Antippen im Verlauf lädt den Timer
    Angenommen der Verlauf enthält 3 Workouts
    Wenn ich auf "Favoriten und Verlauf" tippe
    Und ich im Verlauf auf "EMOM 6" tippe
    Dann sehe ich den Screen "Timer einstellen"
    Und der Workout-Typ "EMOM" ist gewählt
    Und die Einstellung "Runden" zeigt "6"

  Szenario: Der Stern macht einen Timer zum Favoriten und entfernt ihn wieder
    Angenommen der Verlauf enthält 3 Workouts
    Wenn ich auf "Favoriten und Verlauf" tippe
    Und ich im Verlauf bei "EMOM 6" auf den Stern tippe
    Dann lauten die Favoriten "EMOM 6"
    Und "EMOM 6" ist im Verlauf als Favorit markiert
    Wenn ich bei den Favoriten bei "EMOM 6" auf den Stern tippe
    Dann gibt es keine Favoriten
    Und "EMOM 6" ist im Verlauf nicht als Favorit markiert

  Szenario: Antippen eines Favoriten lädt den Timer
    Angenommen es gibt 2 Favoriten
    Wenn ich auf "Favoriten und Verlauf" tippe
    Und ich bei den Favoriten auf "AMRAP 6" tippe
    Dann sehe ich den Screen "Timer einstellen"
    Und der Workout-Typ "AMRAP" ist gewählt
    Und die Einstellung "Dauer" zeigt "6:00"

  Szenario: „Leeren“ löscht den Verlauf nach einem zweiten Tippen, Favoriten bleiben
    Angenommen der Verlauf enthält 3 Workouts
    Und es gibt 2 Favoriten
    Wenn ich auf "Favoriten und Verlauf" tippe
    Und ich bei "Verlauf" auf "Leeren" tippe
    Dann steht bei "Verlauf" der Knopf "Wirklich?"
    Wenn ich bei "Verlauf" auf "Wirklich?" tippe
    Dann ist der Verlauf leer
    Und ich sehe "Noch kein Verlauf"
    Und die Favoriten lauten "AMRAP 5, AMRAP 6"
