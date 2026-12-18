#!/usr/bin/env bash
# Tip-bound verification for Month 03. Prints the commit it checked; fails on any mismatch.
set -euo pipefail
cd "$(dirname "$0")/.."

echo "commit: $(git rev-parse HEAD 2>/dev/null || echo unknown)"

echo "== root imports"
grep -n "^import ATNP.Weil.ZeroSum$" ATNP.lean
grep -n "^import ATNP.Weil.ZeroSumConvergence$" ATNP.lean

echo "== type definitions"
grep -n "^def ZeroSumWeightedAbsConv" ATNP/Weil/ZeroSum.lean
grep -n "^structure MultiplicityZeroSum" ATNP/Weil/ZeroSum.lean

echo "== no sorry / axiom in ATNP sources"
if grep -rnE "\bsorry\b|^axiom " ATNP ATNP.lean; then
  echo "FAIL: sorry or axiom found"; exit 1
fi

echo "== build"
lake build
lake env lean ATNP.lean
echo "root module OK"

echo "== axioms"
out="$(lake env lean scripts/Month03Axioms.lean)"
echo "$out"
n_total="$(grep -c "depends on axioms" <<<"$out")"
n_std="$(grep -c "depends on axioms: \[propext, Classical.choice, Quot.sound\]" <<<"$out")"
if [[ "$n_total" -ne "$n_std" ]] || grep -q "sorryAx" <<<"$out"; then
  echo "FAIL: non-standard axioms"; exit 1
fi
echo "axioms OK ($n_std declarations, standard three only)"
