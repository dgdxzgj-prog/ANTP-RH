#!/usr/bin/env bash
# Tip-bound verification for Month 09. Prints the commit it checked; fails on any mismatch.
set -euo pipefail
cd "$(dirname "$0")/.."

echo "commit: $(git rev-parse HEAD 2>/dev/null || echo unknown)"

F=ATNP/NumberTheory/FrobeniusStructure.lean
G=ATNP/NumberTheory/DworkDivisibility.lean
H=ATNP/Weil/MulConvolution.lean

echo "== root import"
grep -n "^import ATNP.NumberTheory.FrobeniusStructure$" ATNP.lean
grep -n "^import ATNP.NumberTheory.DworkDivisibility$" ATNP.lean
grep -n "^import ATNP.Weil.MulConvolution$" ATNP.lean

echo "== month-07 freeze: 29 modules unchanged (scripts/Month07Final.sha256)"
test "$(wc -l < scripts/Month07Final.sha256)" -eq 29
sha256sum -c scripts/Month07Final.sha256

echo "== month-08 freeze: 4 modules unchanged (scripts/Month08Final.sha256)"
test "$(wc -l < scripts/Month08Final.sha256)" -eq 4
sha256sum -c scripts/Month08Final.sha256

echo "== week 01: key declarations in $F"
for d in "theorem isPeriodicPt_pow_iff" "theorem card_fixed_pow_le" "theorem pow_card_eq_self_of_card" \
  "theorem pow_pow_eq_self_iff_gcd" "theorem minimalPeriod_pow_dvd" "theorem card_fixed_pow_pow_le" \
  "theorem exists_pow_ne_self" "theorem galoisField_two_two_exists_pow_ne_self" \
  "theorem galoisField_two_two_minimalPeriod" "theorem zmod_natCast_pow_pred_ne_zero" \
  "theorem zmod_pow_eq_zero_of_dvd" "theorem zmod_dvd_of_not_isUnit" "theorem le_prime_pow_pred" \
  "theorem zmod_pow_not_injective" "theorem zmod_not_ringHom_pow" "theorem zmod_pow_pow_eq" \
  "theorem zmod_pow_iterate_succ" "theorem zmod_teichmuller_fixed" "theorem zmod_teichmuller_of_fixed" \
  "theorem zmod_eq_zero_of_pow_eq_self" "theorem zmod_pow_pred_eq_one" "theorem zmod9_fixed_pow_three" \
  "theorem zmod9_image_pow_three" "theorem zmod27_card_image_pow_three" "theorem zmod27_image_pow_nine" \
  "theorem zmod27_fixed_pow_three" "theorem isArithFrobAt_id_iff" "noncomputable def frobClass" \
  "theorem frobClass_eq" "def AuxPrimeCond" "theorem AuxPrimeCond.coprime" "theorem AuxPrimeCond.not_dvd" \
  "theorem exists_auxPrimes"; do
  grep -nE "^$d( |$)" "$F"
done

echo "== FrobeniusStructure imports exactly four Mathlib modules"
test "$(grep -cE "^(public )?import " "$F")" -eq 4
grep -nE "^public import Mathlib\.FieldTheory\.Finite\.GaloisField$" "$F"
grep -nE "^public import Mathlib\.RingTheory\.Frobenius$" "$F"
grep -nE "^public import Mathlib\.NumberTheory\.PrimesCongruentOne$" "$F"
grep -nE "^public import Mathlib\.Dynamics\.PeriodicPts\.Defs$" "$F"

echo "== no zeta / L-series / ATNP / tensor / Dirichlet / external code in $F (code after the module docstring)"
if sed '1,/^namespace ATNP$/d' "$F" | grep -nE "riemannZeta|LSeries|[Zz]eta|ATNP\.|PrimeExcess|Tensor|flatRank|tensorRank|PrimesInAP|Dirichlet|entropy|OAI|[Oo]pen[Aa][Ii]|openai|ERH|Dwork|ArtinHasse"; then
  echo "FAIL: forbidden reference"; exit 1
fi

echo "== no axiom / sorry / native_decide / structure / class in $F"
if grep -nE "^axiom |\bsorry\b|native_decide|^(structure|class) " "$F"; then
  echo "FAIL: forbidden construct"; exit 1
fi

echo "== boundaries stated in the week-01 docstring"
grep -n "Number-theory layer. Imports Mathlib only; no \`ζ\`, no L-series" "$F"
grep -n "those are only used here" "$F"
grep -n "information is lost rather than" "$F"
grep -n "need Dirichlet's theorem, which is not used in this layer" "$F"
grep -n "is the identity case and is not an amplification" "$F"
grep -n "None of these statements says anything about tensors" "$F"
grep -n "nothing there amplifies anything" ATNP.lean

echo "== week 02: key declarations in $G"
for d in "def ahCoeff" "theorem ahCoeff_zero" "theorem ahCoeff_rec" "theorem ahCoeff_rec_lt_sq" \
  "theorem ahCoeff_eq_inv_factorial" "theorem ahCoeff_eq_coeff_exp" "theorem ahCoeff_self" \
  "theorem ahCoeff_self_sub_coeff_exp" "def IsPIntegral" "theorem natCast" "theorem intCast" \
  "theorem add" "theorem mul" "theorem neg" "theorem sub" "theorem sum" "theorem inv_natCast" \
  "theorem div_natCast" "theorem not_isPIntegral_inv_self" "theorem not_isPIntegral_coeff_exp" \
  "theorem ahCoeff_self_isPIntegral" "theorem ahCoeff_isPIntegral_of_not_dvd" \
  "theorem ahCoeff_isPIntegral_of_lt" "theorem isPIntegral_iff_padicValRat" \
  "theorem isPIntegral_natCast_div" "theorem ahCoeff_two_isPIntegral" "theorem ahCoeff_three_isPIntegral" \
  "theorem isPIntegral_pow_pred_div_factorial" "def DivWeightGE" "theorem divWeightGE_zero" \
  "theorem DivWeightGE.mono" "theorem DivWeightGE.mulVec" "theorem DivWeightGE.mulVec_of_int" \
  "def outerInt" "theorem DivWeightGE.outerInt" "theorem not_divWeightGE_outerInt" \
  "theorem pow_dvd_pow_pow_sub_pow_pow" "theorem DivWeightGE.pow_pow_sub" \
  "theorem not_pow_dvd_pow_pow_sub_pow_pow" "theorem two_counterexample"; do
  grep -nE "^$d( |$)" "$G"
done

echo "== DworkDivisibility imports exactly eight Mathlib modules"
test "$(grep -cE "^(public )?import " "$G")" -eq 8
for m in NumberTheory.Wilson RingTheory.PowerSeries.Exp Data.Rat.Lemmas Data.Nat.Prime.Factorial \
  NumberTheory.Padics.PadicVal.Basic Algebra.Ring.GeomSum NumberTheory.Multiplicity Data.Matrix.Mul; do
  grep -nE "^public import Mathlib\.${m//./\\.}$" "$G"
done

echo "== no zeta / L-series / ATNP / tensor / Dirichlet / external code in $G (code after the module docstring)"
if sed '1,/^namespace ATNP$/d' "$G" | grep -nE "riemannZeta|LSeries|[Zz]eta|ATNP\.|PrimeExcess|Tensor|flatRank|tensorRank|PrimesInAP|Dirichlet|entropy|OAI|[Oo]pen[Aa][Ii]|openai|ERH"; then
  echo "FAIL: forbidden reference"; exit 1
fi

echo "== no axiom / sorry / native_decide / structure / class in $G"
if grep -nE "^axiom |\bsorry\b|native_decide|^(structure|class) " "$G"; then
  echo "FAIL: forbidden construct"; exit 1
fi

echo "== boundaries stated in the week-02 docstring"
grep -n "Number-theory layer. Imports Mathlib only; no \`ζ\`, no L-series" "$G"
grep -n "with \`exp(∑ₖ x^{pᵏ}/pᵏ)\` as a power series is not formalised here" "$G"
grep -n "Integrality of all \`aₙ\` (Dwork's lemma) is \*\*not\*\* proved here" "$G"
grep -n "multiplicativity of \`v_p\` and are elementary" "$G"
grep -n "None of these statements says anything about the rank of a tensor" "$G"
grep -n "Dwork's lemma, hence" ATNP.lean

echo "== week 02 (main line B): key declarations in $H"
for d in "noncomputable def expPush" "theorem expPush_exp" "theorem support_expPush_subset" \
  "theorem tsupport_expPush_subset" "theorem contDiff_expPush" \
  "noncomputable def WeilTestFunction.ofLog" "theorem WeilTestFunction.ofLog_apply" \
  "theorem mellinLogPullback_ofLog" "noncomputable def logConv" "theorem logConv_apply" \
  "theorem logConv_contDiff" "theorem logConv_hasCompactSupport" "noncomputable def mulConv" \
  "theorem mellinLogPullback_mulConv" "noncomputable def mellinWeighted" \
  "theorem mellinWeighted_integrable" "theorem integral_mellinWeighted" \
  "theorem mellinWeighted_logConv" "theorem testMellin_mulConv" "noncomputable def involLog" \
  "theorem involLog_contDiff" "theorem involLog_hasCompactSupport" "noncomputable def invol" \
  "theorem invol_apply" "theorem testMellin_invol" "theorem testMellin_mulConv_invol" \
  "theorem mulConv_invol_support" "theorem primePowerContribution_mulConv_invol" \
  "theorem poleCorrection_mulConv_invol"; do
  grep -nE "^$d( |$)" "$H"
done

echo "== MulConvolution imports exactly two ATNP Weil modules and two Mathlib modules"
test "$(grep -cE "^(public )?import " "$H")" -eq 4
for m in ATNP.Weil.MellinTransform ATNP.Weil.ExplicitFormula Mathlib.Analysis.Calculus.ContDiff.Convolution \
  Mathlib.Analysis.Convolution; do
  grep -nE "^public import ${m//./\\.}$" "$H"
done

echo "== no zeta / tensor / prime-excess / external code, no explicit-formula hypothesis in $H"
if sed '1,/^namespace ATNP$/d' "$H" | grep -nE "riemannZeta|LSeries|[Zz]eta|PrimeExcess|Tensor|OAI|[Oo]pen[Aa][Ii]|openai|ExplicitFormulaStatement|RiemannHypothesis|weilQuadraticForm"; then
  echo "FAIL: forbidden reference"; exit 1
fi

echo "== no axiom / sorry / native_decide / structure / class in $H"
if grep -nE "^axiom |\bsorry\b|native_decide|^(structure|class) " "$H"; then
  echo "FAIL: forbidden construct"; exit 1
fi

echo "== boundaries stated in the MulConvolution docstring"
grep -n "Nothing here is a positivity statement" "$H"
grep -n "is not proved or assumed; Weil positivity and RH are not claimed" "$H"
grep -n "That family therefore carries no prime" "$H"
grep -n "It proves no positivity, and the explicit" ATNP.lean

echo "== no sorry / axiom in ATNP sources"
if grep -rnE "\bsorry\b|^axiom " ATNP ATNP.lean; then
  echo "FAIL: sorry or axiom found"; exit 1
fi

echo "== build"
b="$(lake build 2>&1)"
echo "$b" | tail -1
for f in "$F" "$G" "$H"; do
  if grep -q "$f:" <<<"$b"; then
    grep -A2 "$f:" <<<"$b"; echo "FAIL: lake build reports warnings in $f"; exit 1
  fi
done
lake env lean ATNP.lean
echo "root module OK"
for f in "$F" "$G" "$H"; do
  w="$(lake env lean "$f" 2>&1)"
  if [[ -n "$w" ]]; then echo "$w"; echo "FAIL: $f has warnings or errors"; exit 1; fi
  echo "$f OK (no warnings under lake build or lake env lean)"
done

echo "== axioms"
out="$(lake env lean scripts/Month09Axioms.lean)"
echo "$out"
flat="$(tr '\n' ' ' <<<"$out" | tr -s ' ')"
n_total="$(grep -o "depends on axioms" <<<"$flat" | wc -l)"
n_std="$( (grep -oE "depends on axioms: \[(propext|Classical\.choice|Quot\.sound)(, (propext|Classical\.choice|Quot\.sound))*\]" <<<"$flat" || true) | wc -l)"
n_none="$( (grep -o "does not depend on any axioms" <<<"$flat" || true) | wc -l)"
n_expected="$(grep -c "^#print axioms" scripts/Month09Axioms.lean)"
if [[ "$((n_total + n_none))" -ne "$n_expected" ]] || [[ "$n_total" -ne "$n_std" ]] || grep -q "sorryAx" <<<"$out"; then
  echo "FAIL: non-standard axioms or missing declarations ($n_std/$n_total/$n_none/$n_expected)"; exit 1
fi
echo "axioms OK ($n_std within the standard three, $n_none with none; $n_expected declarations)"

echo "== all constants of the Month 09 modules (collectAxioms)"
all="$(lake env lean scripts/Month09AxiomsAll.lean)"
echo "$all"
grep -q "module ATNP.NumberTheory.FrobeniusStructure: [1-9][0-9]* constants" <<<"$all" || { echo "FAIL: no constants scanned"; exit 1; }
grep -q "module ATNP.NumberTheory.DworkDivisibility: [1-9][0-9]* constants" <<<"$all" || { echo "FAIL: no constants scanned"; exit 1; }
grep -q "module ATNP.Weil.MulConvolution: [1-9][0-9]* constants" <<<"$all" || { echo "FAIL: no constants scanned"; exit 1; }
grep -q "with non-standard axioms: 0$" <<<"$all" || { echo "FAIL: non-standard axioms in Month 09 constants"; exit 1; }
echo "all-constants axioms OK"

echo "== dependency layers: file imports, declaration calls, proof dependencies"
dep="$(lake env lean scripts/Month09DependencyAudit.lean)"
echo "$dep"
depflat="$(tr '\n' ' ' <<<"$dep" | tr -s ' ')"
L="Frobenius layer"
grep -q "$L layer 1 (file imports): [0-9]* modules; other ATNP modules: 0; L-series/zeta modules: 0; whitelisted ATNP imports: \[\]" <<<"$depflat" || { echo "FAIL: $L layer 1"; exit 1; }
grep -q "$L layer 2 (declaration calls, proofs not followed): closure size [0-9]*; forbidden: 0" <<<"$depflat" || { echo "FAIL: $L layer 2"; exit 1; }
grep -q "$L layer 3 (proof dependencies): closure size [0-9]*; forbidden: 0" <<<"$depflat" || { echo "FAIL: $L layer 3"; exit 1; }
grep -q "$L ATNP modules in the layer-3 closure (1): \[ATNP.NumberTheory.FrobeniusStructure\]" <<<"$depflat" || { echo "FAIL: $L layer-3 modules"; exit 1; }
grep -q "$L positive controls .* in the layer-3 closure: true" <<<"$depflat" || { echo "FAIL: $L positive controls"; exit 1; }
L="Dwork layer"
grep -q "$L layer 1 (file imports): [0-9]* modules; other ATNP modules: 0; L-series/zeta modules: 0; whitelisted ATNP imports: \[\]" <<<"$depflat" || { echo "FAIL: $L layer 1"; exit 1; }
grep -q "$L layer 2 (declaration calls, proofs not followed): closure size [0-9]*; forbidden: 0" <<<"$depflat" || { echo "FAIL: $L layer 2"; exit 1; }
grep -q "$L layer 3 (proof dependencies): closure size [0-9]*; forbidden: 0" <<<"$depflat" || { echo "FAIL: $L layer 3"; exit 1; }
grep -q "$L ATNP modules in the layer-3 closure (1): \[ATNP.NumberTheory.DworkDivisibility\]" <<<"$depflat" || { echo "FAIL: $L layer-3 modules"; exit 1; }
grep -q "$L positive controls .* in the layer-3 closure: true" <<<"$depflat" || { echo "FAIL: $L positive controls"; exit 1; }
L="Weil convolution"
grep -q "$L layer 1 (file imports): [0-9]* modules; other ATNP modules: 0; L-series/zeta modules: [0-9]* (allowed); whitelisted ATNP imports: " <<<"$depflat" || { echo "FAIL: $L layer 1"; exit 1; }
grep -q "$L layer 2 (declaration calls, proofs not followed): closure size [0-9]*; forbidden: 0" <<<"$depflat" || { echo "FAIL: $L layer 2"; exit 1; }
grep -q "$L layer 3 (proof dependencies): closure size [0-9]*; forbidden: 0" <<<"$depflat" || { echo "FAIL: $L layer 3"; exit 1; }
grep -q "$L ATNP modules outside the whitelist: 0" <<<"$depflat" || { echo "FAIL: $L layer-3 modules"; exit 1; }
grep -q "$L positive controls .* in the layer-3 closure: true" <<<"$depflat" || { echo "FAIL: $L positive controls"; exit 1; }
echo "dependency audit OK"
