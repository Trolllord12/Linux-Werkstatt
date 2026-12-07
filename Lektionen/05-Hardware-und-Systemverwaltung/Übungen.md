# Lektion 05 – Übungen: Hardware und Systeminformationen

## 05A – Linux Mint (PC)

### Übung 1 – Systeminformationen

1. Ermittle die vollständigen Kernel- und Systeminformationen.
2. Ermittle ausschließlich die Kernel-Version.
3. Ermittle die Prozessorarchitektur.
4. Ermittle den Hostnamen.

Verwendete Befehle:

- `uname -a`
- `uname -r`
- `uname -m`
- `hostname`

### Übung 2 – CPU untersuchen

1. Ermittle das genaue Prozessormodell.
2. Ermittle die Anzahl der CPU-Kerne.
3. Finde die Prozessorarchitektur heraus.

Verwendeter Befehl:

- `lscpu`

### Übung 3 – Arbeitsspeicher analysieren

1. Zeige den gesamten RAM-Verbrauch an.
2. Ermittle den verfügbaren Arbeitsspeicher.
3. Ermittle die Größe und Auslastung des Swap-Speichers.

Verwendeter Befehl:

- `free -h`

### Übung 4 – Datenträger untersuchen

1. Ermittle den belegten Speicherplatz deiner Dateisysteme.
2. Ermittle alle vorhandenen Festplatten und SSDs.
3. Untersuche die Partitionen und deren Einhängepunkte.

Verwendete Befehle:

- `df -h`
- `lsblk`

### Übung 5 – Hardwaregeräte identifizieren

1. Liste alle erkennbaren PCI-Geräte auf.
2. Liste alle angeschlossenen USB-Geräte auf.
3. Identifiziere deine Grafikkarte und weitere relevante Hardware.

Verwendete Befehle:

- `lspci`
- `lsusb`

### Übung 6 – Systembericht erstellen

1. Erstelle eine vollständige Systemübersicht.
2. Filtere sensible Informationen.
3. Speichere den Bericht in einer Textdatei.
4. Öffne und überprüfe den Bericht.

Beispiel:

```bash
inxi -Fz > ~/systembericht.txt
less ~/systembericht.txt
```

---

## 05B – Termux (Android)

### Übung 1 – Android-Systeminformationen

1. Ermittle die Kernel-Informationen.
2. Ermittle die Prozessorarchitektur.
3. Ermittle den Hostnamen.
4. Ermittle Hersteller, Modellkennung und Android-Version.

Verwendete Befehle:

```bash
uname -a
uname -m
hostname
getprop ro.product.manufacturer
getprop ro.product.model
getprop ro.build.version.release
```

### Übung 2 – CPU untersuchen

1. Ermittle die CPU-Informationen.
2. Ermittle die Anzahl der erkennbaren CPU-Kerne.
3. Identifiziere die verschiedenen Kerntypen.
4. Ermittle die angezeigten maximalen Taktfrequenzen.

Verwendete Befehle:

```bash
cat /proc/cpuinfo
lscpu
```

### Übung 3 – Speicher analysieren

1. Ermittle den RAM-Verbrauch.
2. Ermittle den verfügbaren Arbeitsspeicher.
3. Ermittle die Swap-Auslastung.
4. Ermittle den Speicherplatz des Termux-Dateisystems.

Verwendete Befehle:

```bash
free -h
df -h "$PREFIX"
```

### Übung 4 – Befehlsverfügbarkeit prüfen

1. Prüfe, ob `lscpu` installiert ist.
2. Prüfe, ob `free` verfügbar ist.
3. Prüfe, ob `lsblk` verfügbar ist.
4. Prüfe, ob `lspci`, `lsusb` und `inxi` verfügbar sind.
5. Erkläre den Unterschied zwischen einem fehlenden Befehl und einer fehlenden Berechtigung.

Verwendeter Befehl:

```bash
command -v befehl
```

### Übung 5 – Android-Beschränkungen verstehen

1. Versuche, PCI-Geräte mit `lspci` aufzulisten.
2. Versuche, USB-Geräte mit `lsusb` aufzulisten.
3. Untersuche die Fehlermeldungen.
4. Erkläre, weshalb Android den Zugriff einschränkt.

---

## Verständnisfragen

1. Was ist der Unterschied zwischen `free` und `df`?
2. Was ist der Unterschied zwischen `lsblk` und `lspci`?
3. Was bedeutet `aarch64`?
4. Was ist der Unterschied zwischen RAM und Swap?
5. Was bedeutet die Option `-h`?
6. Warum kann Termux nicht auf alle Hardwareinformationen zugreifen?
7. Warum benötigt `pkg install` normalerweise kein `sudo`?
8. Was ist der Unterschied zwischen `uname -r` und `uname -m`?

## Abschluss

- [ ] Übungen unter Linux Mint durchgeführt
- [ ] Übungen unter Termux durchgeführt
- [ ] Verständnisfragen beantwortet
- [ ] Lektion 05 abgeschlossen
