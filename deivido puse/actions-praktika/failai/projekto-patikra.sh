#!/usr/bin/env bash
# $1 – aplankas, $2 – pirmas failas, $3 – antras failas

if [ "$#" -ne 3 ]; then
  echo "Naudojimas: ./projekto-patikra.sh <aplankas> <failas1> <failas2>" >&2
  exit 1
fi

if [ -d "$1" ] && [ -f "$1/$2" ] && [ -f "$1/$3" ]; then
  echo "Projektas paruoštas"
  exit 0
else
  echo "Trūksta projekto aplanko arba failų"
  exit 1
fi
