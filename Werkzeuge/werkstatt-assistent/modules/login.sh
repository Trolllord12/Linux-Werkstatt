#!/usr/bin/env bash

# ==========================================
# Linux-Werkstatt-Assistent
# Modul: Login und Benutzerprofil
# ==========================================

PROFIL_DATEI="$SCRIPT_DIR/daten/profil.conf"

PASSWORT_DATEI="$SCRIPT_DIR/daten/passwort.hash"

passwort_erstellen() {
    echo
    echo "===== Passwort festlegen ====="
    echo

    while true; do
        IFS= read -r -s -p "Neues Passwort: " passwort
        echo

        IFS= read -r -s -p "Passwort wiederholen: " passwort_wiederholung
        echo

        if [[ -z "$passwort" ]]; then
            echo "Das Passwort darf nicht leer sein."
            continue
        fi

        if [[ "$passwort" != "$passwort_wiederholung" ]]; then
            echo "Die Passwörter stimmen nicht überein."
            continue
        fi

        break
    done

    if passwort_speichern; then
        echo "Passwort wurde erfolgreich gespeichert."
    else
        echo "Fehler beim Speichern des Passworts."
        unset passwort passwort_wiederholung
        return 1
    fi

    unset passwort passwort_wiederholung
    return 0
}

profil_speichern() {
    mkdir -p "$(dirname "$PROFIL_DATEI")"

    {
        echo "Name=$benutzername"
        echo "Alter=$alter"
    } >"$PROFIL_DATEI"

    echo "Profil wurde gespeichert."
}

profil_laden() {
    if [[ ! -f "$PROFIL_DATEI" ]]; then
        echo "Noch kein Benutzerprofil vorhanden."
        profil_erstellen
        return $?
    fi

    benutzername=""
    alter=""

    while IFS='=' read -r schluessel wert; do
        case "$schluessel" in
            Name) benutzername="$wert" ;;
            Alter) alter="$wert" ;;
        esac
    done <"$PROFIL_DATEI"

    if [[ -z "$benutzername" || ! "$alter" =~ ^[0-9]+$ ]]; then
        echo "Das Benutzerprofil ist unvollständig oder ungültig."
        return 1
    fi

    echo
    echo "Willkommen zurück, $benutzername!"
    echo "Alter: $alter"
}

passwort_erstellen() {
    echo
    echo "===== Passwort festlegen ====="
    echo

    while true; do
        IFS= read -r -s -p "Neues Passwort: " passwort
        echo

        IFS= read -r -s -p "Passwort wiederholen: " passwort_wiederholung
        echo

        if [[ -z "$passwort" ]]; then
            echo "Das Passwort darf nicht leer sein."
            continue
        fi

        break
    done

    if passwort_speichern; then
        echo "Passwort wurde erfolgreich gespeichert."
    else
        echo "Fehler beim Speichern des Passworts."
        unset passwort passwort_wiederholung
        return 1
    fi

    unset passwort passwort_wiederholung
}

passwort_speichern() {
    local salt

    salt=$(openssl rand -hex 16) || return 1
    openssl passwd -6 -salt "$salt" -stdin <<<"$passwort" >"$PASSWORT_DATEI" || return 1
    chmod 600 "$PASSWORT_DATEI"
    echo "Passwort-Hash wurde gespeichert."
}

passwort_pruefen() {
    if [[ ! -f "$PASSWORT_DATEI" ]]; then
        echo "Es wurde noch kein Passwort eingerichtet."
        return 1
    fi

    local gespeicherter_hash
    local salt
    local berechneter_hash

    IFS= read -r gespeicherter_hash <"$PASSWORT_DATEI"

    salt=$(cut -d '$' -f3 <<<"$gespeicherter_hash")

    if [[ -z "$salt" ]]; then
        echo "Der gespeicherte Passwort-Hash ist ungültig."
        return 1
    fi

    while true; do
        echo
        IFS= read -r -s -p "Passwort: " passwort
        echo

        berechneter_hash=$(openssl passwd -6 -salt "$salt" -stdin <<<"$passwort")

        if [[ "$berechneter_hash" == "$gespeicherter_hash" ]]; then
            echo "Anmeldung erfolgreich."
            unset passwort
            return 0
        fi

        echo "Falsches Passwort. Bitte erneut versuchen."
    done
}

passwort_aendern() {
    echo
    echo "===== Passwort ändern ====="

    echo
    echo "Bitte bestätige zuerst dein bisheriges Passwort."

    if ! passwort_pruefen; then
        echo "Passwortänderung abgebrochen."
        return 1
    fi

    echo
    echo "Jetzt kannst du ein neues Passwort festlegen."

    passwort_erstellen
}

login_start() {
    echo
    echo "===== LINUX-WERKSTATT LOGIN ====="

    if [[ -f "$PROFIL_DATEI" && -f "$PASSWORT_DATEI" ]]; then

        if ! passwort_pruefen; then
            return 1
        fi

        if ! profil_laden; then
            return 1
        fi

    elif [[ ! -e "$PROFIL_DATEI" && ! -e "$PASSWORT_DATEI" ]]; then

        echo "Ersteinrichtung wird gestartet."

        if ! profil_erstellen; then
            return 1
        fi

        if ! passwort_erstellen; then
            return 1
        fi

        echo
        echo "Benutzerkonto erfolgreich eingerichtet."

    else

        echo "Fehler: Profil und Passwortdatei passen nicht zusammen."
        echo "Bitte überprüfe den Datenordner."
        return 1

    fi

    return 0
}
