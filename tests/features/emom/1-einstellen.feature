# language: de
Funktionalität: EMOM einstellen
  Jede Runde startet im gewählten Intervall, auch als E2MOM, E3MOM und so weiter.
  Eingestellt werden das Intervall (Schnellwahl oder Scrollrad) und die Zahl der Runden.
  Die Übersicht zeigt Runden × Intervall und die Gesamtzeit.

  Szenario: Auf einen Blick
    Wenn ich den Modus "EMOM" wähle
    Dann gibt es diese Einstellungen:
      | Einstellung           | Wert                           |
      | Intervall             | 1:00                           |
      | Schnellwahl Intervall | 0:30, 1:00, 1:30, 2:00, 3:00   |
      | Runden                | 10                             |
    Und bei "Intervall" ist die Schnellwahl "1:00" gewählt
    Und die Übersicht zeigt "10 × 1:00 · Gesamt 10:00"

  Szenario: Die Schnellwahl stellt das Intervall ein
    Wenn ich den Modus "EMOM" wähle
    Und ich bei "Intervall" die Schnellwahl "2:00" wähle
    Dann zeigt die Einstellung "Intervall" "2:00"
    Und die Übersicht zeigt "10 × 2:00 · Gesamt 20:00"

  Szenario: Die Zahl der Runden ändert die Gesamtzeit
    Wenn ich den Modus "EMOM" wähle
    Und ich bei "Runden" auf "-" tippe
    Dann zeigt die Einstellung "Runden" "9"
    Und die Übersicht zeigt "9 × 1:00 · Gesamt 9:00"

  Szenario: Es gibt mindestens eine Runde
    Wenn ich den Modus "EMOM" wähle
    Und ich bei "Runden" 12-mal auf "-" tippe
    Dann zeigt die Einstellung "Runden" "1"

  Szenario: Das Intervall lässt sich im Scrollrad ab 0:05 einstellen
    Wenn ich den Modus "EMOM" wähle
    Und ich "Intervall" im Scrollrad auf 0:05 stelle
    Dann zeigt die Einstellung "Intervall" "0:05"
    Wenn ich "Intervall" im Scrollrad auf 0:00 stelle
    Dann zeigt die Einstellung "Intervall" "0:05"
