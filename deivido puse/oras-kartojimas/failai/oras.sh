#!/usr/bin/env bash

#!/usr/bin/env bash

if [[ $# -ne 1 ]]; then
  # $0 – kaip skriptas buvo paleistas, pvz. ./oras.sh
  echo "Naudojimas: $0 TEMPERATURA" >&2
  exit 2
fi

if [[ $1 -lt 0 ]]; then
  echo "Šalta"
elif [[ $1 -le 15 ]]; then
  echo "Vėsu"
else
  echo "Šilta"
fi
