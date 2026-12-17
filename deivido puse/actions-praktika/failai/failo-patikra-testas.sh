#!/usr/bin/env bash
# Leisti iš repozitorijos šaknies

S=./failai/failo-patikra.sh
PASS=0
FAIL=0

# 1. README.md yra – laukiam 0
"$S" README.md >/dev/null
KODAS=$?
if [ "$KODAS" -eq 0 ]; then
  echo "✅ README.md yra (kodas 0)"
  PASS=$((PASS + 1))
else
  echo "❌ README.md: laukta 0, gauta $KODAS"
  FAIL=$((FAIL + 1))
fi

# 2. Failo nėra – laukiam 1
"$S" nera-tokio-failo.txt >/dev/null
KODAS=$?
if [ "$KODAS" -eq 1 ]; then
  echo "✅ Failo nėra (kodas 1)"
  PASS=$((PASS + 1))
else
  echo "❌ Failo nėra: laukta 1, gauta $KODAS"
  FAIL=$((FAIL + 1))
fi

echo "Išlaikyta $PASS / $((PASS + FAIL))"

if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
