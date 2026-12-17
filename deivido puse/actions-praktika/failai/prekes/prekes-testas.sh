#!/usr/bin/env bash

#. ./prekes.sh | exit 1

#echo "Testas: $?"
S=./prekes.sh
PASS=0
FAIL=0


# 1. Dvi prekės: visas tekstas ir kodas 0
OUT=$("$S" Duona Batonas 2>/dev/null)
KODAS=$?

if [[ "$OUT" = $'Prekė: Duona\nPrekė: Batonas' ]]; then
  echo "✅ Dvi prekės"
  PASS=$((PASS + 1))
else
  echo "❌ Dvi prekės (kodas: $KODAS): $OUT"
  FAIL=$((FAIL + 1))
fi



# 2. Be argumento: stdout tuščias, kodas 2
OUT=$("$S" 2>/dev/null)
KODAS=$?

if [[ -z "$OUT" ]]; then
  echo "✅ Be argumento veikia"
  PASS=$((PASS + 1))
else
  echo "❌ Be argumento neveikia (kodas: $KODAS): $OUT"
  FAIL=$((FAIL + 1))
fi

# 3. Be argumento: instrukcija stderr sraute
KLAIDA=$("$S" 2>&1 >/dev/null)
KODAS=$?

if [[ "$KLAIDA" == 'Naudojimas: pateik bent vieną prekę' ]]; then
  echo "✅ Instrukcija stderr sraute"
  PASS=$((PASS + 1))
else
  echo "❌ Instrukcija (kodas: $KODAS): $KLAIDA"
  FAIL=$((FAIL + 1))
fi


echo "Išlaikyta testu: $PASS / $((PASS + FAIL))"


if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
