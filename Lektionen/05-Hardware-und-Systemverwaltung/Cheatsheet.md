# Lektion 05 – Hardware und Systeminformationen

## 05A – Linux Mint (PC)

### Systeminformationen

| Befehl | Funktion |
|---|---|
| `uname` | Zeigt den Kernel-Namen an |
| `uname -a` | Zeigt umfangreiche Kernel- und Systeminformationen |
| `uname -r` | Zeigt die Kernel-Version |
| `uname -v` | Zeigt die Kernel-Build-Version |
| `uname -m` | Zeigt die Prozessorarchitektur |
| `hostname` | Zeigt den Hostnamen des Computers |
| `whoami` | Zeigt den aktuell angemeldeten Benutzer |

### CPU und Arbeitsspeicher

| Befehl | Funktion |
|---|---|
| `lscpu` | Zeigt Informationen über den Prozessor |
| `free` | Zeigt RAM- und Swap-Verbrauch |
| `free -h` | Zeigt Speicherwerte in menschenlesbaren Einheiten |

### Datenträger und Speicherplatz

| Befehl | Funktion |
|---|---|
| `df -h` | Zeigt belegten und verfügbaren Speicherplatz der Dateisysteme |
| `lsblk` | Zeigt Festplatten, SSDs, Partitionen und Einhängepunkte |

### Hardwaregeräte

| Befehl | Funktion |
|---|---|
| `lspci` | Zeigt Geräte am PCI-/PCIe-Bus |
| `lsusb` | Zeigt angeschlossene USB-Geräte |

### Zusammenfassende Systeminformationen

| Befehl | Funktion |
|---|---|
| `inxi -F` | Erstellt eine ausführliche Systemübersicht |
| `inxi -Fz` | Erstellt eine Systemübersicht und filtert bestimmte sensible Angaben |

---

## 05B – Termux (Android)

### Systeminformationen

| Befehl | Funktion |
|---|---|
| `uname -a` | Zeigt Kernel- und Systeminformationen |
| `uname -m` | Zeigt die Prozessorarchitektur |
| `hostname` | Zeigt den Hostnamen |
| `getprop` | Zeigt Android-Systemeigenschaften |
| `getprop ro.product.manufacturer` | Zeigt den Gerätehersteller |
| `getprop ro.product.model` | Zeigt die Modellkennung des Geräts |
| `getprop ro.build.version.release` | Zeigt die Android-Version |
| `getprop ro.build.version.sdk` | Zeigt die Android-API-Version |
| `cat /proc/cpuinfo` | Zeigt verfügbare CPU-Informationen |
| `lscpu` | Zeigt eine Übersicht der CPU-Informationen |

### Speicherinformationen

| Befehl | Funktion |
|---|---|
| `free -h` | Zeigt RAM- und Swap-Verbrauch |
| `df -h` | Zeigt Speicherplatz der Dateisysteme |
| `df -h "$PREFIX"` | Zeigt den Speicherplatz des Termux-Dateisystems |

### Verfügbarkeit von Befehlen prüfen

| Befehl | Funktion |
|---|---|
| `command -v befehl` | Prüft, ob ein Befehl verfügbar ist und zeigt seinen Pfad |
| `pkg install paketname` | Installiert ein Paket in Termux |

Beispiel:

```bash
command -v lscpu
```

### Eingeschränkte Hardwareabfragen

| Befehl | Besonderheit |
|---|---|
| `lsblk` | Auf dem untersuchten Gerät nicht verfügbar |
| `lspci` | Zugriff auf PCI-Geräte durch Android eingeschränkt |
| `lsusb` | Zugriff durch Android eingeschränkt |
| `inxi -Fz` | Nicht vorinstalliert; kann gegebenenfalls nachinstalliert werden |

---

## Wichtige Grundlagen

### Prozessorarchitekturen

| Bezeichnung | Bedeutung |
|---|---|
| `x86_64` | 64-Bit-Architektur der x86-Familie |
| `aarch64` | 64-Bit-ARM-Architektur |

### Speicherarten

- **RAM:** Arbeitsspeicher für aktuell laufende Programme und Prozesse.
- **Swap:** Auslagerungsspeicher als Ergänzung zum RAM.
- **Datenspeicher:** Dauerhafter Speicherplatz auf SSDs, HDDs und anderen Datenträgern.

### Häufige Optionen

| Option | Häufige Bedeutung |
|---|---|
| `-a` | All – alle |
| `-l` | Long – ausführliche Darstellung |
| `-h` | Human-readable – menschenlesbare Größenangaben |
| `-r` | Reverse – umgekehrte Reihenfolge |
| `-R` | Recursive – rekursiv |

**Wichtig:** Optionen haben nicht bei jedem Linux-Befehl dieselbe Bedeutung. Die genaue Funktion muss bei Bedarf in der Dokumentation des jeweiligen Befehls geprüft werden.

### Hilfe und Dokumentation

```bash
man befehl
```

Öffnet das Handbuch eines Befehls.

```bash
befehl --help
```

Zeigt die verfügbaren Optionen und eine kurze Hilfe an, sofern der Befehl diese Schreibweise unterstützt.

---

## Wichtige Unterschiede zwischen Linux Mint und Termux

- Linux Mint bietet weitreichenden Zugriff auf die Hardware und Systeminformationen des PCs.
- Termux läuft in einer abgeschotteten Android-App-Umgebung.
- Android beschränkt den Zugriff auf bestimmte Systembereiche und Hardware-Schnittstellen.
- Nicht jeder Linux-Befehl ist unter Termux verfügbar.
- Fehlende Berechtigungen bedeuten nicht automatisch, dass die entsprechende Hardware nicht vorhanden ist.
- Termux verwendet `pkg` als komfortable Paketverwaltung. Installationen innerhalb der Termux-Umgebung benötigen normalerweise kein `sudo`.

## Merksätze

- `uname` = Kernel- und Systeminformationen
- `hostname` = Rechnername
- `lscpu` = Prozessorinformationen
- `free` = Arbeitsspeicher
- `df` = Speicherplatz der Dateisysteme
- `lsblk` = Datenträger und Partitionen
- `lspci` = PCI-Geräte
- `lsusb` = USB-Geräte
- `inxi` = Zusammenfassender Systembericht
- `getprop` = Android-Systemeigenschaften
