# language: de
Funktionalität: Gespeichert – Einstellungen
  Unten auf „Gespeichert“ lassen sich die Töne ein- und ausschalten und die Darstellung wählen:
  Auto folgt dem System, Hell und Dunkel gelten immer. Beides bleibt gespeichert.

  Szenario: Auf einen Blick
    Angenommen die Töne sind an
    Wenn ich auf "Favoriten und Verlauf" tippe
    Dann gibt es diese Einstellungen:
      | Einstellung | Wert |
      | Töne        | an   |
      | Darstellung | Auto |
    Und die App erscheint wie das System

  Szenario: Ausgeschaltete Töne bleiben während des Workouts stumm
    Angenommen der Countdown ist aus
    Und die Töne sind an
    Und Tabata ist eingestellt auf 20 Sekunden Work, 10 Sekunden Rest und 2 Runden
    Wenn ich auf "Favoriten und Verlauf" tippe
    Und ich auf "Töne" tippe
    Dann zeigt die Einstellung "Töne" "aus"
    Wenn ich auf "Zurück zum Timer" tippe
    Und ich "Tabata" starte
    Und 50 Sekunden vergehen
    Dann waren diese Töne zu hören: ""

  Szenariogrundriss: Darstellung „<Wahl>“
    Wenn ich auf "Favoriten und Verlauf" tippe
    Und ich auf "<Wahl>" tippe
    Dann zeigt die Einstellung "Darstellung" "<Wahl>"
    Und die App erscheint <Wirkung>
    Wenn ich die App neu lade
    Dann die App erscheint <Wirkung>

    Beispiele:
      | Wahl   | Wirkung |
      | Hell   | hell    |
      | Dunkel | dunkel  |
