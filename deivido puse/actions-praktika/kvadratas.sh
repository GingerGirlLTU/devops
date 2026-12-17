#!/bin/bash 

if [ "$#" -lt 1 ]; then
  echo "Naudojimas: pateik viena skaičiu" >&2
  exit 2
fi

for sk in "$@"; do 
  if ! [[ "$sk" =~ ^[0-9]+$ ]]; then
    echo "Klaida: $sk nėra skaičius" >&2  
    exit 3
  fi 
  echo "$sk² = $((sk * sk))"
done

