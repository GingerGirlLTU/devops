#!/usr/bin/env bash
# Leisti iš aplanko failai

S=./projekto-patikra.sh
PASS=0
FAIL=0

# 1. Aplanke yra abu failai – laukiam 0
"$S" projektas README.md config.txt >/dev/null
KODAS=$?
if [ "$KODAS" -eq 0 ]; then
  echo "✅ Projektas paruoštas (kodas 0)"
  PASS=$((PASS + 1))
else
  echo "❌ Projektas: laukta 0, gauta $KODAS"
  FAIL=$((FAIL + 1))
fi

# 2. Aplanko nėra – laukiam 1
"$S" nera-tokio-aplanko README.md config.txt >/dev/null
KODAS=$?
if [ "$KODAS" -eq 1 ]; then
  echo "✅ Aplanko nėra (kodas 1)"
  PASS=$((PASS + 1))
else
  echo "❌ Aplanko nėra: laukta 1, gauta $KODAS"
  FAIL=$((FAIL + 1))
fi

echo "Išlaikyta $PASS / $((PASS + FAIL))"

if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
