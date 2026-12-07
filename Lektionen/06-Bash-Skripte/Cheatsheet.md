# Lektion 06A – Bash-Skripte
## Cheatsheet

### 1. Bash-Skript erstellen

Ein Bash-Skript ist eine Textdatei, die mehrere Befehle enthält und nacheinander ausführt.

**Shebang:**

```bash
#!/bin/bash
```

Legt fest, dass das Skript mit Bash ausgeführt werden soll.

**Skript starten:**

```bash
bash skript.sh
```

Oder ausführbar machen:

```bash
chmod +x skript.sh
./skript.sh
```

### 2. Variablen

Variablen speichern Werte.

```bash
name="Paul"
alter=26
```

**Wert ausgeben:**

```bash
echo "$name"
echo "$alter"
```

Wichtig:
- Keine Leerzeichen um das `=`.
- Variablen werden mit `$` aufgerufen.
- Anführungszeichen schützen Werte mit Leerzeichen.

**Exportieren:**

```bash
export name="Paul"
```

`export` macht eine Variable für gestartete Unterprozesse verfügbar.

### 3. Benutzereingaben mit read

Mit `read` können Benutzer Werte eingeben.

```bash
read -p "Wie heißt du? " name
```

- `read` liest eine Eingabe.
- `-p` zeigt eine Eingabeaufforderung.
- `name` speichert den eingegebenen Wert.

**Verdeckte Eingabe:**

```bash
read -s -p "Passwort: " passwort
```

Mit `-s` wird die Eingabe nicht sichtbar angezeigt.

### 4. Bedingungen mit if

```bash
if [ -z "$name" ]; then
    echo "Name fehlt"
else
    echo "Hallo $name"
fi
```

| Bestandteil | Bedeutung |
|---|---|
| `if` | Wenn |
| `then` | Dann |
| `else` | Sonst |
| `elif` | Weitere Bedingung |
| `fi` | Beendet die Bedingung |
| `-z` | Zeichenkette ist leer |
| `-n` | Zeichenkette ist nicht leer |
| `-eq` | Zahlen sind gleich |
| `-ne` | Zahlen sind ungleich |
| `-lt` | Kleiner als |
| `-gt` | Größer als |

### 5. Schleifen

**while-Schleife:**

Wiederholt Code, solange eine Bedingung wahr ist.

```bash
while [ -z "$name" ]; do
    read -p "Name eingeben: " name
done
```

**for-Schleife:**

Durchläuft eine Liste oder einen Zahlenbereich.

```bash
for zahl in {1..10}; do
    echo "$zahl"
done
```

**Endlosschleife:**

```bash
while true; do
    echo "Schleife läuft"
done
```

**Schleife vorzeitig beenden:**

```bash
break
```

### 6. Funktionen

Funktionen fassen wiederverwendbaren Code zusammen.

```bash
begruesse() {
    echo "Willkommen!"
}

begruesse
```

Die Funktion wird über ihren Namen aufgerufen.

**Funktion mit Parametern:**

```bash
zeige_info() {
    echo "Name: $1"
    echo "Beruf: $2"
}

zeige_info Paul Mechatroniker
```

| Parameter | Bedeutung |
|---|---|
| `$1` | Erstes Argument |
| `$2` | Zweites Argument |
| `$3` | Drittes Argument |
| `$@` | Alle
