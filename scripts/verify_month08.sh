#!/usr/bin/env bash
# Tip-bound verification for Month 08. Prints the commit it checked; fails on any mismatch.
set -euo pipefail
cd "$(dirname "$0")/.."

echo "commit: $(git rev-parse HEAD 2>/dev/null || echo unknown)"

T=ATNP/Tensor/ArithmeticTensorSpectrum.lean
N=ATNP/NumberTheory/PrimeExcess.lean
AG=ATNP/Tensor/ArithmeticGain.lean
GC=ATNP/Tensor/GainContradiction.lean

echo "== root import"
grep -n "^import ATNP.Tensor.ArithmeticTensorSpectrum$" ATNP.lean
grep -n "^import ATNP.NumberTheory.PrimeExcess$" ATNP.lean
grep -n "^import ATNP.Tensor.ArithmeticGain$" ATNP.lean
grep -n "^import ATNP.Tensor.GainContradiction$" ATNP.lean

echo "== month-07 freeze: 29 modules unchanged (scripts/Month07Final.sha256)"
test "$(wc -l < scripts/Month07Final.sha256)" -eq 29
sha256sum -c scripts/Month07Final.sha256

echo "== week-02 tensor module unchanged since the finite-domain revision (scripts/Month08Week02.sha256)"
sha256sum -c scripts/Month08Week02.sha256

echo "== week-03 number-theory module unchanged (scripts/Month08Week03.sha256)"
sha256sum -c scripts/Month08Week03.sha256

echo "== month-08 freeze list: 4 modules (scripts/Month08Final.sha256)"
test "$(wc -l < scripts/Month08Final.sha256)" -eq 4
sha256sum -c scripts/Month08Final.sha256

echo "== key declarations"
for d in "abbrev Tensor3" "def mode₁" "def mode₂" "def mode₃" "def Restricts" \
  "theorem Restricts.refl" "theorem Restricts.trans" "theorem Restricts.rotate" "def rotate" \
  "def flat₁" "noncomputable def flatRank₁" "noncomputable def flatRank₂" \
  "noncomputable def flatRank₃" "theorem flatRank₁_zero" "theorem flatRank₁_le_of_restricts" \
  "theorem flatRank₂_le_of_restricts" "theorem flatRank₃_le_of_restricts" "def unitTensor" \
  "theorem flatRank₁_unitTensor" "theorem flatRank₂_unitTensor" "theorem flatRank₃_unitTensor" \
  "theorem exists_restricts_unitTensor" "noncomputable def tensorRank" "theorem tensorRank_zero" \
  "theorem flatRank₁_le_tensorRank" "theorem flatRank₂_le_tensorRank" \
  "theorem flatRank₃_le_tensorRank" "theorem tensorRank_le_of_restricts" \
  "theorem restricts_unitTensor_iff" "theorem tensorRank_unitTensor" "def simpleTensor" \
  "theorem tensorRank_simpleTensor_le" "theorem flatRank₁_simpleTensor_le" \
  "theorem not_restricts_unitTensor_two_simpleTensor" "def wTensor" "theorem flatRank₁_wTensor" \
  "theorem flatRank₂_wTensor" "theorem flatRank₃_wTensor" \
  "theorem restricts_wTensor_unitTensor_three" "theorem two_le_tensorRank_wTensor" \
  "theorem tensorRank_wTensor_le_three"; do
  grep -nE "^$d( |$)" "$T"
done

echo "== ArithmeticTensorSpectrum imports Mathlib.LinearAlgebra.Matrix.Rank only"
test "$(grep -cE "^(public )?import " "$T")" -eq 1
grep -nE "^public import Mathlib\.LinearAlgebra\.Matrix\.Rank$" "$T"

echo "== no zeta / L-series / Weil / Physics / Bost–Connes / entropy / external code in $T (code after the module docstring)"
if sed '1,/^namespace ATNP$/d' "$T" | grep -nE "riemannZeta|completedRiemannZeta|LSeries|[Zz]eta|ATNP\.Weil|ATNP\.Physics|BostConnes|entropy|multiInfo|gainRate|ptrace|OAI|[Oo]pen[Aa][Ii]|openai|ERH|Schanuel|IsPoint|Scaled|Price"; then
  echo "FAIL: forbidden reference"; exit 1
fi

echo "== no axiom / sorry / native_decide / structure / class in $T"
if grep -nE "^axiom |\bsorry\b|native_decide|^(structure|class) " "$T"; then
  echo "FAIL: forbidden construct"; exit 1
fi

echo "== boundaries stated in the module docstring"
grep -n "\*\*finite model\*\*" "$T"
grep -n "not the asymptotic spectrum of tensors" "$T"
grep -n "nothing here is a" "$T"
grep -n "Strassen spectral point" "$T"
grep -n "No \`ζ\`, no L-series, no Euler factors, no entropy, no external code" "$T"
grep -n "All definitions are new this week" "$T"
grep -n "function satisfying part of the spectral-point" "$T"
grep -n "Multiplicativity under the tensor" "$T"
grep -n "Tensor rank is not a spectral" "$T"
grep -n "not proven here" "$T"

echo "== week 03: key declarations in $N"
for d in "noncomputable def mertensWeight" "theorem mertensWeight_nonneg" "theorem mertensWeight_le" \
  "def PsiExcess" "def PsiDeficit" "def ThetaExcess" "def ThetaDeficit" \
  "theorem eventually_two_sqrt_mul_log_le" "theorem thetaExcess_of_psiExcess" \
  "theorem thetaDeficit_of_psiDeficit" "theorem not_isBigO_of_frequently" \
  "theorem not_isBigO_of_psiExcess" "theorem not_isBigO_of_thetaExcess" \
  "def LandauOscillationStatement" "theorem thetaOscillation_of_landau"; do
  grep -nE "^$d( |$)" "$N"
done

echo "== PrimeExcess imports exactly Chebyshev, RiemannZeta, Pow.Asymptotics"
test "$(grep -cE "^(public )?import " "$N")" -eq 3
grep -nE "^public import Mathlib\.NumberTheory\.Chebyshev$" "$N"
grep -nE "^public import Mathlib\.NumberTheory\.LSeries\.RiemannZeta$" "$N"
grep -nE "^public import Mathlib\.Analysis\.SpecialFunctions\.Pow\.Asymptotics$" "$N"

echo "== no tensor / Weil / Physics / Bost–Connes / entropy / external code in $N (code after the module docstring)"
if sed '1,/^namespace ATNP$/d' "$N" | grep -nE "ATNP\.Tensor|Tensor3|flatRank|tensorRank|ATNP\.Weil|ATNP\.Physics|BostConnes|entropy|multiInfo|gainRate|ptrace|OAI|[Oo]pen[Aa][Ii]|openai|ERH|Schanuel|IsPoint|Scaled|Price"; then
  echo "FAIL: forbidden reference"; exit 1
fi

echo "== no axiom / sorry / native_decide / structure / class in $N"
if grep -nE "^axiom |\bsorry\b|native_decide|^(structure|class) " "$N"; then
  echo "FAIL: forbidden construct"; exit 1
fi

echo "== boundaries stated in the PrimeExcess docstring"
grep -n "\*\*does not prove any prime excess" "$N"
grep -n "unconditionally\*\*" "$N"
grep -n '\*\*unproven `Prop`\*\*' "$N"
grep -n "is \*\*conditional\*\* on it" "$N"
grep -n "frequently, not eventually" "$N"
grep -n "not stated here" "$N"
grep -n "Never used as an axiom" "$N"

echo "== week 04: key declarations in $AG"
for d in "noncomputable def normalizedGain" "noncomputable def configGain" \
  "theorem normalizedGain_zero_outputs" "theorem normalizedGain_le_iff" \
  "theorem le_normalizedGain_iff" "theorem normalizedGain_neg_iff" \
  "theorem normalizedGain_anti_charge" "theorem normalizedGain_shift" "theorem normalizedGain_smul"; do
  grep -nE "^$d( |$)" "$AG"
done

echo "== week 04: key declarations in $GC"
for d in "def UpperBound" "def LowerBound" "def SwappedLowerBound" "def FrequentLowerBound" \
  "def UnconditionalUpperBound" "theorem gain_contradiction_pointwise" \
  "theorem eventually_not_excess" "theorem gain_contradiction" "theorem UpperBound.of_forall" \
  "theorem not_unconditionalUpper_and_lower" "theorem gain_contradiction_configGain" \
  "def reviewGain" "theorem swappedLower_consistent" "theorem frequentLower_consistent" \
  "theorem separateAdmissible_consistent" "theorem upper_lower_consistent_without_excess"; do
  grep -nE "^$d( |$)" "$GC"
done

echo "== ArithmeticGain imports exactly Order.Field.Basic, Real.Basic, Linarith, Ring"
test "$(grep -cE "^(public )?import " "$AG")" -eq 4
grep -nE "^public import Mathlib\.Algebra\.Order\.Field\.Basic$" "$AG"
grep -nE "^public import Mathlib\.Basic\.Real\.Basic$" "$AG"
grep -nE "^public import Mathlib\.Tactic\.Linarith$" "$AG"
grep -nE "^public import Mathlib\.Tactic\.Ring$" "$AG"

echo "== GainContradiction imports exactly ArithmeticGain, Nat.Even, Archimedean.Real, AtTopBot"
test "$(grep -cE "^(public )?import " "$GC")" -eq 4
grep -nE "^public import ATNP\.Tensor\.ArithmeticGain$" "$GC"
grep -nE "^public import Mathlib\.Algebra\.Group\.Nat\.Even$" "$GC"
grep -nE "^public import Mathlib\.Algebra\.Order\.Archimedean\.Real\.Basic$" "$GC"
grep -nE "^public import Mathlib\.Order\.Filter\.AtTopBot\.Basic$" "$GC"

for F in "$AG" "$GC"; do
  echo "== no zeta / primes / number theory / Weil / Physics / entropy / external code in $F (code after the module docstring)"
  if sed '1,/^namespace ATNP$/d' "$F" | grep -nE "riemannZeta|LSeries|[Zz]eta|Chebyshev|Nat\.Prime|primeCounting|ATNP\.NumberTheory|PrimeExcess|mertensWeight|Landau|ATNP\.Weil|ATNP\.Physics|BostConnes|entropy|multiInfo|gainRate|ptrace|OAI|[Oo]pen[Aa][Ii]|openai|ERH|ColdPrice|DigitPrime|Excess "; then
    echo "FAIL: forbidden reference"; exit 1
  fi
  echo "== no axiom / sorry / native_decide / structure / class in $F"
  if grep -nE "^axiom |\bsorry\b|native_decide|^(structure|class) " "$F"; then
    echo "FAIL: forbidden construct"; exit 1
  fi
done

echo "== boundaries stated in the week-04 docstrings"
grep -n "Tensor layer. Imports Mathlib only; no \`ζ\`" "$AG"
grep -n "All definitions are new this week" "$AG"
grep -n "does not$" "$AG"
grep -n "define any price, any tensor construction, or any arithmetic bound" "$AG"
grep -n "Tensor layer. Imports \`ATNP.Tensor.ArithmeticGain\` and Mathlib only; no \`ζ\`" "$GC"
grep -n "All definitions are new this week" "$GC"
grep -n "\*\*logical$" "$GC"
grep -n "it does not construct any upper bound, any lower bound, any price or any excess" "$GC"
grep -n "An abstract contradiction is not a concrete one" "$GC"
grep -n "\*\*same\*\* \`adm\` and the \*\*same\*\* \`G\`" "$GC"
grep -n "construct no$" ATNP.lean
grep -n "nothing there is an arithmetic statement" ATNP.lean

echo "== no sorry / axiom in ATNP sources"
if grep -rnE "\bsorry\b|^axiom " ATNP ATNP.lean; then
  echo "FAIL: sorry or axiom found"; exit 1
fi

echo "== build"
lake build
lake env lean ATNP.lean
echo "root module OK"
lake env lean "$T"
echo "$T OK"
lake env lean "$N"
echo "$N OK"
for F in "$AG" "$GC"; do
  w="$(lake env lean "$F" 2>&1)"
  if [[ -n "$w" ]]; then echo "$w"; echo "FAIL: $F has warnings or errors"; exit 1; fi
  echo "$F OK (no warnings)"
done

echo "== axioms"
out="$(lake env lean scripts/Month08Axioms.lean)"
echo "$out"
flat="$(tr '\n' ' ' <<<"$out" | tr -s ' ')"
n_total="$(grep -o "depends on axioms" <<<"$flat" | wc -l)"
n_std="$( (grep -oE "depends on axioms: \[(propext|Classical\.choice|Quot\.sound)(, (propext|Classical\.choice|Quot\.sound))*\]" <<<"$flat" || true) | wc -l)"
n_none="$( (grep -o "does not depend on any axioms" <<<"$flat" || true) | wc -l)"
n_expected="$(grep -c "^#print axioms" scripts/Month08Axioms.lean)"
if [[ "$((n_total + n_none))" -ne "$n_expected" ]] || [[ "$n_total" -ne "$n_std" ]] || grep -q "sorryAx" <<<"$out"; then
  echo "FAIL: non-standard axioms or missing declarations ($n_std/$n_total/$n_none/$n_expected)"; exit 1
fi
echo "axioms OK ($n_std within the standard three, $n_none with none; $n_expected declarations)"

echo "== all constants of the Month 08 modules (collectAxioms)"
all="$(lake env lean scripts/Month08AxiomsAll.lean)"
echo "$all"
grep -q "module ATNP.Tensor.ArithmeticTensorSpectrum: [1-9][0-9]* constants" <<<"$all" || { echo "FAIL: no constants scanned"; exit 1; }
grep -q "module ATNP.NumberTheory.PrimeExcess: [1-9][0-9]* constants" <<<"$all" || { echo "FAIL: no PrimeExcess constants scanned"; exit 1; }
grep -q "module ATNP.Tensor.ArithmeticGain: [1-9][0-9]* constants" <<<"$all" || { echo "FAIL: no ArithmeticGain constants scanned"; exit 1; }
grep -q "module ATNP.Tensor.GainContradiction: [1-9][0-9]* constants" <<<"$all" || { echo "FAIL: no GainContradiction constants scanned"; exit 1; }
grep -q "with non-standard axioms: 0$" <<<"$all" || { echo "FAIL: non-standard axioms in Month 08 constants"; exit 1; }
echo "all-constants axioms OK"

echo "== dependency layers: file imports, declaration calls, proof dependencies"
dep="$(lake env lean scripts/Month08DependencyAudit.lean)"
echo "$dep"
depflat="$(tr '\n' ' ' <<<"$dep" | tr -s ' ')"
for L in "tensor layer" "number-theory layer" "gain layer (ArithmeticGain)" "gain layer (GainContradiction)"; do
  grep -q "$L layer 2 (declaration calls, proofs not followed): closure size [0-9]*; forbidden: 0" <<<"$depflat" || { echo "FAIL: $L layer 2"; exit 1; }
  grep -q "$L layer 3 (proof dependencies): closure size [0-9]*; forbidden: 0" <<<"$depflat" || { echo "FAIL: $L layer 3"; exit 1; }
  grep -q "$L ATNP modules outside the whitelist: 0" <<<"$depflat" || { echo "FAIL: $L module whitelist"; exit 1; }
  grep -q "$L positive controls .* in the layer-3 closure: true" <<<"$depflat" || { echo "FAIL: $L positive controls"; exit 1; }
done
grep -q "tensor layer layer 1 (file imports): [0-9]* modules; other ATNP modules: 0; L-series/zeta modules: 0; whitelisted ATNP imports: \[\]" <<<"$depflat" || { echo "FAIL: tensor layer 1"; exit 1; }
grep -q "gain layer (ArithmeticGain) layer 1 (file imports): [0-9]* modules; other ATNP modules: 0; L-series/zeta modules: 0; whitelisted ATNP imports: \[\]" <<<"$depflat" || { echo "FAIL: ArithmeticGain layer 1"; exit 1; }
grep -q "gain layer (GainContradiction) layer 1 (file imports): [0-9]* modules; other ATNP modules: 0; L-series/zeta modules: 0; whitelisted ATNP imports: \[ATNP.Tensor.ArithmeticGain\]" <<<"$depflat" || { echo "FAIL: GainContradiction layer 1"; exit 1; }
grep -q "gain layer (GainContradiction) ATNP modules in the layer-3 closure (2): \[ATNP.Tensor.ArithmeticGain, ATNP.Tensor.GainContradiction\]" <<<"$depflat" || { echo "FAIL: GainContradiction layer-3 modules"; exit 1; }
grep -q "number-theory layer layer 1 (file imports): [0-9]* modules; other ATNP modules: 0;" <<<"$depflat" || { echo "FAIL: number-theory layer 1"; exit 1; }
grep -q "conditional use of LandauOscillationStatement: OK" <<<"$depflat" || { echo "FAIL: conditional use"; exit 1; }
echo "dependency audit OK"
