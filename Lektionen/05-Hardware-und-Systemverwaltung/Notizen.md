# Lektion 05 – Hardware und Systeminformationen

## 05A – Linux Mint (PC)

### 1. Systeminformationen mit uname

Mit `uname` lassen sich Informationen über den Linux-Kernel und das laufende System anzeigen.

Wichtige Optionen:

- `uname -a`: Zeigt umfangreiche Systeminformationen.
- `uname -r`: Zeigt die Kernel-Version.
- `uname -v`: Zeigt die Kernel-Build-Version.
- `uname -m`: Zeigt die Prozessorarchitektur.

Die Architektur `x86_64` bezeichnet eine 64-Bit-Architektur der x86-Prozessorfamilie.

### 2. Hostname

Der Befehl `hostname` zeigt den Namen des Computers im Netzwerk an.

Der Hostname ist nicht mit dem Benutzernamen gleichzusetzen.

Mit `whoami` lässt sich dagegen der aktuell angemeldete Benutzer anzeigen.

### 3. CPU-Informationen

Mit `lscpu` lassen sich Informationen über den Prozessor anzeigen.

Dazu gehören:
- Prozessormodell
- Architektur
- Anzahl der CPUs und Kerne
- Threads pro Kern
- Taktfrequenzen

### 4. Arbeitsspeicher

Mit `free -h` wird der aktuelle RAM- und Swap-Verbrauch angezeigt.

Wichtige Werte:
- `total`: Gesamtspeicher
- `used`: Belegter Speicher
- `free`: Vollständig freier Speicher
- `buff/cache`: Speicher für Puffer und Cache
- `available`: Geschätzter verfügbarer RAM
- `Swap`: Auslagerungsspeicher

Die Option `-h` sorgt für menschenlesbare Größenangaben wie MiB und GiB.

### 5. Datenträger und Speicherplatz

Mit `df -h` lässt sich der belegte und verfügbare Speicherplatz der Dateisysteme anzeigen.

Mit `lsblk` werden Datenträger und deren Partitionen dargestellt.

Dabei werden unter anderem folgende Informationen angezeigt:
- Gerätename
- Größe
- Gerätetyp
- Partitionen
- Einhängepunkte (Mountpoints)

### 6. Hardwaregeräte

`lspci` zeigt Geräte am PCI- beziehungsweise PCIe-Bus an.

Beispiele:
- Grafikkarten
- Netzwerkcontroller
- USB-Controller

`lsusb` zeigt angeschlossene USB-Geräte an.

### 7. Systemübersicht mit inxi

Mit `inxi -Fz` lässt sich ein umfangreicher Systembericht erstellen.

Das Werkzeug fasst verschiedene Hardware- und Systeminformationen zusammen.

Der Parameter `-z` filtert bestimmte sensible Angaben.

---

## 05B – Termux (Android)

### 1. Linux-Kernel unter Android

Android verwendet einen Linux-Kernel. Deshalb funktionieren grundlegende Linux-Befehle wie `uname` auch unter Termux.

Bei der Abfrage `uname -a` wurde folgende Ausgabe ermittelt:

- Kernel: Linux
- Hostname: localhost
- Kernel-Version: 6.1.162
- Architektur: aarch64
- Betriebssystemumgebung: Android

Die Architektur `aarch64` bezeichnet eine 64-Bit-ARM-Architektur.

### 2. Android-Systemeigenschaften mit getprop

Android stellt mit `getprop` einen eigenen Befehl zum Auslesen von Systemeigenschaften bereit.

Auf dem Nothing Phone wurden folgende Informationen ermittelt:

| Eigenschaft | Ergebnis |
|---|---|
| Hersteller | Nothing |
| Modellkennung | A001T |
| Android-Version | 16 |

Die Modellkennung A001T gehört zum Nothing Phone (3a) Lite.

### 3. CPU-Informationen unter Termux

Mit `cat /proc/cpuinfo` lassen sich CPU-Informationen aus dem proc-Dateisystem auslesen.

Mit `lscpu` erhält man eine übersichtlichere Darstellung.

Auf dem untersuchten Smartphone wurden folgende CPU-Kerne erkannt:

| Kerntyp | Anzahl | Maximale Taktfrequenz |
|---|---:|---:|
| ARM Cortex-A78 | 4 | 2,5 GHz |
| ARM Cortex-A55 | 4 | 2,0 GHz |

Das Smartphone verwendet eine Kombination aus leistungsstärkeren und energiesparenden CPU-Kernen.

Diese Bauweise wird als Big-Little-Architektur bezeichnet.

Die leistungsstärkeren Kerne übernehmen anspruchsvollere Aufgaben. Die energiesparenden Kerne können weniger rechenintensive Aufgaben übernehmen.

### 4. Arbeitsspeicher unter Termux

Mit `free -h` wurden folgende Werte angezeigt:

| Speicherwert | Ergebnis |
|---|---:|
| RAM gesamt | 7,2 GiB |
| RAM belegt | 4,7 GiB |
| RAM frei | 513 MiB |
| RAM verfügbar | 2,4 GiB |
| Swap gesamt | 8,0 GiB |
| Swap belegt | 3,8 GiB |
| Swap frei | 4,2 GiB |

Die Werte zeigen die Speicheransicht, die Termux unter Android erhält.

Sie müssen nicht exakt der gesamten physischen RAM-Ausstattung des Smartphones entsprechen.

### 5. Speicherplatz unter Termux

Mit folgendem Befehl wurde der Speicherplatz des Termux-Dateisystems untersucht:

`df -h "$PREFIX"`

Ergebnis:

| Speicherwert | Ergebnis |
|---|---:|
| Gesamt | 108 GB |
| Belegt | 73 GB |
| Verfügbar | 34 GB |
| Auslastung | 69 % |

Das angezeigte Dateisystem wird von Termux verwendet. Der Speicher ist nicht ausschließlich für Termux reserviert.

### 6. Einschränkungen unter Android

Termux läuft normalerweise ohne Root-Rechte in einer eigenen App-Umgebung.

Android schränkt den Zugriff auf bestimmte Systembereiche und Hardware-Schnittstellen ein.

Während der praktischen Untersuchung wurden folgende Ergebnisse festgestellt:

| Befehl | Ergebnis |
|---|---|
| `uname` | Funktioniert |
| `hostname` | Funktioniert |
| `getprop` | Funktioniert |
| `cat /proc/cpuinfo` | Funktioniert |
| `lscpu` | Funktioniert |
| `free` | Funktioniert |
| `df` | Funktioniert |
| `lsblk` | Nicht verfügbar |
| `lspci` | Zugriff verweigert |
| `lsusb` | Zugriff verweigert |
| `inxi` | Nicht installiert |

Bei `lspci` wurde der Zugriff auf `/sys/bus/pci/devices/` verweigert.

Auch `lsusb` lieferte `Permission denied`.

Das bedeutet nicht, dass die entsprechenden Hardwaregeräte nicht vorhanden sind. Vielmehr fehlen Termux die notwendigen Zugriffsrechte.

---

## Wichtige Erkenntnisse

### Unterschiede zwischen Linux Mint und Android

Linux Mint bietet mit den entsprechenden Benutzer- und Administratorrechten weitreichenden Zugriff auf Hardware- und Systeminformationen.

Termux ist dagegen eine Android-App und unterliegt den Sicherheitsbeschränkungen des Android-Systems.

Daraus ergeben sich folgende Unterschiede:

- Nicht jeder Linux-Befehl ist unter Termux verfügbar.
- Manche Befehle funktionieren, liefern aber nur eingeschränkte Informationen.
- Bestimmte Hardware-Schnittstellen sind ohne Root-Rechte nicht zugänglich.
- Fehlende Berechtigungen bedeuten nicht automatisch, dass Hardware nicht vorhanden ist.

### Befehlsoptionen

Linux-Befehle besitzen häufig kurze und lange Optionen.

Beispielsweise:

- `-a` entspricht bei vielen Befehlen `--all`.
- `-h` steht häufig für `--human-readable`.
- `-l` steht häufig für `--long`.

Diese Bedeutungen sind jedoch nicht universell. Die tatsächliche Funktion einer Option hängt vom jeweiligen Befehl ab.

Mit `man` und `--help` lassen sich die verfügbaren Optionen nachschlagen.

### Fazit

In Lektion 05 wurde gelernt, wie man unter Linux Mint und Android System- und Hardwareinformationen ermittelt.

Dabei wurde deutlich, dass Android zwar auf einem Linux-Kernel basiert, aber durch seine Sicherheitsarchitektur einen anderen Zugriff auf Hardware und Systembereiche ermöglicht als ein klassisches Linux-Desktop-System.
