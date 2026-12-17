#!/usr/bin/env bash
# $1 – failo kelias

if [ -f "$1" ]; then
  echo "Failas yra"
  exit 0
else
  echo "Failo nėra"
  exit 1
fi
