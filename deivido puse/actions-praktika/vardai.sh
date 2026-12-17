#!/bin/bash

if [ "$#" -lt 1 ]; then 
  echo "Naudojimas: pateik bent viena varda" >&2
  exit 2
fi 


 
for vardas in "$@"; do
  echo "Labas, $vardas"
done
