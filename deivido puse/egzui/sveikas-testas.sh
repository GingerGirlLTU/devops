#!/usr/bin/env bash

S=./sveikas.sh
PASS=0
FAIL=0
echo "Testas: $S"

# 1. Su vienu vardu
OUT=$("$S" Ona 2>/dev/null)
KODAS=$?

if [ "$OUT" = $'Sveiki, Ona\nPasveikinta: 1' ] && [ "$KODAS" -eq 0 ]; then
    echo "✅ Išvestis sutapo"
    PASS=$((PASS + 1))
else
    echo "❌ Išvestis nesutapo"
    echo "Gauta (kodas $KODAS): $OUT"
    FAIL=$((FAIL + 1))
fi

# 2. Be argumento
OUT=$("$S" 2>/dev/null)
KODAS=$?

if [ -z "$OUT" ] && [ "$KODAS" -eq 2 ]; then
    echo "✅ Be argumento: stdout tuščias, kodas 2"
    PASS=$((PASS + 1))
else
    echo "❌ Be argumento: tikėtasi tuščio stdout ir kodo 2"
    echo "Gauta (kodas $KODAS): $OUT"
    FAIL=$((FAIL + 1))
fi

# 3. Instrukcija neturi patekti į stdout
if ! printf '%s\n' "$OUT" | grep -q "Naudojimas"; then    
    echo "✅ Instrukcija nepateko į stdout"
    PASS=$((PASS + 1))
else
    echo "❌ Instrukcija pateko į stdout"
    echo "Gauta: $OUT"
    FAIL=$((FAIL + 1))
fi

echo "Išlaikyta $PASS / $((PASS + FAIL))"

if [ "$FAIL" -gt 0 ]; then
    exit 1
fi

