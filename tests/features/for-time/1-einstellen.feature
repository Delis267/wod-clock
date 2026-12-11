# language: de
Funktionalität: For Time einstellen
  Die Uhr läuft hoch, bis man fertig ist. Optional gibt es einen Time Cap (spätestens dann ist Schluss)
  und ein Rundenziel (nach der letzten getippten Runde ist Schluss, z. B. 5 RFT).
  Mit Rundenziel zeigt die Übersicht, wie viel Zeit pro Runde bleibt, um im Cap fertig zu werden.

  Szenario: Auf einen Blick
    Wenn ich den Modus "For Time" wähle
    Dann gibt es diese Einstellungen:
      | Einstellung          | Wert                 |
      | Time Cap             | 20:00                |
      | Schnellwahl Time Cap | Ohne, 10, 15, 20, 30 |
      | Runden               | offen                |
    Und bei "Time Cap" ist die Schnellwahl "20" gewählt
    Und es gibt keine Übersicht

  Szenariogrundriss: Schnellwahl „<Wahl>“ stellt den Time Cap auf <Cap>
    Wenn ich den Modus "For Time" wähle
    Und ich bei "Time Cap" die Schnellwahl "<Wahl>" wähle
    Dann zeigt die Einstellung "Time Cap" "<Cap>"
    Und bei "Time Cap" ist die Schnellwahl "<Wahl>" gewählt

    Beispiele:
      | Wahl | Cap   |
      | Ohne | ohne  |
      | 10   | 10:00 |
      | 30   | 30:00 |

  Szenario: Der Time Cap lässt sich im Scrollrad ab 0:05 einstellen
    Wenn ich den Modus "For Time" wähle
    Und ich "Time Cap" im Scrollrad auf 0:05 stelle
    Dann zeigt die Einstellung "Time Cap" "0:05"

  Szenario: Time Cap 0:00 im Scrollrad heißt ohne Cap
    Wenn ich den Modus "For Time" wähle
    Und ich "Time Cap" im Scrollrad auf 0:00 stelle
    Dann zeigt die Einstellung "Time Cap" "ohne"

  Szenario: Mit Rundenziel zeigt die Übersicht das Tempo pro Runde
    Wenn ich den Modus "For Time" wähle
    Und ich bei "Runden" 5-mal auf "+" tippe
    Dann zeigt die Einstellung "Runden" "5"
    Und die Übersicht zeigt "5 Runden auf Zeit · max. 4:00 pro Runde"
    Wenn ich bei "Time Cap" die Schnellwahl "Ohne" wähle
    Dann zeigt die Übersicht "5 Runden auf Zeit · ohne Cap"

  Szenario: Das Rundenziel lässt sich wieder auf „offen“ stellen
    Wenn ich den Modus "For Time" wähle
    Und ich bei "Runden" auf "+" tippe
    Und ich bei "Runden" 2-mal auf "-" tippe
    Dann zeigt die Einstellung "Runden" "offen"
    Und es gibt keine Übersicht
