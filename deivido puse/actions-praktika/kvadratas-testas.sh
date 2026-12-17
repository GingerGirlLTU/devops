#!/usr/bin/env bash

S=./kvadratas.sh
PASS=0
FAIL=0

# 1. Du skaičiai
OUT=$("$S" 2 5 2>/dev/null)
KODAS=$?

if [ "$OUT" == $'2² = 4\n5² = 25' ] && [ "$KODAS" -eq 0 ]; then
  echo "✅ Du skaičiai"
  PASS=$((PASS + 1))
else
  echo "❌ Du skaičiai"
  echo "Gauta: (kodas: $KODAS): $OUT"
  FAIL=$((FAIL + 1))
fi

# 2. Be argumentų
OUT=$("$S" 2>/dev/null)
KODAS=$?

if [ -z "$OUT" ] && [ "$KODAS" -eq 2 ]; then
  echo "✅ Be argumentų"
  PASS=$((PASS + 1))
else
  echo "❌ Be argumentų"
  echo "Gauta: (kodas: $KODAS): $OUT"
  FAIL=$((FAIL + 1))
fi

# 3. Instrukcija
ERR=$("$S" 2>&1 >/dev/null)
KODAS=$?

if [ "$ERR" == "Naudojimas: pateik viena skaičiu" ] && [ "$KODAS" -eq 2 ]; then
  echo "✅ Instrukcija"
  PASS=$((PASS + 1))
else
  echo "❌ Instrukcija"
  echo "Gauta: (kodas: $KODAS): $ERR"
  FAIL=$((FAIL + 1))
fi

# 4. Ne skaičius
ERR=$("$S" abc 2>&1 >/dev/null)
KODAS=$?

if [ "$ERR" == "Klaida: abc nėra skaičius" ] && [ "$KODAS" -eq 3 ]; then
  echo "✅ Ne skaičius"
  PASS=$((PASS + 1))
else
  echo "❌ Ne skaičius"
  echo "Gauta: (kodas: $KODAS): $ERR"
  FAIL=$((FAIL + 1))
fi

# Pabaiga
echo "Išlaikyta $PASS / $((PASS + FAIL))"

if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
