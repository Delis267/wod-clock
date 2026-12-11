# language: de
Funktionalität: Timer einstellen – für alle Workout-Typen
  Im Screen „Timer einstellen“ wählt man oben den Workout-Typ, stellt ihn darunter ein und startet unten.
  Hier steht, was für alle Workout-Typen gleich ist: die Auswahl, der Countdown vor dem Start, das Scrollrad
  und dass alles gespeichert bleibt. Die Einstellungen eines Typs stehen in seinem Ordner, z. B. amrap/1-einstellen.feature.

  Szenario: Auf einen Blick
    Wenn ich die App öffne
    Dann sehe ich den Screen "Timer einstellen"
    Und ich kann diese Workout-Typen wählen: "For Time, AMRAP, EMOM, Tabata"
    Und der Workout-Typ "Tabata" ist gewählt
    Und beim Countdown kann ich "3 s, 5 s, 10 s, 30 s" wählen
    Und beim Countdown sind 10 Sekunden gewählt

  Szenariogrundriss: Der gewählte Countdown läuft vor <Modus>
    Angenommen der Countdown ist 10 Sekunden
    Wenn ich den Modus "<Modus>" wähle
    Und ich den Countdown auf 5 Sekunden stelle
    Und ich auf "Start" tippe
    Dann sehe ich den Screen "Laufende Uhr"
    Und die Uhr zeigt keine Phase
    Und die Uhr zeigt die Zeit 0:05
    Wenn 5 Sekunden vergehen
    Dann zeigt die Uhr "WORK"

    Beispiele:
      | Modus    |
      | For Time |
      | AMRAP    |
      | EMOM     |
      | Tabata   |

  Szenario: Die Countdown-Wahl gilt für alle Workout-Typen
    Angenommen der Countdown ist 10 Sekunden
    Wenn ich den Modus "Tabata" wähle
    Und ich den Countdown auf 30 Sekunden stelle
    Und ich den Modus "AMRAP" wähle
    Dann ist beim Countdown 30 Sekunden gewählt

  Szenario: Im Scrollrad übernimmt erst „Übernehmen“ die Zeit
    Wenn ich den Modus "AMRAP" wähle
    Und ich "Dauer" im Scrollrad auf 7:30 drehe und abbreche
    Dann zeigt die Einstellung "Dauer" "12:00"
    Wenn ich "Dauer" im Scrollrad auf 7:30 stelle
    Dann zeigt die Einstellung "Dauer" "7:30"

  Szenario: Workout-Typ, Einstellungen und Countdown bleiben gespeichert
    Wenn ich den Modus "EMOM" wähle
    Und ich bei "Runden" auf "+" tippe
    Und ich den Countdown auf 3 Sekunden stelle
    Und ich die App neu lade
    Dann ist der Workout-Typ "EMOM" gewählt
    Und die Einstellung "Runden" zeigt "11"
    Und beim Countdown sind 3 Sekunden gewählt

  Szenario: Von hier geht es zu „Gespeichert“ und zurück
    Wenn ich auf "Favoriten und Verlauf" tippe
    Dann sehe ich den Screen "Gespeichert"
    Wenn ich auf "Zurück zum Timer" tippe
    Dann sehe ich den Screen "Timer einstellen"
