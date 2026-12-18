#!/usr/bin/env bash
# Tip-bound verification for Month 04. Prints the commit it checked; fails on any mismatch.
set -euo pipefail
cd "$(dirname "$0")/.."

echo "commit: $(git rev-parse HEAD 2>/dev/null || echo unknown)"

echo "== root imports"
grep -n "^import ATNP.Physics.Padic$" ATNP.lean
grep -n "^import ATNP.Physics.Adeles$" ATNP.lean
grep -n "^import ATNP.Physics.AdelicMeasure$" ATNP.lean
grep -n "^import ATNP.Physics.UnitaryDilation$" ATNP.lean
grep -n "^import ATNP.Physics.StrongContinuity$" ATNP.lean
grep -n "^import ATNP.Physics.StoneGenerator$" ATNP.lean
grep -n "^import ATNP.Physics.MellinDynamics$" ATNP.lean
grep -n "^import ATNP.Physics.AdelicScaling$" ATNP.lean

echo "== key declarations"
grep -n "^theorem rat_product_formula" ATNP/Physics/Padic.lean
grep -n "^abbrev RatAdele " ATNP/Physics/Adeles.lean
grep -n "^abbrev RatIdeleClassGroup " ATNP/Physics/Adeles.lean
grep -n "^theorem eventually_norm_finiteAdeleComponent_le_one" ATNP/Physics/Adeles.lean
grep -n "^theorem ratAdele_norm_algebraMap_eq_one" ATNP/Physics/Adeles.lean
grep -n "^noncomputable def ratInfiniteAdeleEquivReal" ATNP/Physics/Adeles.lean
grep -n "^noncomputable def multHaar " ATNP/Physics/AdelicMeasure.lean
grep -n "^theorem multHaar_eq_withDensity" ATNP/Physics/AdelicMeasure.lean
grep -n "^noncomputable def dilation " ATNP/Physics/UnitaryDilation.lean
grep -n "^noncomputable def dilationHom" ATNP/Physics/UnitaryDilation.lean
grep -n "^noncomputable def logCoordEquiv" ATNP/Physics/UnitaryDilation.lean
grep -n "^theorem logCoord_dilation" ATNP/Physics/UnitaryDilation.lean
grep -n "^theorem continuous_translation_apply" ATNP/Physics/StrongContinuity.lean
grep -n "^theorem continuous_dilation_apply" ATNP/Physics/StrongContinuity.lean
grep -n "^theorem tendsto_dilation_sub_zero" ATNP/Physics/StrongContinuity.lean
grep -n "^theorem not_isLocallyFiniteMeasure_multHaar" ATNP/Physics/StrongContinuity.lean
grep -n "^structure StronglyContinuousUnitaryGroup" ATNP/Physics/StoneGenerator.lean
grep -n "^noncomputable def generator " ATNP/Physics/StoneGenerator.lean
grep -n "^theorem generator_isFormalAdjoint" ATNP/Physics/StoneGenerator.lean
grep -n "^def StoneGeneratorStatement" ATNP/Physics/StoneGenerator.lean
grep -n "^noncomputable def dilationGroup " ATNP/Physics/StoneGenerator.lean
grep -n "^theorem mellin_dilation " ATNP/Physics/MellinDynamics.lean
grep -n "^theorem mellin_imagAxis_eq_fourier_logCoord" ATNP/Physics/MellinDynamics.lean
grep -n "^theorem fourier_translate " ATNP/Physics/MellinDynamics.lean
grep -n "^theorem lintegral_sqrt_twist" ATNP/Physics/MellinDynamics.lean
grep -n "^noncomputable def adeleScale " ATNP/Physics/AdelicScaling.lean
grep -n "^theorem adeleScale_orbit" ATNP/Physics/AdelicScaling.lean
echo "== StoneGeneratorStatement is never asserted unconditionally"
if grep -nE "^(theorem|lemma).*: *(dilationGroup|translationGroup)\.StoneGeneratorStatement" ATNP/Physics/*.lean; then
  echo "FAIL: StoneGeneratorStatement stated as a theorem"; exit 1
fi

echo "== no sorry / axiom in ATNP sources"
if grep -rnE "\bsorry\b|^axiom " ATNP ATNP.lean; then
  echo "FAIL: sorry or axiom found"; exit 1
fi

echo "== build"
lake build
lake env lean ATNP.lean
echo "root module OK"
for f in ATNP/Physics/Padic.lean ATNP/Physics/Adeles.lean ATNP/Physics/AdelicMeasure.lean ATNP/Physics/UnitaryDilation.lean \
    ATNP/Physics/StrongContinuity.lean ATNP/Physics/StoneGenerator.lean \
    ATNP/Physics/MellinDynamics.lean ATNP/Physics/AdelicScaling.lean; do
  lake env lean "$f"
  echo "$f OK"
done

echo "== Mathlib survey names (#check)"
lake env lean scripts/Month04MathlibSurvey.lean > /dev/null
echo "survey names OK"

echo "== axioms"
out="$(lake env lean scripts/Month04Axioms.lean)"
echo "$out"
# Lean wraps long lines; flatten before counting.
flat="$(tr '\n' ' ' <<<"$out" | tr -s ' ')"
n_total="$(grep -o "depends on axioms" <<<"$flat" | wc -l)"
n_std="$(grep -o "depends on axioms: \[propext, Classical.choice, Quot.sound\]" <<<"$flat" | wc -l)"
n_expected="$(grep -c "^#print axioms" scripts/Month04Axioms.lean)"
if [[ "$n_total" -ne "$n_expected" ]] || [[ "$n_total" -ne "$n_std" ]] || grep -q "sorryAx" <<<"$out"; then
  echo "FAIL: non-standard axioms or missing declarations ($n_std/$n_total/$n_expected)"; exit 1
fi
echo "axioms OK ($n_std declarations, standard three only)"

echo "== all constants of the eight Month 04 modules (collectAxioms)"
all="$(lake env lean scripts/Month04AxiomsAll.lean)"
echo "$all"
for m in Padic Adeles AdelicMeasure UnitaryDilation StrongContinuity StoneGenerator MellinDynamics AdelicScaling; do
  grep -q "module ATNP.Physics.$m: [1-9][0-9]* constants" <<<"$all" || { echo "FAIL: no constants scanned for $m"; exit 1; }
done
grep -q "with non-standard axioms: 0$" <<<"$all" || { echo "FAIL: non-standard axioms in Month 04 constants"; exit 1; }
echo "all-constants axioms OK"
