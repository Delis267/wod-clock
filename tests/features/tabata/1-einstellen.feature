# language: de
Funktionalität: Tabata einstellen
  Work und Rest im Wechsel, klassisch 20 Sekunden Work, 10 Sekunden Rest, 8 Runden.
  Mit mehreren Sätzen werden alle Runden wiederholt, dazwischen gibt es Rest zwischen den Sätzen.
  Jede Runde hat ihren Rest, auch die letzte eines Satzes: Er kommt vor den Rest zwischen den Sätzen.
  Mit „Rest nach jeder Runde“ aus beginnt der Rest zwischen den Sätzen direkt nach der letzten Runde.
  Nach dem letzten Satz gibt es nie Rest.
  Die Übersicht zeigt den Ablauf und die Gesamtzeit.

  Szenario: Auf einen Blick
    Wenn ich den Modus "Tabata" wähle
    Dann gibt es diese Einstellungen:
      | Einstellung | Wert |
      | Work        | 0:20 |
      | Rest        | 0:10 |
      | Runden      | 8    |
      | Sätze       | 1    |
    Und die Übersicht zeigt "Ablauf · Gesamt 3:50"

  Szenario: Work und Rest im Scrollrad einstellen
    Wenn ich den Modus "Tabata" wähle
    Und ich "Work" im Scrollrad auf 0:40 stelle
    Und ich "Rest" im Scrollrad auf 0:20 stelle
    Dann zeigt die Einstellung "Work" "0:40"
    Und die Einstellung "Rest" zeigt "0:20"
    Und die Übersicht zeigt "Ablauf · Gesamt 7:40"

  Szenario: Rest 0:00 heißt kein Rest
    Wenn ich den Modus "Tabata" wähle
    Und ich "Rest" im Scrollrad auf 0:00 stelle
    Dann zeigt die Einstellung "Rest" "0:00"
    Und die Übersicht zeigt "Ablauf · Gesamt 2:40"

  Szenario: Work 0:00 wird zum Minimum 0:05
    Wenn ich den Modus "Tabata" wähle
    Und ich "Work" im Scrollrad auf 0:00 stelle
    Dann zeigt die Einstellung "Work" "0:05"

  Szenario: Mit mehreren Sätzen gibt es Rest zwischen den Sätzen
    Wenn ich den Modus "Tabata" wähle
    Und ich bei "Sätze" auf "+" tippe
    Dann gibt es diese Einstellungen:
      | Einstellung           | Wert |
      | Work                  | 0:20 |
      | Rest                  | 0:10 |
      | Runden                | 8    |
      | Sätze                 | 2    |
      | Rest zwischen Sätzen  | 1:00 |
      | Rest nach jeder Runde | an   |
    Und die Übersicht zeigt "Ablauf · Gesamt 8:50"

  Szenario: Ohne Rest nach jeder Runde fällt der Rest vor dem Rest zwischen den Sätzen weg
    Angenommen Tabata hat 2 Sätze mit 60 Sekunden Rest dazwischen
    Wenn ich den Modus "Tabata" wähle
    Und ich "Rest nach jeder Runde" ausschalte
    Dann zeigt die Einstellung "Rest nach jeder Runde" "aus"
    Und die Übersicht zeigt "Ablauf · Gesamt 8:40"

  Szenario: Ohne Rest gibt es keinen Schalter dafür
    Angenommen Tabata hat 2 Sätze mit 60 Sekunden Rest dazwischen
    Wenn ich den Modus "Tabata" wähle
    Und ich "Rest" im Scrollrad auf 0:00 stelle
    Dann gibt es keine Einstellung "Rest nach jeder Runde"
