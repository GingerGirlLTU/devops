#!/usr/bin/env bash

if (($# == 0)); then
    echo "Naudojimas: pateik bent vieną prekę" >&2
    exit 2
fi

for preke in "$@"; do
    echo "Prekė: $preke"
done
