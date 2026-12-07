# Linux-Werkstatt – Kursplan

## Kursregeln

* Der Kurs folgt einer festen Reihenfolge.
* Die Reihenfolge der Lektionen wird nicht spontan geändert.
* Neue Themen werden nur ergänzt, wenn sie sinnvoll in den Kurs passen.
* Jede Lektion wird vollständig abgeschlossen, bevor die nächste beginnt.
* Jede Lektion besteht aus:

  1. Theorie
  2. Praxis
  3. Prüfung
  4. Cheatsheet.md Notizen.md README.md Übungen.md im entsprechenden Verzeichnis unter Linuxwerksatt/Lektionen ergänzen aktualisieren
  5. Git (`git add` → `git commit` → `git push`)
  6. Teil B (Handy / Termux)

---

# Inhaltsverzeichnis

| Lektion | Thema                                    |     Status    |
| ------: | ---------------------------------------- | :-----------: |
|       1 | Grundlagen                               | Abgeschlossen |
|       2 | Dateirechte, Berechtigungen & Dateitypen | Abgeschlossen |
|       3 | Prozesse                                 | Abgeschlossen |
|       4 | Paketverwaltung                          | Abgeschlossen |
|       5 | Hardware & Systeminformationen           | Abgeschlossen |
|       6 | Bash-Skripte                             |     Offen     |
|       7 | Git                                      |     Offen     |
|       8 | Praxisprojekte                           |     Offen     |

---

# Lektion 1 – Grundlagen

**Status:** Abgeschlossen

## Behandelte Themen

* Terminal und Verzeichnisstruktur
* `pwd`
* `ls`
* `ls -la`
* `cd`
* `mkdir`
* `touch`
* `cp`
* `mv`
* `rm`
* `rmdir`
* `cat`
* `less`
* `head`
* `tail`
* `wc`
* `echo`
* Pipes (`|`)
* Umleitungen (`>` und `>>`)

---

# Lektion 2 – Dateirechte, Berechtigungen & Dateitypen

**Status:** Abgeschlossen

## Themen

### Dateirechte und Berechtigungen

* Benutzer und Gruppen
* Dateibesitzer
* `chmod`
* `chown`
* `chgrp`
* Symbolische Rechte (`rwx`)
* Numerische Rechte (`755`, `644` usw.)
* Ausführbare Dateien

### Dateitypen und Dateiformate

* Warum Linux keine Dateiendungen benötigt
* Den Dateityp mit `file` bestimmen
* `.txt`
* `.md`
* `.log`
* `.conf`
* `.sh`
* `.json`
* `.yaml` / `.yml`
* `.xml`
* `.csv`
* `.db`
* `.m3u`
* `.zip`
* `.tar.gz`

---

# Lektion 3 – Prozesse

**Status:** Abgeschlossen

## Themen

* Prozesse verstehen
* `ps`
* `top`
* `htop`
* `kill`
* `killall`
* Hintergrundprozesse
* Prozess-IDs (PID)

---

# Lektion 4 – Paketverwaltung

**Status:** Abgeschlossen

## Themen

* Paketquellen
* `apt update`
* `apt upgrade`
* Pakete installieren
* Pakete entfernen
* `apt autoremove`
* Pakete suchen

---

# Lektion 5 – Hardware & Systeminformationen

**Status:** Abgeschlossen

## Themen

* `uname`
* `hostname`
* `lscpu`
* `free`
* `df`
* `lsblk`
* `lspci`
* `lsusb`
* `inxi`
* Hardware analysieren

---

# Lektion 6 – Bash-Skripte

**Status:** Offen

## Themen

* Skripte erstellen
* Variablen
* Bedingungen (`if`)
* Schleifen (`for`, `while`)
* Funktionen
* Parameter
* Skripte ausführbar machen
* Praxisprojekt: Begrüßungs Skrip für Linux-Werksatt erstellen

---

# Lektion 7 – Git

**Status:** Offen

## Themen

* Repository
* `git status`
* `git add`
* `git commit`
* `git push`
* `git pull`
* Branches
* Merge
* Merge-Konflikte lösen

---

# Lektion 8 – Praxisprojekte

**Status:** Offen

## Themen

* Bash und Git kombinieren
* Eigene Werkzeuge entwickeln
* Mehrere kleine Praxisprojekte
* Abschlussprojekt
