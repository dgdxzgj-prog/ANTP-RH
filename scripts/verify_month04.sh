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

echo "== no sorry / axiom in ATNP sources"
if grep -rnE "\bsorry\b|^axiom " ATNP ATNP.lean; then
  echo "FAIL: sorry or axiom found"; exit 1
fi

echo "== build"
lake build
lake env lean ATNP.lean
echo "root module OK"
for f in ATNP/Physics/Padic.lean ATNP/Physics/Adeles.lean ATNP/Physics/AdelicMeasure.lean ATNP/Physics/UnitaryDilation.lean; do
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
