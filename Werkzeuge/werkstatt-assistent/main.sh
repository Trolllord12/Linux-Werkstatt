#!/bin/bash

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/modules/login.sh"

if [[ "${1:-}" == "--menu" && "${WERKSTATT_AUTHENTICATED:-}" == "1" ]]; then
    if ! profil_laden; then
        echo "Benutzerprofil konnte nicht geladen werden."
        exit 1
    fi
else
    if ! login_start; then
        echo "Anmeldung fehlgeschlagen oder Einrichtung abgebrochen."
        exit 1
    fi
fi

VERSION="0.1"

hauptmenue() {
    clear

    echo "======================================"
    echo "       LINUX-WERKSTATT"
    echo "       Persönlicher Assistent"
    echo "======================================"
    echo
    echo "Willkommen zurück, $benutzername!"
    echo "Alter: $alter"
    echo
    echo "Version: $VERSION"
    echo
    echo "1) Dashbord"
    echo "2) To-do-Liste"
    echo "3) Cheatsheet"
    echo "4) Projektverwaltung"
    echo "5) Schnellzugriff"
    echo "6) Einstellungen"
    echo
    echo "0) Beenden"
    echo
}

while true; do
    hauptmenue

    read -p "Auswahl: " auswahl

    case "$auswahl" in
        1) echo "Dashbord - noch nicht verfügbar" ;;
        2) echo "To-do-Liste - noch nicht verfügbar" ;;
        3) echo "Cheatsheet - noch nicht verfügbar" ;;
        4) echo "Projektverwaltung - noch nicht verfügbar" ;;
        5) echo "Schnellzugriffe - noch nicht verfügbar" ;;
        6)
            passwort_aendern
            ;;
        0)
            echo "Linux-Werkstatt wird beendet."
            exit 0
            ;;
        *)
            echo "Ungültige Auswahl!"
            ;;
    esac

    read -p "Weiter mit Enter ..."
done
