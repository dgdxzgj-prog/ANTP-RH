#!/usr/bin/env bash
# Tip-bound verification for Month 03. Prints the commit it checked; fails on any mismatch.
set -euo pipefail
cd "$(dirname "$0")/.."

echo "commit: $(git rev-parse HEAD 2>/dev/null || echo unknown)"

echo "== root imports"
grep -n "^import ATNP.Weil.ZeroSum$" ATNP.lean
grep -n "^import ATNP.Weil.ZeroSumConvergence$" ATNP.lean
grep -n "^import ATNP.Weil.ZeroSymmetry$" ATNP.lean
grep -n "^import ATNP.Weil.ExplicitFormula$" ATNP.lean
grep -n "^import ATNP.Weil.WeilQuadraticForm$" ATNP.lean

echo "== type definitions"
grep -n "^def ZeroSumWeightedAbsConv" ATNP/Weil/ZeroSum.lean
grep -n "^structure MultiplicityZeroSum" ATNP/Weil/ZeroSum.lean
grep -n "^def PositiveZeroCountingBound" ATNP/Weil/ZeroSymmetry.lean
grep -n "^def RiemannVonMangoldtStatement" ATNP/Weil/ZeroSymmetry.lean
grep -n "^def ExplicitFormulaStatement" ATNP/Weil/ExplicitFormula.lean
grep -n "^theorem archimedeanIntegrable" ATNP/Weil/ExplicitFormula.lean
grep -n "^noncomputable def weilQuadraticForm" ATNP/Weil/WeilQuadraticForm.lean

echo "== no sorry / axiom in ATNP sources"
if grep -rnE "\bsorry\b|^axiom " ATNP ATNP.lean; then
  echo "FAIL: sorry or axiom found"; exit 1
fi

echo "== build"
lake build
lake env lean ATNP.lean
echo "root module OK"
for f in ATNP/Weil/ZeroSum.lean ATNP/Weil/ZeroSumConvergence.lean ATNP/Weil/ZeroSymmetry.lean ATNP/Weil/ExplicitFormula.lean ATNP/Weil/WeilQuadraticForm.lean; do
  lake env lean "$f"
  echo "$f OK"
done

echo "== axioms"
out="$(lake env lean scripts/Month03Axioms.lean)"
echo "$out"
# Lean wraps long lines; flatten before counting.
flat="$(tr '\n' ' ' <<<"$out" | tr -s ' ')"
n_total="$(grep -o "depends on axioms" <<<"$flat" | wc -l)"
n_std="$(grep -o "depends on axioms: \[propext, Classical.choice, Quot.sound\]" <<<"$flat" | wc -l)"
if [[ "$n_total" -ne "$n_std" ]] || grep -q "sorryAx" <<<"$out"; then
  echo "FAIL: non-standard axioms"; exit 1
fi
echo "axioms OK ($n_std declarations, standard three only)"

echo "== explicit-formula normalisation (numerical sanity check, not a proof)"
python3 scripts/explicit_formula_numeric_check.py
