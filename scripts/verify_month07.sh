#!/usr/bin/env bash
# Tip-bound verification for Month 07. Prints the commit it checked; fails on any mismatch.
set -euo pipefail
cd "$(dirname "$0")/.."

echo "commit: $(git rev-parse HEAD 2>/dev/null || echo unknown)"

M=ATNP/Tensor/ArithmeticTensorModel.lean

echo "== root imports"
grep -n "^import ATNP.Tensor.ArithmeticTensorModel$" ATNP.lean

echo "== frozen modules (Month 04, Month 05, Month 06 incl. Week 04: 23 files) match the manifest"
test "$(wc -l < scripts/Month07Frozen.sha256)" -eq 23
sha256sum -c scripts/Month07Frozen.sha256

echo "== key declarations"
grep -n "^def prodVec " "$M"
grep -n "^def IsProductVec " "$M"
grep -n "^theorem dotProduct_prodVec " "$M"
grep -n "^theorem dotProduct_prodVec_self " "$M"
grep -n "^theorem prodVec_mul_swap " "$M"
grep -n "^theorem IsProductVec.mul_swap " "$M"
grep -n "^def reducedStateDep " "$M"
grep -n "^theorem reducedStateDep_apply " "$M"
grep -n "^theorem reducedStateDep_const " "$M"
grep -n "^theorem IsDensityMatrix.reducedStateDep " "$M"
grep -n "^def prodVecOn " "$M"
grep -n "^theorem dotProduct_prodVecOn_self " "$M"
grep -n "^theorem reducedStateDep_pureState_prodVec " "$M"
grep -n "^theorem entropy_reducedStateDep_prodVec " "$M"
grep -n "^abbrev SiteIdx " "$M"
grep -n "^def crtEquiv " "$M"
grep -n "^theorem crtEquiv_apply " "$M"
grep -n "^instance neZero_prod " "$M"
grep -n "^theorem crtEquiv_apply_val " "$M"
grep -n "^theorem card_siteIdx " "$M"
grep -n "^def crtVec " "$M"
grep -n "^theorem crtVec_single " "$M"
grep -n "^theorem dotProduct_crtVec " "$M"
grep -n "^theorem crtVec_indicator_conj " "$M"
grep -n "^theorem crtVec_unitIndicator " "$M"
grep -n "^theorem isProductVec_unitIndicator " "$M"
grep -n "^def invSqrtTwo " "$M"
grep -n "^theorem star_invSqrtTwo_mul_self " "$M"
grep -n "^def ghzVec " "$M"
grep -n "^theorem crtVec_zeroOne " "$M"
grep -n "^theorem dotProduct_ghzVec " "$M"
grep -n "^theorem not_isProductVec_ghzVec " "$M"
grep -n "^theorem ghzVec_join " "$M"
grep -n "^theorem reducedStateDep_pureState_ghzVec " "$M"
grep -n "^def halfHalf " "$M"
grep -n "^theorem entropy_reducedStateDep_ghzVec " "$M"
grep -n "^theorem pi_zero_ne_one " "$M"
grep -n "^theorem zmod_zero_ne_one " "$M"
grep -n "^abbrev PrimeSites " "$M"
grep -n "^abbrev primeMod " "$M"
grep -n "^theorem primeMod_one_lt " "$M"
grep -n "^theorem pairwise_coprime_primeMod " "$M"
grep -n "^theorem prod_primeMod " "$M"
grep -n "^theorem card_siteIdx_primeMod " "$M"
grep -n "^def primeCrtEquiv " "$M"
grep -n "^theorem two_mem_primesLE " "$M"
grep -n "^theorem three_mem_primesLE " "$M"
grep -n "^theorem not_isProductVec_ghzVec_primeMod " "$M"
grep -n "^theorem crtVec_coprimeIndicator_primeMod " "$M"
grep -n "^theorem entropy_reducedStateDep_ghzVec_primeMod " "$M"
grep -n "^def sixMod " "$M"
grep -n "^theorem pairwise_coprime_sixMod " "$M"
grep -n "^theorem prod_sixMod " "$M"
grep -n "^theorem crtEquiv_sixMod_table " "$M"
grep -n "^abbrev qubitMod " "$M"
grep -n "^theorem card_siteIdx_qubitMod " "$M"
grep -n "^theorem reducedStateDep_qubitMod " "$M"

echo "== ArithmeticTensorModel imports DensityMatrix and Mathlib only"
imports="$(grep -nE "^(public )?import " "$M")"
echo "$imports"
if grep -vE "import (ATNP\.Tensor\.DensityMatrix|Mathlib\.[A-Za-z.]+)$" <<<"$imports"; then
  echo "FAIL: unexpected import in $M"; exit 1
fi

echo "== no zeta / L-series / zeros / spectrum / Weil / Bost–Connes / external code in $M"
if grep -nE "riemannZeta|completedRiemannZeta|LSeries|ZetaFunction|riemannZetaZeros|nontrivialZero|ZeroSum|spectrum ℂ|spectrum\.[A-Za-z_]|ATNP\.Weil|ATNP\.Physics|BostConnes|gibbsState|partitionFn|OAI|[Oo]pen[Aa][Ii]" "$M"; then
  echo "FAIL: forbidden reference in $M"; exit 1
fi

echo "== no structure / class declared in $M (no target property assumed as a field)"
if grep -nE "^(structure|class) " "$M"; then
  echo "FAIL: structure or class in $M"; exit 1
fi

echo "== boundaries stated in the module docstring"
grep -n "Everything is finite-dimensional" "$M"
grep -n "No infinite tensor product, no limit" "$M"
grep -n "no Euler factors" "$M"
grep -n "is new this week" "$M"

echo "== no sorry / axiom in ATNP sources"
if grep -rnE "\bsorry\b|^axiom " ATNP ATNP.lean; then
  echo "FAIL: sorry or axiom found"; exit 1
fi

echo "== build"
lake build
lake env lean ATNP.lean
echo "root module OK"
lake env lean "$M"
echo "$M OK"

echo "== Mathlib survey names (#check / #synth)"
lake env lean scripts/Month07MathlibSurvey.lean > /dev/null
echo "survey names OK"

echo "== axioms"
out="$(lake env lean scripts/Month07Axioms.lean)"
echo "$out"
# Lean wraps long lines; flatten before counting.
flat="$(tr '\n' ' ' <<<"$out" | tr -s ' ')"
n_total="$(grep -o "depends on axioms" <<<"$flat" | wc -l)"
n_std="$( (grep -oE "depends on axioms: \[(propext|Classical\.choice|Quot\.sound)(, (propext|Classical\.choice|Quot\.sound))*\]" <<<"$flat" || true) | wc -l)"
n_none="$( (grep -o "does not depend on any axioms" <<<"$flat" || true) | wc -l)"
n_expected="$(grep -c "^#print axioms" scripts/Month07Axioms.lean)"
if [[ "$((n_total + n_none))" -ne "$n_expected" ]] || [[ "$n_total" -ne "$n_std" ]] || grep -q "sorryAx" <<<"$out"; then
  echo "FAIL: non-standard axioms or missing declarations ($n_std/$n_total/$n_none/$n_expected)"; exit 1
fi
echo "axioms OK ($n_std within the standard three, $n_none with none; $n_expected declarations)"

echo "== all constants of the Month 07 modules (collectAxioms)"
all="$(lake env lean scripts/Month07AxiomsAll.lean)"
echo "$all"
grep -q "module ATNP.Tensor.ArithmeticTensorModel: [1-9][0-9]* constants" <<<"$all" || { echo "FAIL: no constants scanned"; exit 1; }
grep -q "with non-standard axioms: 0$" <<<"$all" || { echo "FAIL: non-standard axioms in Month 07 constants"; exit 1; }
echo "all-constants axioms OK"

echo "== dependency closure, module whitelist, positive controls"
dep="$(lake env lean scripts/Month07DependencyAudit.lean)"
echo "$dep"
grep -q "forbidden in closure: 0$" <<<"$dep" || { echo "FAIL: dependency audit"; exit 1; }
grep -q "ATNP modules outside the whitelist: 0$" <<<"$dep" || { echo "FAIL: module whitelist"; exit 1; }
grep -q "in the closure: true$" <<<"$dep" || { echo "FAIL: positive controls"; exit 1; }
echo "dependency audit OK"
