#!/usr/bin/env bash
# Tip-bound verification for Month 06. Prints the commit it checked; fails on any mismatch.
set -euo pipefail
cd "$(dirname "$0")/.."

echo "commit: $(git rev-parse HEAD 2>/dev/null || echo unknown)"

echo "== root imports"
grep -n "^import ATNP.Physics.BostConnesAlgebra$" ATNP.lean
grep -n "^import ATNP.Physics.BostConnesDynamics$" ATNP.lean

echo "== key declarations"
grep -n "^abbrev BCGroupAlg " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^instance bcInstStarRing " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^instance bcInstStarModule " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^theorem star_single " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^theorem star_single_mul_self " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^theorem star_heckeProj " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^def ratChar " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^theorem ratChar_eq_one_iff " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^def bcPhase " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^def bcIso " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^def bcIsoAdj " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^theorem adjoint_bcIso " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^theorem bcIso_one " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^theorem bcIso_two_mul_adjoint_ne_one " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^theorem adjoint_bcIso_mul_bcIso " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^theorem bcIso_mul " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^theorem bcIso_mul_adjoint_comm " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^theorem bcPhase_add " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^theorem adjoint_bcPhase " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^theorem adjoint_bcIso_mul_bcPhase_mul_bcIso " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^theorem sum_fiberFinset_bcChar_of_not_dvd " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^theorem bcIso_mul_bcPhase_mul_adjoint " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^def bcRegular " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^theorem bcRegular_star " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^theorem bcIso_mul_adjoint_eq_heckeProj " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^structure BCRep " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^def BCRep.regular " ATNP/Physics/BostConnesAlgebra.lean
grep -n "^theorem μ_one " ATNP/Physics/BostConnesDynamics.lean
grep -n "^theorem e_mem_unitary " ATNP/Physics/BostConnesDynamics.lean
grep -n "^def bcU " ATNP/Physics/BostConnesDynamics.lean
grep -n "^def bcEvol " ATNP/Physics/BostConnesDynamics.lean
grep -n "^theorem bcEvol_zero " ATNP/Physics/BostConnesDynamics.lean
grep -n "^theorem bcEvol_add " ATNP/Physics/BostConnesDynamics.lean
grep -n "^theorem norm_bcEvol " ATNP/Physics/BostConnesDynamics.lean
grep -n "^theorem bcEvol_bcPhase " ATNP/Physics/BostConnesDynamics.lean
grep -n "^theorem bcEvol_bcIso " ATNP/Physics/BostConnesDynamics.lean
grep -n "^theorem bcEvol_bcIsoAdj " ATNP/Physics/BostConnesDynamics.lean
grep -n "^def twist " ATNP/Physics/BostConnesDynamics.lean
grep -n "^theorem regular_twist_μ " ATNP/Physics/BostConnesDynamics.lean
grep -n "^def bcAlg " ATNP/Physics/BostConnesDynamics.lean
grep -n "^theorem bcEvol_mem_bcAlg " ATNP/Physics/BostConnesDynamics.lean
grep -n "^theorem bcEvol_mem_bcAlg_closure " ATNP/Physics/BostConnesDynamics.lean
grep -n "^theorem continuous_bcEvol_of_mem_closure " ATNP/Physics/BostConnesDynamics.lean
grep -n "^def bcPartition " ATNP/Physics/BostConnesDynamics.lean
grep -n "^def kmsState " ATNP/Physics/BostConnesDynamics.lean
grep -n "^theorem kmsState_one " ATNP/Physics/BostConnesDynamics.lean
grep -n "^theorem kmsState_star_mul_self_nonneg " ATNP/Physics/BostConnesDynamics.lean
grep -n "^theorem kmsState_bcEvol " ATNP/Physics/BostConnesDynamics.lean
grep -n "^theorem kms_bcPhase " ATNP/Physics/BostConnesDynamics.lean
grep -n "^theorem kms_bcIso " ATNP/Physics/BostConnesDynamics.lean
grep -n "^theorem kms_bcIsoAdj " ATNP/Physics/BostConnesDynamics.lean
grep -n "^theorem kms_monomial " ATNP/Physics/BostConnesDynamics.lean

echo "== frozen Month 05 modules untouched by Weeks 01–02 (no star instance added there)"
if grep -nE "instance .*Star" ATNP/Physics/BostConnes.lean ATNP/Physics/ArithmeticHamiltonian.lean; then
  echo "FAIL: star instance in a Month 05 module"; exit 1
fi

echo "== no zeta / zeros / spectrum / KMS / time evolution in BostConnesAlgebra"
if grep -nE "riemannZeta|completedRiemannZeta|NumberTheory\.LSeries|ZetaFunction|riemannZetaZeros|nontrivialZero|ZeroSum|spectrum|gibbsState|diagUnitary|kms" ATNP/Physics/BostConnesAlgebra.lean; then
  echo "FAIL: forbidden reference in BostConnesAlgebra.lean"; exit 1
fi

echo "== no zeta / L-series / zeros / spectrum / Month 05 Gibbs data in BostConnesDynamics"
if grep -nE "riemannZeta|completedRiemannZeta|LSeries|ZetaFunction|riemannZetaZeros|nontrivialZero|ZeroSum|spectrum|gibbsState|partitionFn" ATNP/Physics/BostConnesDynamics.lean; then
  echo "FAIL: forbidden reference in BostConnesDynamics.lean"; exit 1
fi

echo "== boundaries stated in the module docstrings"
grep -n "faithfulness of the regular representation is not" ATNP/Physics/BostConnesAlgebra.lean
grep -n "not\*\* the universal Bost–Connes C\*-algebra" ATNP/Physics/BostConnesDynamics.lean
grep -n "no classification of KMS states and no phase" ATNP/Physics/BostConnesDynamics.lean
grep -n 'no `ζ` is used or identified' ATNP/Physics/BostConnesDynamics.lean

echo "== no sorry / axiom in ATNP sources"
if grep -rnE "\bsorry\b|^axiom " ATNP ATNP.lean; then
  echo "FAIL: sorry or axiom found"; exit 1
fi

echo "== build"
lake build
lake env lean ATNP.lean
echo "root module OK"
for f in ATNP/Physics/BostConnesAlgebra.lean ATNP/Physics/BostConnesDynamics.lean; do
  lake env lean "$f"
  echo "$f OK"
done

echo "== Mathlib survey names (#check / #synth)"
lake env lean scripts/Month06MathlibSurvey.lean > /dev/null
echo "survey names OK"

echo "== axioms"
out="$(lake env lean scripts/Month06Axioms.lean)"
echo "$out"
# Lean wraps long lines; flatten before counting.
flat="$(tr '\n' ' ' <<<"$out" | tr -s ' ')"
n_total="$(grep -o "depends on axioms" <<<"$flat" | wc -l)"
n_std="$(grep -o "depends on axioms: \[propext, Classical.choice, Quot.sound\]" <<<"$flat" | wc -l)"
n_none="$( (grep -o "does not depend on any axioms" <<<"$flat" || true) | wc -l)"
n_expected="$(grep -c "^#print axioms" scripts/Month06Axioms.lean)"
if [[ "$((n_total + n_none))" -ne "$n_expected" ]] || [[ "$n_total" -ne "$n_std" ]] || grep -q "sorryAx" <<<"$out"; then
  echo "FAIL: non-standard axioms or missing declarations ($n_std/$n_total/$n_none/$n_expected)"; exit 1
fi
echo "axioms OK ($n_std with the standard three, $n_none with none; $n_expected declarations)"

echo "== all constants of the Month 06 modules (collectAxioms)"
all="$(lake env lean scripts/Month06AxiomsAll.lean)"
echo "$all"
for m in BostConnesAlgebra BostConnesDynamics; do
  grep -q "module ATNP.Physics.$m: [1-9][0-9]* constants" <<<"$all" || { echo "FAIL: no constants scanned for $m"; exit 1; }
done
grep -q "with non-standard axioms: 0$" <<<"$all" || { echo "FAIL: non-standard axioms in Month 06 constants"; exit 1; }
echo "all-constants axioms OK"

echo "== dependency closure, BCRep fields, uses of bcIso_mul_bcPhase_mul_adjoint"
dep="$(lake env lean scripts/Month06DependencyAudit.lean)"
echo "$dep"
grep -q "forbidden in closure: 0$" <<<"$dep" || { echo "FAIL: dependency audit"; exit 1; }
grep -q "^BCRep fields (10)" <<<"$dep" || { echo "FAIL: BCRep fields"; exit 1; }
echo "dependency audit OK"
