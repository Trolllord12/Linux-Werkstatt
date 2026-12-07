# Linux-Werkstatt – Persönlicher Terminal-Assistent
## Projekt-TODO

**Projektstatus:** 🟢 Geplant  
**Projektart:** Großes Praxisprojekt  
**Sprache:** Bash  
**Plattform:** Linux Mint  
**Speicherort:** `Werkzeuge/werkstatt-assistent/`

---

## Statussystem

| Symbol | Bedeutung |
|---|---|
| 🟡 | In Prüfung |
| 🟢 | Geplant |
| 🔵 | In Arbeit |
| ✅ | Fertig |
| ❌ | Verworfen |

---

# 1. Anmeldung und Benutzerprofil

- [ ] Begrüßungssystem erstellen
- [ ] Beim ersten Start Passwort festlegen
- [ ] Passwort sicher als Hash speichern
- [ ] Passwort bei neuen Terminal-Sitzungen abfragen
- [ ] Anmeldung innerhalb einer Terminal-Sitzung nur einmal verlangen
- [ ] Name abfragen und speichern
- [ ] Alter abfragen und speichern
- [ ] Persönliche Begrüßung anzeigen
- [ ] Eingaben validieren
- [ ] Abbruch und Fehlerbehandlung integrieren

# 2. Dashboard und Kursfortschritt

- [ ] Aktuelle Lektion aus `KURSPLAN` ermitteln
- [ ] Abgeschlossene Lektionen erkennen
- [ ] Gesamtfortschritt des Kurses berechnen
- [ ] Fortschritt der aktuellen Lektion anzeigen
- [ ] Aktuelles Thema anzeigen
- [ ] Aktuelles Praxisprojekt aus `TODO` ermitteln
- [ ] Projektstatus anzeigen
- [ ] Offene und abgeschlossene Aufgaben unterscheiden
- [ ] Übersicht übersichtlich im Terminal darstellen

# 3. Interaktives Hauptmenü

- [ ] Eigenes Terminal-Menü erstellen
- [ ] Alle Module integrieren
- [ ] Menüpunkte nummerieren
- [ ] Benutzereingaben verarbeiten
- [ ] Ungültige Eingaben abfangen
- [ ] Zum Hauptmenü zurückkehren können
- [ ] Programm sauber beenden können

# 4. Persönliche To-do-Liste

- [ ] Neue Aufgaben hinzufügen
- [ ] Aufgaben anzeigen
- [ ] Aufgaben als erledigt markieren
- [ ] Aufgaben bearbeiten
- [ ] Aufgaben löschen
- [ ] Aufgaben dauerhaft speichern
- [ ] Aufgaben nach Kategorien sortieren
- [ ] Aufgaben nach Projekten sortieren
- [ ] Erledigte Aufgaben anzeigen
- [ ] Offene Aufgaben anzeigen

# 5. Automatisches Cheatsheet

- [ ] Bestehende Cheatsheets der Linux-Werkstatt einlesen
- [ ] Befehle und Erklärungen hinzufügen
- [ ] Eigene Befehle speichern
- [ ] Kategorien erstellen
- [ ] Nach Befehlen suchen
- [ ] Befehle nach Kategorien filtern
- [ ] Cheatsheets automatisch zusammenstellen
- [ ] Markdown-Dateien exportieren
- [ ] Vorhandene Cheatsheets aktualisieren können

# 6. Projektverwaltung

- [ ] Neue Projektordner erstellen
- [ ] Vorgefertigte Projektstrukturen anlegen
- [ ] Projektordner anzeigen
- [ ] Projekte auswählen
- [ ] Projektinformationen speichern
- [ ] Projektstatus verwalten
- [ ] Projektordner öffnen

# 7. Passwortwerkzeug

- [ ] Zufällige Passwörter generieren
- [ ] Passwortlänge festlegen
- [ ] Zeichengruppen auswählen
- [ ] Groß- und Kleinbuchstaben berücksichtigen
- [ ] Zahlen und Sonderzeichen berücksichtigen
- [ ] Passwort sicher ausgeben
- [ ] Passwort in die Zwischenablage kopieren können

# 8. Persönliche Schnellzugriffe

- [ ] Eigene Ordner hinzufügen
- [ ] Eigene Bezeichnungen vergeben
- [ ] Schnellzugriffe umbenennen
- [ ] Schnellzugriffe entfernen
- [ ] Gespeicherte Ordner direkt im Dateimanager öffnen
- [ ] Direkt im Terminal in einen Ordner wechseln
- [ ] Eigene Shell-Kurzbefehle erstellen
- [ ] Prüfen, ob gespeicherte Pfade existieren
- [ ] Schnellzugriffe dauerhaft speichern

# 9. Einstellungen und Konfiguration

- [ ] Persönliche Einstellungen speichern
- [ ] Name und Benutzerdaten bearbeiten
- [ ] Konfigurationsdateien erstellen
- [ ] Module aktivieren und deaktivieren
- [ ] Einstellungen sichern
- [ ] Einstellungen wiederherstellen
- [ ] Daten und Konfigurationen getrennt speichern

# 10. Automatischer Start

- [ ] Automatischen Start beim Wechsel in das Linux-Werkstatt-Verzeichnis einrichten
- [ ] Erkennen, ob das Begrüßungssystem bereits in der aktuellen Sitzung gestartet wurde
- [ ] Anmeldung bei neuen Terminal-Sitzungen erneut verlangen
- [ ] Verhalten beim Verlassen und erneuten Betreten des Verzeichnisses testen
- [ ] Automatischen Start deaktivieren können

# 11. Technischer Aufbau

- [ ] Modulare Bash-Struktur erstellen
- [ ] Zentrales Hauptskript erstellen
- [ ] Einzelne Module voneinander trennen
- [ ] Gemeinsame Funktionen auslagern
- [ ] Konfigurationsdateien erstellen
- [ ] Datenspeicherung organisieren
- [ ] Fehlerbehandlung integrieren
- [ ] Berechtigungen und Dateizugriffe berücksichtigen
- [ ] Code einheitlich formatieren
- [ ] Kommentare und Dokumentation ergänzen

# 12. Tests und Abschluss

- [ ] Jedes Modul einzeln testen
- [ ] Zusammenspiel aller Module testen
- [ ] Fehlerhafte Eingaben testen
- [ ] Verhalten bei fehlenden Dateien testen
- [ ] Verhalten bei ungültigen Pfaden testen
- [ ] Sicherheit der Passwortspeicherung prüfen
- [ ] Vollständige Dokumentation erstellen
- [ ] README.md erstellen
- [ ] Cheatsheet erstellen
- [ ] Git-Repository aktualisieren
- [ ] Projektabschluss dokumentieren

---

# Technische Entscheidungen

Hier halten wir wichtige Entscheidungen während der Entwicklung fest.

| Bereich | Entscheidung |
|---|---|
| Programmiersprache | Bash |
| Betriebssystem | Linux Mint |
| Projektstruktur | Modular |
| Hauptmenü | Terminal |
| Konfiguration | Separate Dateien |
| Datenspeicherung | Dauerhafte lokale Dateien |
| Passwortspeicherung | Hash statt Klartext |
| Versionsverwaltung | Git |

Weitere Entscheidungen werden während der Entwicklung ergänzt.

---

# Spätere Erweiterungen

Noch nicht Bestandteil der ersten Projektversion:

- [ ] Eigene Shell-Prompts integrieren
- [ ] Weitere Linux-Werkzeuge einbinden
- [ ] Systeminformationen anzeigen
- [ ] Systemberichte erstellen
- [ ] Backup-Funktion integrieren
- [ ] Eigene Module nachrüsten können
- [ ] Unterstützung für Termux prüfen

---

# Projektziel

Ein persönlicher, modularer Terminal-Assistent für die Linux-Werkstatt.

Das Programm soll die Verwaltung der Linux-Werkstatt vereinfachen, den Lernfortschritt sichtbar machen, persönliche Aufgaben organisieren und häufig benötigte Werkzeuge zentral bereitstellen.

Das Projekt wird schrittweise entwickelt. Jedes Modul wird einzeln erstellt, getestet, dokumentiert und anschließend in das Hauptprogramm integriert.

**Grundsatz: Funktionierende Einzelmodule vor einem großen Gesamtsystem.**
