#!/bin/bash

read -p "Möchtest du das Skript starten? (ja/nein): " antwort

if [[ "$antwort" == "ja" ]]; then
    echo "Skript wird ausgeführt."
    exit 0
else
    echo "Skript wurde abgebrochen."
    exit 1
fi

echo "Diese Zeile sollte nie erscheinen."
