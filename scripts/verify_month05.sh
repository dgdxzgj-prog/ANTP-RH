#!/usr/bin/env bash
# Tip-bound verification for Month 05. Prints the commit it checked; fails on any mismatch.
set -euo pipefail
cd "$(dirname "$0")/.."

echo "commit: $(git rev-parse HEAD 2>/dev/null || echo unknown)"

echo "== root imports"
grep -n "^import ATNP.Physics.BostConnes$" ATNP.lean
grep -n "^import ATNP.Physics.ArithmeticHamiltonian$" ATNP.lean
grep -n "^import ATNP.Physics.LocalScattering$" ATNP.lean
grep -n "^import ATNP.Physics.PrimeScattering$" ATNP.lean
grep -n "^import ATNP.Physics.GlobalScattering$" ATNP.lean
grep -n "^import ATNP.Physics.ArchimedeanChannel$" ATNP.lean

echo "== key declarations"
grep -n "^def ratCircleAction " ATNP/Physics/BostConnes.lean
grep -n "^theorem natCard_torsion " ATNP/Physics/BostConnes.lean
grep -n "^theorem ncard_torsion " ATNP/Physics/BostConnes.lean
grep -n "^theorem ncard_fiber " ATNP/Physics/BostConnes.lean
grep -n "^noncomputable def heckeProj " ATNP/Physics/BostConnes.lean
grep -n "^theorem heckeProj_mul_self " ATNP/Physics/BostConnes.lean
grep -n "^theorem heckeProj_mul " ATNP/Physics/BostConnes.lean
grep -n "^noncomputable def arithEnergy " ATNP/Physics/BostConnes.lean
grep -n "^theorem arithEnergy_mul " ATNP/Physics/BostConnes.lean
grep -n "^noncomputable def bcEvolution " ATNP/Physics/BostConnes.lean
grep -n "^theorem bcEvolution_add " ATNP/Physics/BostConnes.lean
grep -n "^theorem phase_bcEnergy_eq_cpow " ATNP/Physics/BostConnes.lean
grep -n "^noncomputable def diagEvolution " ATNP/Physics/BostConnes.lean

grep -n "^noncomputable def partitionFn " ATNP/Physics/ArithmeticHamiltonian.lean
grep -n "^theorem tendsto_partitionFn_riemannZeta " ATNP/Physics/ArithmeticHamiltonian.lean
grep -n "^theorem hasSum_factoredNumbers_eulerFactor " ATNP/Physics/ArithmeticHamiltonian.lean
grep -n "^theorem partitionFn_le_eulerProduct " ATNP/Physics/ArithmeticHamiltonian.lean
grep -n "^theorem eulerProduct_le_tsum " ATNP/Physics/ArithmeticHamiltonian.lean
grep -n "^theorem exp_neg_smul_truncEnergy " ATNP/Physics/ArithmeticHamiltonian.lean
grep -n "^noncomputable def gibbsState " ATNP/Physics/ArithmeticHamiltonian.lean
grep -n "^theorem gibbsState_conjTranspose_mul_self_nonneg " ATNP/Physics/ArithmeticHamiltonian.lean
grep -n "^theorem gibbsState_kms " ATNP/Physics/ArithmeticHamiltonian.lean
grep -n "^noncomputable def diagUnitary " ATNP/Physics/ArithmeticHamiltonian.lean
grep -n "^theorem continuous_diagUnitary_apply " ATNP/Physics/ArithmeticHamiltonian.lean
grep -n "^theorem truncEvolution_real_eq_conj " ATNP/Physics/ArithmeticHamiltonian.lean
grep -n "^theorem truncEvolution_conjTranspose " ATNP/Physics/ArithmeticHamiltonian.lean
grep -n "^theorem eq_gibbsState_of_kms " ATNP/Physics/ArithmeticHamiltonian.lean

grep -n "^theorem norm_eulerRatio_criticalLine " ATNP/Physics/LocalScattering.lean
grep -n "^theorem cayleyS_mem_unitary " ATNP/Physics/LocalScattering.lean
grep -n "^noncomputable def localS " ATNP/Physics/LocalScattering.lean
grep -n "^theorem localS_mem_unitary " ATNP/Physics/LocalScattering.lean
grep -n "^theorem localS_one_sub_mul " ATNP/Physics/LocalScattering.lean
grep -n "^theorem det_localS " ATNP/Physics/LocalScattering.lean
grep -n "^theorem localS_mul_ne " ATNP/Physics/LocalScattering.lean

grep -n "^noncomputable def schemeA " ATNP/Physics/PrimeScattering.lean
grep -n "^theorem schemeA_mem_unitary " ATNP/Physics/PrimeScattering.lean
grep -n "^theorem det_schemeA " ATNP/Physics/PrimeScattering.lean
grep -n "^theorem schemeA_perm " ATNP/Physics/PrimeScattering.lean
grep -n "^def piTensor " ATNP/Physics/PrimeScattering.lean
grep -n "^theorem piTensor_mem_unitary " ATNP/Physics/PrimeScattering.lean
grep -n "^theorem localSchemeA_three_ne_reverse " ATNP/Physics/PrimeScattering.lean
grep -n "^theorem norm_eulerRatioProduct_criticalLine " ATNP/Physics/PrimeScattering.lean

grep -n "^theorem cauchySeq_orderedProd " ATNP/Physics/GlobalScattering.lean
grep -n "^theorem tendsto_orderedProd_unitary " ATNP/Physics/GlobalScattering.lean
grep -n "^theorem tendsto_orderedProd_cayleyS " ATNP/Physics/GlobalScattering.lean
grep -n "^theorem tendsto_localS_criticalLine " ATNP/Physics/GlobalScattering.lean
grep -n "^theorem not_tendsto_localSchemeA " ATNP/Physics/GlobalScattering.lean
grep -n "^theorem not_summable_localS_zero_one " ATNP/Physics/GlobalScattering.lean
grep -n "^theorem not_summable_norm_diagonal_mul_localS_sub_one " ATNP/Physics/GlobalScattering.lean

grep -n "^noncomputable def archZeta " ATNP/Physics/ArchimedeanChannel.lean
grep -n "^theorem archZeta_eq_Gammaℝ " ATNP/Physics/ArchimedeanChannel.lean
grep -n "^theorem norm_archS_criticalLine " ATNP/Physics/ArchimedeanChannel.lean

echo "== Gamma is computed, not written into the archimedean definitions"
if sed -n '/^noncomputable def archZeta /,/^$/p;/^noncomputable def archS /,/^$/p;/^noncomputable def gaussianC /,/^$/p' ATNP/Physics/ArchimedeanChannel.lean | grep -nE "Gamma"; then
  echo "FAIL: Gamma in an archimedean definition"; exit 1
fi

echo "== no zeta in the Bost–Connes skeleton"
if grep -nE "riemannZeta|NumberTheory\.LSeries|ZetaFunction" ATNP/Physics/BostConnes.lean; then
  echo "FAIL: zeta referenced in BostConnes.lean"; exit 1
fi

echo "== zeta in ArithmeticHamiltonian only at real β > 1 (no zeros, no spectrum)"
if grep -nE "riemannZetaZeros|nontrivialZero|ZeroSum|spectrum" ATNP/Physics/ArithmeticHamiltonian.lean; then
  echo "FAIL: zeros or spectrum referenced in ArithmeticHamiltonian.lean"; exit 1
fi

echo "== no zeta / xi / zeros / spectrum in the scattering modules"
if grep -nE "riemannZeta|completedRiemannZeta|NumberTheory\.LSeries|ZetaFunction|riemannZetaZeros|nontrivialZero|ZeroSum|spectrum" ATNP/Physics/LocalScattering.lean ATNP/Physics/PrimeScattering.lean \
    ATNP/Physics/GlobalScattering.lean ATNP/Physics/ArchimedeanChannel.lean; then
  echo "FAIL: zeta, zeros or spectrum referenced in the scattering modules"; exit 1
fi

echo "== no sorry / axiom in ATNP sources"
if grep -rnE "\bsorry\b|^axiom " ATNP ATNP.lean; then
  echo "FAIL: sorry or axiom found"; exit 1
fi

echo "== build"
lake build
lake env lean ATNP.lean
echo "root module OK"
for f in ATNP/Physics/BostConnes.lean ATNP/Physics/ArithmeticHamiltonian.lean \
    ATNP/Physics/LocalScattering.lean ATNP/Physics/PrimeScattering.lean \
    ATNP/Physics/GlobalScattering.lean ATNP/Physics/ArchimedeanChannel.lean; do
  lake env lean "$f"
  echo "$f OK"
done

echo "== Mathlib survey names (#check)"
lake env lean scripts/Month05MathlibSurvey.lean > /dev/null
echo "survey names OK"

echo "== axioms"
out="$(lake env lean scripts/Month05Axioms.lean)"
echo "$out"
# Lean wraps long lines; flatten before counting.
flat="$(tr '\n' ' ' <<<"$out" | tr -s ' ')"
n_total="$(grep -o "depends on axioms" <<<"$flat" | wc -l)"
n_std="$(grep -o "depends on axioms: \[propext, Classical.choice, Quot.sound\]" <<<"$flat" | wc -l)"
n_expected="$(grep -c "^#print axioms" scripts/Month05Axioms.lean)"
if [[ "$n_total" -ne "$n_expected" ]] || [[ "$n_total" -ne "$n_std" ]] || grep -q "sorryAx" <<<"$out"; then
  echo "FAIL: non-standard axioms or missing declarations ($n_std/$n_total/$n_expected)"; exit 1
fi
echo "axioms OK ($n_std declarations, standard three only)"

echo "== all constants of the Month 05 modules (collectAxioms)"
all="$(lake env lean scripts/Month05AxiomsAll.lean)"
echo "$all"
for m in BostConnes ArithmeticHamiltonian LocalScattering PrimeScattering GlobalScattering \
    ArchimedeanChannel; do
  grep -q "module ATNP.Physics.$m: [1-9][0-9]* constants" <<<"$all" || { echo "FAIL: no constants scanned for $m"; exit 1; }
done
grep -q "with non-standard axioms: 0$" <<<"$all" || { echo "FAIL: non-standard axioms in Month 05 constants"; exit 1; }
echo "all-constants axioms OK"
