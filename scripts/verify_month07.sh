#!/usr/bin/env bash
# Tip-bound verification for Month 07. Prints the commit it checked; fails on any mismatch.
set -euo pipefail
cd "$(dirname "$0")/.."

echo "commit: $(git rev-parse HEAD 2>/dev/null || echo unknown)"

M=ATNP/Tensor/ArithmeticTensorModel.lean
D=ATNP/Tensor/ArithmeticDivisibility.lean
S=ATNP/Tensor/SharedIndexNetwork.lean

echo "== root imports"
grep -n "^import ATNP.Tensor.ArithmeticTensorModel$" ATNP.lean
grep -n "^import ATNP.Tensor.ArithmeticDivisibility$" ATNP.lean
grep -n "^import ATNP.Tensor.SharedIndexNetwork$" ATNP.lean

echo "== frozen modules (Month 04, Month 05, Month 06 incl. Week 04: 23 files) match the manifest"
test "$(wc -l < scripts/Month07Frozen.sha256)" -eq 23
sha256sum -c scripts/Month07Frozen.sha256

echo "== Week 01 module unchanged (scripts/Month07Week01.sha256)"
sha256sum -c scripts/Month07Week01.sha256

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
grep -n "^def quotMatrix " "$D"
grep -n "^def quotMap " "$D"
grep -n "^theorem quotMap_apply " "$D"
grep -n "^theorem quotMap_single " "$D"
grep -n "^theorem castHom_comp " "$D"
grep -n "^theorem quotMap_comp " "$D"
grep -n "^theorem quotMap_surjective " "$D"
grep -n "^theorem quotMap_self " "$D"
grep -n "^def onesContract " "$D"
grep -n "^theorem fst_chineseRemainder " "$D"
grep -n "^theorem quotMatrix_eq_onesContract " "$D"
grep -n "^theorem quotMap_eq_sum_crt " "$D"
grep -n "^def vecContract " "$D"
grep -n "^theorem onesContract_eq_vecContract " "$D"
grep -n "^theorem vecContract_mul_apply " "$D"
grep -n "^theorem mul_vecContract_conjTranspose_apply " "$D"
grep -n "^theorem vecContract_conj_apply " "$D"
grep -n "^theorem ptrace_eq_sum_vecContract " "$D"
grep -n "^def conjReduce " "$D"
grep -n "^theorem conjReduce_apply " "$D"
grep -n "^theorem quotMatrix_conj " "$D"
grep -n "^theorem conjReduce_apply_eq_ptrace_add " "$D"
grep -n "^theorem conjReduce_eq_ptrace_iff " "$D"
grep -n "^theorem conjReduce_eq_ptrace_of_diag " "$D"
grep -n "^def tensorVec " "$D"
grep -n "^theorem dotProduct_tensorVec " "$D"
grep -n "^theorem conjReduce_pureState_tensorVec " "$D"
grep -n "^theorem ptrace_pureState_tensorVec " "$D"
grep -n "^theorem univ_zmod_two " "$D"
grep -n "^def minusVec " "$D"
grep -n "^theorem sum_minusVec " "$D"
grep -n "^theorem dotProduct_minusVec " "$D"
grep -n "^theorem conjReduce_pureState_minusVec " "$D"
grep -n "^theorem ptrace_pureState_minusVec " "$D"
grep -n "^theorem exists_conjReduce_trace_zero " "$D"
grep -n "^theorem not_nonempty_ringEquiv_zmod_sq " "$D"
grep -n "^theorem finrank_siteIdx " "$D"
grep -n "^theorem entropy_reducedStateDep_ghzVec_of_density " "$D"
grep -n "^def coverEdge " "$S"
grep -n "^theorem dvd_of_reflTransGen " "$S"
grep -n "^theorem reflTransGen_mul " "$S"
grep -n "^theorem dvd_iff_reflTransGen " "$S"
grep -n "^theorem coverEdges_twelve " "$S"
grep -n "^theorem card_coverEdges_twelve " "$S"
grep -n "^theorem quotMap_twelve_chains " "$S"
grep -n "^theorem quotMap_twelve_four_two_eq_six_two " "$S"
grep -n "^theorem fiber_twelve_four_one " "$S"
grep -n "^theorem quotMap_twelve_four_one " "$S"
grep -n "^instance neZero_gcd " "$S"
grep -n "^theorem quotMap_gcd_comm " "$S"
grep -n "^theorem quotMap_factor_gcd " "$S"
grep -n "^theorem factor_gcd_unique " "$S"
grep -n "^theorem gcd_four_six " "$S"
grep -n "^theorem gcd_four_nine " "$S"
grep -n "^theorem quotMap_one_apply " "$S"

echo "== ArithmeticTensorModel imports DensityMatrix and Mathlib only"
imports="$(grep -nE "^(public )?import " "$M")"
echo "$imports"
if grep -vE "import (ATNP\.Tensor\.DensityMatrix|Mathlib\.[A-Za-z.]+)$" <<<"$imports"; then
  echo "FAIL: unexpected import in $M"; exit 1
fi

echo "== ArithmeticDivisibility imports ArithmeticTensorModel only; SharedIndexNetwork imports ArithmeticDivisibility only"
test "$(grep -cE "^(public )?import " "$D")" -eq 1
grep -nE "^public import ATNP\.Tensor\.ArithmeticTensorModel$" "$D"
test "$(grep -cE "^(public )?import " "$S")" -eq 1
grep -nE "^public import ATNP\.Tensor\.ArithmeticDivisibility$" "$S"

echo "== no zeta / L-series / zeros / spectrum / Weil / Bost–Connes / external code in $M $D $S"
if grep -nE "riemannZeta|completedRiemannZeta|LSeries|ZetaFunction|riemannZetaZeros|nontrivialZero|ZeroSum|spectrum ℂ|spectrum\.[A-Za-z_]|ATNP\.Weil|ATNP\.Physics|BostConnes|gibbsState|partitionFn|OAI|[Oo]pen[Aa][Ii]" "$M" "$D" "$S"; then
  echo "FAIL: forbidden reference"; exit 1
fi

echo "== no structure / class declared in $M $D $S (no target property assumed as a field)"
if grep -nE "^(structure|class) " "$M" "$D" "$S"; then
  echo "FAIL: structure or class"; exit 1
fi

echo "== boundaries stated in the module docstring"
grep -n "Everything is finite-dimensional" "$M"
grep -n "No infinite tensor product, no limit" "$M"
grep -n "no Euler factors" "$M"
grep -n "is new this week" "$M"
for f in "$D" "$S"; do
  grep -n "Everything is finite-dimensional" "$f"
  grep -n "No infinite tensor product, no limit" "$f"
  grep -n "no Euler factors" "$f"
  grep -n "new this week" "$f"
done
grep -n "It is \*\*not\*\* a partial trace" "$D"
grep -n "Counterexample (kept)" "$D"
grep -n "Obstruction (kept)" "$D"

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
lake env lean "$D"
echo "$D OK"
lake env lean "$S"
echo "$S OK"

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
for m in ArithmeticTensorModel ArithmeticDivisibility SharedIndexNetwork; do
  grep -q "module ATNP.Tensor.$m: [1-9][0-9]* constants" <<<"$all" || { echo "FAIL: no constants scanned ($m)"; exit 1; }
done
grep -q "with non-standard axioms: 0$" <<<"$all" || { echo "FAIL: non-standard axioms in Month 07 constants"; exit 1; }
echo "all-constants axioms OK"

echo "== dependency closure, module whitelist, positive controls"
dep="$(lake env lean scripts/Month07DependencyAudit.lean)"
echo "$dep"
grep -q "forbidden in closure: 0$" <<<"$dep" || { echo "FAIL: dependency audit"; exit 1; }
grep -q "ATNP modules outside the whitelist: 0$" <<<"$dep" || { echo "FAIL: module whitelist"; exit 1; }
grep -q "in the closure: true$" <<<"$dep" || { echo "FAIL: positive controls"; exit 1; }
echo "dependency audit OK"
