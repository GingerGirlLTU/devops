#!/usr/bin/env bash
KLAIDA=0

GAUTA=$(./oras.sh 15)
if [[ "$GAUTA" == "Vėsu" ]]; then
  echo "✅ 15: $GAUTA"
else
  echo "❌ 15: laukta Vėsu, gauta $GAUTA"
  KLAIDA=$((KLAIDA + 1))
fi

GAUTA=$(./oras.sh 16)
if [[ "$GAUTA" == "Šilta" ]]; then
  echo "✅ 16: $GAUTA"
else
  echo "❌ 16: laukta Šilta, gauta $GAUTA"
  KLAIDA=$((KLAIDA + 1))
fi

KODAS=0
./oras.sh 2>/dev/null || KODAS=$?
if [[ $KODAS -eq 2 ]]; then
  echo "✅ Be argumento: kodas 2"
else
  echo "❌ Be argumento: laukta 2, gauta $KODAS"
  KLAIDA=$((KLAIDA + 1))
fi

if [[ $KLAIDA -eq 0 ]]; then
  echo "Ribų patikros pavyko"
fi
[[ $KLAIDA -eq 0 ]]
