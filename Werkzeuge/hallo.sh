#!/bin/bash


echo "================================"
echo "        Linux-Werkstatt	      "
echo "================================"

name=""
alter=""
beruf=""
system=""

while [ -z "$name" ]; do
read -p "Bitte geben sie ihren Namen ein: " name
done

while true; do
read  -p "Nennen sie ihr Alter: " alter

if [[ ! "$alter" =~ ^[0-9]+$ ]]; then
echo "Ungültige Eingabe! Bitte nur Zahlen eingeben."
elif (( alter < 1 || alter > 120 )); then
echo "Bitte geben sie ein alter zwischen 1 und 120 ein."
else
break 
fi
done

while [ -z "$beruf" ]; do
read -p "Nennen sie ihren Beruf: " beruf
done

while [ -z "$system" ]; do
read -p "Welches Betiebssystem nutzen sie? " system
done




zeige_info() {
echo "Name: $1"
echo "Alter: $2"
echo "Beruf: $3"
echo "Betriebssystem: $4"
}
zeige_info "$name" "$alter" "$beruf" "$system"


