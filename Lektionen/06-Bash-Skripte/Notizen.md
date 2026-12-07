# Lektion 06A – Bash-Skripte
## Notizen

### 1. Was ist ein Bash-Skript?

Ein Bash-Skript ist eine Textdatei, die mehrere Shell-Befehle enthält. Diese werden beim Ausführen nacheinander abgearbeitet.

Die erste Zeile ist häufig der sogenannte Shebang:

```bash
#!/bin/bash
```

Er gibt an, welcher Interpreter das Skript ausführen soll.

Es gibt zwei Möglichkeiten, ein Skript zu starten:

- `bash skript.sh`: Bash wird direkt aufgerufen.
- `./skript.sh`: Das Skript wird direkt ausgeführt. Dafür benötigt es Ausführungsrechte.

### 2. Variablen

Variablen speichern Informationen, die später im Skript verwendet werden können.

```bash
name="Paul"
alter=26
```

Wichtig ist, dass bei einer Zuweisung keine Leerzeichen um das Gleichheitszeichen stehen.

Mit `export` wird eine Variable zusätzlich für gestartete Unterprozesse verfügbar gemacht.

```bash
export name="Paul"
```

Eine Änderung innerhalb eines gestarteten Kindprozesses verändert nicht die Variable der übergeordneten Shell.

### 3. Benutzereingaben

Mit `read` können Eingaben vom Benutzer entgegengenommen werden.

```bash
read -p "Wie heißt du? " name
```

Die Eingabe wird in der Variable `name` gespeichert.

Mit `read -s` kann eine Eingabe verdeckt erfolgen. Das ist beispielsweise bei Passwörtern sinnvoll.

### 4. Bedingungen

Mit `if` kann ein Skript abhängig von einer Bedingung unterschiedliche Anweisungen ausführen.

```bash
if [ -z "$name" ]; then
    echo "Name fehlt"
else
    echo "Hallo $name"
fi
```

`-z` prüft, ob eine Zeichenkette leer ist.

`-n` prüft, ob sie mindestens ein Zeichen enthält.

Mit `elif` können weitere Bedingungen ergänzt werden.

### 5. Schleifen

**while**

Eine while-Schleife wiederholt einen Codeblock, solange ihre Bedingung wahr ist.

Ein Beispiel ist eine Namensabfrage, die so lange wiederholt wird, bis eine Eingabe erfolgt.

**for**

Eine for-Schleife eignet sich zum Durchlaufen einer Liste oder eines Zahlenbereichs.

```bash
for zahl in {1..10}; do
    echo "$zahl"
done
```

Mit `break` kann eine Schleife vorzeitig beendet werden.

### 6. Funktionen

Funktionen ermöglichen es, wiederkehrende Codeblöcke einmal zu definieren und mehrfach aufzurufen.

```bash
begruesse() {
    echo "Willkommen!"
}

begruesse
```

Funktionen können Parameter entgegennehmen.

```bash
zeige_info() {
    echo "Name: $1"
    echo "Beruf: $2"
}

zeige_info Paul Mechatroniker
```

Die Parameter `$1`, `$2` und `$3` stehen für die übergebenen Argumente.

Wichtig ist der Unterschied zwischen normalen Variablen und Positionsparametern: `$name` greift auf eine Variable zu, während `$1` das erste Argument des jeweiligen Aufrufkontexts bezeichnet.

### 7. Eingabevalidierung

Nicht jede Eingabe ist automatisch gültig, nur weil sie nicht leer ist.

Mit einem regulären Ausdruck kann geprüft werden, ob eine Eingabe ausschließlich aus Zahlen besteht.

```bash
[[ "$alter" =~ ^[0-9]+$ ]]
```

Die Prüfung akzeptiert beispielsweise `26`, aber nicht `abc` oder `26 Jahre`.

Zusätzlich kann eine Plausibilitätsprüfung erfolgen, beispielsweise ob ein Alter zwischen 1 und 120 liegt.

Mit `while true` kann eine Eingabe so lange wiederholt werden, bis sie gültig ist. `break` beendet die Schleife bei einer gültigen Eingabe.

### 8. Exit-Codes

Befehle geben einen Exit-Code zurück.

- `0` bedeutet, dass ein Befehl erfolgreich ausgeführt wurde.
- Ein Wert ungleich `0` signalisiert einen Fehler oder einen anderen Status.

Mit `$?` kann der Exit-Code des zuletzt ausgeführten Befehls abgefragt werden.

Wichtig: Die Abfrage muss direkt nach dem betreffenden Befehl erfolgen, weil ein weiterer Befehl den Wert überschreibt.

Mit `if Befehl; then` kann der Erfolg eines Befehls direkt geprüft werden.

### 9. Skripte beenden

Mit `exit` wird ein Skript beendet.

- `exit 0`: Erfolgreiches Ende.
- `exit 1`: Beendigung mit Fehlerstatus.

`break` und `exit` haben unterschiedliche Aufgaben:

- `break` beendet die aktuelle Schleife.
- `exit` beendet das gesamte Skript.

### 10. Erkenntnisse aus der Praxis

Während der Übungen wurde ein Begrüßungsskript erweitert.

Dabei wurden folgende Techniken kombiniert:

- Variablen für Name, Alter, Beruf und Betriebssystem.
- `read` für Benutzereingaben.
- `while` zur Vermeidung leerer Eingaben.
- Reguläre Ausdrücke zur Prüfung des Alters.
- Funktionen zur Ausgabe der Informationen.
- Funktionsparameter zur Übergabe der Werte.

Ein wichtiger Lernpunkt war, dass die Eingaben tatsächlich an die Funktion übergeben werden müssen:

```bash
zeige_info "$name" "$alter" "$beruf" "$system"
```

Damit werden die gespeicherten Benutzereingaben verwendet und nicht feste Werte.

---

## Persönliche Lernnotizen

- Bash-Skripte können mehrere Befehle automatisieren.
- Funktionen vermeiden wiederholten Code.
- Eingaben sollten nicht nur auf Leerheit, sondern auch auf Gültigkeit geprüft werden.
- Exit-Codes helfen bei der Fehlerbehandlung.
- Eine saubere Einrückung verbessert die Lesbarkeit des Codes.
- Variablen und Positionsparameter müssen unterschieden werden.
