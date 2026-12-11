# language: de
Funktionalität: AMRAP einstellen
  So viele Runden wie möglich in fester Zeit. Die Dauer kommt aus der Schnellwahl oder dem Scrollrad.
  Mit mehreren Sätzen gibt es Rest zwischen den Sätzen, die Übersicht zeigt dann den Ablauf und die Gesamtzeit.

  Szenario: Auf einen Blick
    Wenn ich den Modus "AMRAP" wähle
    Dann gibt es diese Einstellungen:
      | Einstellung       | Wert                                  |
      | Dauer             | 12:00                                 |
      | Schnellwahl Dauer | 5 min, 10 min, 12 min, 15 min, 20 min |
      | Sätze             | 1                                     |
    Und bei "Dauer" ist die Schnellwahl "12 min" gewählt
    Und es gibt keine Übersicht

  Szenario: Die Schnellwahl stellt die Dauer ein
    Wenn ich den Modus "AMRAP" wähle
    Und ich bei "Dauer" die Schnellwahl "20 min" wähle
    Dann zeigt die Einstellung "Dauer" "20:00"
    Und bei "Dauer" ist die Schnellwahl "20 min" gewählt

  Szenariogrundriss: Die Dauer lässt sich im Scrollrad auf <Zeit> stellen
    Wenn ich den Modus "AMRAP" wähle
    Und ich "Dauer" im Scrollrad auf <Zeit> stelle
    Dann zeigt die Einstellung "Dauer" "<Zeit>"

    Beispiele:
      | Zeit  |
      | 0:05  |
      | 0:15  |
      | 7:30  |

  Szenario: Eine Dauer von 0:00 wird zum Minimum 0:05
    Wenn ich den Modus "AMRAP" wähle
    Und ich "Dauer" im Scrollrad auf 0:00 stelle
    Dann zeigt die Einstellung "Dauer" "0:05"

  Szenario: Mit mehreren Sätzen gibt es Rest dazwischen
    Wenn ich den Modus "AMRAP" wähle
    Und ich bei "Sätze" auf "+" tippe
    Dann gibt es diese Einstellungen:
      | Einstellung          | Wert                                  |
      | Dauer                | 12:00                                 |
      | Schnellwahl Dauer    | 5 min, 10 min, 12 min, 15 min, 20 min |
      | Sätze                | 2                                     |
      | Rest zwischen Sätzen | 1:00                                  |
    Und die Übersicht zeigt "Ablauf · Gesamt 25:00"

  Szenario: Der Rest zwischen den Sätzen darf 0:00 sein
    Wenn ich den Modus "AMRAP" wähle
    Und ich bei "Sätze" auf "+" tippe
    Und ich "Rest zwischen Sätzen" im Scrollrad auf 0:00 stelle
    Dann zeigt die Einstellung "Rest zwischen Sätzen" "0:00"
    Und die Übersicht zeigt "Ablauf · Gesamt 24:00"

  Szenario: Es gibt höchstens 10 Sätze
    Wenn ich den Modus "AMRAP" wähle
    Und ich bei "Sätze" 12-mal auf "+" tippe
    Dann zeigt die Einstellung "Sätze" "10"
