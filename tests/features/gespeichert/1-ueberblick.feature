# language: de
Funktionalität: Gespeichert – Überblick
  Der Screen „Gespeichert“ (Knopf „Favoriten und Verlauf“ beim Einstellen) zeigt, wie viele Workouts man geschafft hat,
  die Ergebnisse, Favoriten, den Verlauf und die Einstellungen. Lange Listen werden ganz gezeigt, die Seite scrollt.
  Als geschafft zählt ein Workout, das von selbst endet oder bei For Time mit „Fertig“ beendet wird.

  Szenario: Auf einen Blick
    Wenn ich auf "Favoriten und Verlauf" tippe
    Dann sehe ich den Screen "Gespeichert"
    Und „Gespeichert“ zeigt die Bereiche "Workouts geschafft, Ergebnisse, Favoriten, Verlauf, Einstellungen"
    Und ich sehe "0 Workouts geschafft"
    Und ich sehe "Noch keine Ergebnisse"
    Und ich sehe "Noch keine Favoriten"
    Und ich sehe "Noch kein Verlauf"

  Szenario: Ein geschafftes Workout zählt mit
    Angenommen der Countdown ist aus
    Und ich habe schon 4 Workouts geschafft
    Und AMRAP dauert 1 Minute
    Wenn ich "AMRAP" starte
    Und 60 Sekunden vergehen
    Und ich auf "Zum Timer" tippe
    Und ich auf "Favoriten und Verlauf" tippe
    Dann sehe ich "5 Workouts geschafft"

  Szenario: Ein abgebrochenes Workout zählt nicht
    Angenommen der Countdown ist aus
    Und ich habe schon 1 Workouts geschafft
    Wenn ich "AMRAP" starte
    Und ich auf "Beenden" tippe
    Und ich auf "Beenden" tippe
    Und ich auf "Favoriten und Verlauf" tippe
    Dann sehe ich "1 Workout geschafft"

  Szenario: Lange Listen werden vollständig angezeigt und die Seite scrollt
    Angenommen der Verlauf enthält 10 Workouts
    Und es gibt 6 Favoriten
    Wenn ich auf "Favoriten und Verlauf" tippe
    Dann ist die Liste "Verlauf" vollständig sichtbar
    Und die Liste "Favoriten" ist vollständig sichtbar
    Und die Seite lässt sich scrollen
