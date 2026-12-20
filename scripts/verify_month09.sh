#!/usr/bin/env bash
# Tip-bound verification for Month 09. Prints the commit it checked; fails on any mismatch.
set -euo pipefail
cd "$(dirname "$0")/.."

echo "commit: $(git rev-parse HEAD 2>/dev/null || echo unknown)"

F=ATNP/NumberTheory/FrobeniusStructure.lean
G=ATNP/NumberTheory/DworkDivisibility.lean
H=ATNP/Weil/MulConvolution.lean
I=ATNP/Tensor/TensorMultiplicity.lean
J=ATNP/Weil/RestrictedGram.lean
K=ATNP/Tensor/KroneckerRank.lean
M=ATNP/Tensor/LocalGlobalGain.lean
N=ATNP/Weil/GramExpansion.lean

echo "== root import"
grep -n "^import ATNP.NumberTheory.FrobeniusStructure$" ATNP.lean
grep -n "^import ATNP.NumberTheory.DworkDivisibility$" ATNP.lean
grep -n "^import ATNP.Weil.MulConvolution$" ATNP.lean
grep -n "^import ATNP.Tensor.TensorMultiplicity$" ATNP.lean
grep -n "^import ATNP.Weil.RestrictedGram$" ATNP.lean
grep -n "^import ATNP.Tensor.KroneckerRank$" ATNP.lean
grep -n "^import ATNP.Tensor.LocalGlobalGain$" ATNP.lean
grep -n "^import ATNP.Weil.GramExpansion$" ATNP.lean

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

echo "== week 03 (main line A): key declarations in $I"
for d in "theorem det_mul_eq_sum_fun" "def MinorDvd" "theorem minorDvd_zero_iff" \
  "theorem minorDvd_size_zero_iff" "theorem minorDvd_of_card_lt" "theorem MinorDvd.dvd" \
  "theorem MinorDvd.submatrix" "theorem minorDvd_submatrix_equiv_iff" \
  "theorem MinorDvd.succ" "theorem MinorDvd.mono" \
  "theorem minorDvd_zero_iff_forall_pow" "theorem submatrix_mul_submatrix" \
  "theorem MinorDvd.mul_right" "theorem MinorDvd.transpose" "theorem MinorDvd.mul_left" \
  "theorem MinorDvd.mul_mul" "theorem minorDvd_pow_of_dvd_entries" \
  "theorem exists_linearIndependent_rows" "theorem le_rank_iff_exists_det_ne_zero" \
  "theorem rank_lt_iff_det_eq_zero" "theorem rank_map_zmod_lt_iff" "theorem rank_map_rat_lt_iff" \
  "theorem rank_map_zmod_le_rank_map_rat" "theorem rank_map_zmod_lt_rank_map_rat_iff" "def iflat₁" \
  "def iflat₂" "def iflat₃" "def castT" "theorem flatRank₁_castT" "theorem flatRank₂_castT" \
  "theorem flatRank₃_castT" "def iRestrict" "def IntRestricts" "theorem iflat₁_iRestrict" \
  "theorem iflat₂_iRestrict" "theorem iflat₃_iRestrict" "theorem IntRestricts.minorDvd₁" \
  "theorem IntRestricts.minorDvd₂" "theorem IntRestricts.minorDvd₃" \
  "theorem flatRank₁_castT_zmod_lt_iff" "theorem flatRank₂_castT_zmod_lt_iff" \
  "theorem flatRank₃_castT_zmod_lt_iff" "theorem flatRank₁_castT_zmod_le" \
  "theorem flatRank₂_castT_zmod_le" "theorem flatRank₃_castT_zmod_le" \
  "theorem flatRank₁_castT_zmod_lt_iff_minorDvd" "theorem flatRank₂_castT_zmod_lt_iff_minorDvd" \
  "theorem flatRank₃_castT_zmod_lt_iff_minorDvd" "theorem castT_zmod_pow" \
  "theorem castT_zmod_natCast_mul" "theorem flatRank₁_castT_rat_mul" "theorem minorDvd_zero_ones" \
  "theorem not_natCast_dvd_one" "def localDvdTensor" "theorem localDvdTensor_dvd" \
  "theorem flatRank₁_castT_localDvdTensor" "theorem flatRank₁_localDvdTensor_eq" "def digitEncode" \
  "theorem digitEncode_val" "theorem digitEncode_injective" "theorem digit_collision"; do
  grep -nE "^$d( |$)" "$I"
done

echo "== TensorMultiplicity imports exactly ArithmeticTensorSpectrum and three Mathlib modules"
test "$(grep -cE "^(public )?import " "$I")" -eq 4
for m in ATNP.Tensor.ArithmeticTensorSpectrum Mathlib.Algebra.Field.ZMod Mathlib.FieldTheory.Finite.Basic \
  Mathlib.Algebra.BigOperators.Fin; do
  grep -nE "^public import ${m//./\\.}$" "$I"
done

echo "== no zeta / number-theory layer / Frobenius / Dwork / external code in $I (code after the docstring)"
if sed '1,/^namespace ATNP$/d' "$I" | grep -nE "riemannZeta|LSeries|[Zz]eta|NumberTheory|PrimeExcess|Frobenius|frob|Dwork|ArtinHasse|ahCoeff|DivWeightGE|entropy|OAI|[Oo]pen[Aa][Ii]|openai"; then
  echo "FAIL: forbidden reference"; exit 1
fi

echo "== no axiom / sorry / native_decide / structure / class in $I"
if grep -nE "^axiom |\bsorry\b|native_decide|^(structure|class) " "$I"; then
  echo "FAIL: forbidden construct"; exit 1
fi

echo "== boundaries stated in the TensorMultiplicity docstring"
grep -n "No \`ATNP.NumberTheory.\*\`, no \`ζ\`, no Frobenius" "$I"
grep -n "it does not go through Frobenius or Dwork" "$I"
grep -n "Nothing here is a Strassen spectral point" "$I"
grep -n "That is a reduction statement; it does not go through Frobenius" ATNP.lean

echo "== week 03 (main line B): key declarations in $J"
for d in "theorem logConv_invol_swap" "theorem mulConv_invol_swap" "theorem mulConv_invol_swap_one" \
  "theorem poleCorrection_swap" "theorem primePowerTerm_swap" "theorem primePowerContribution_swap" \
  "theorem archimedeanIntegrand_swap" "theorem archimedeanContribution_swap" \
  "noncomputable def weilGram" "theorem weilGram_swap" "theorem weilGram_self_im" \
  "theorem mulConv_invol_self_one" "theorem archimedeanConstant_pos" \
  "theorem poleCorrection_mulConv_invol_self" "theorem archimedeanConstTerm_self_nonpos" \
  "theorem weilGram_self_of_small_support"; do
  grep -nE "^$d( |$)" "$J"
done

echo "== RestrictedGram imports exactly MulConvolution"
test "$(grep -cE "^(public )?import " "$J")" -eq 1
grep -nE "^public import ATNP\.Weil\.MulConvolution$" "$J"

echo "== no zeta / tensor / external code, no explicit-formula hypothesis, no positivity in $J"
if sed '1,/^namespace ATNP$/d' "$J" | grep -nE "riemannZeta|LSeries|[Zz]eta|PrimeExcess|Tensor|OAI|[Oo]pen[Aa][Ii]|openai|ExplicitFormulaStatement|RiemannHypothesis|weilQuadraticForm|PosSemidef|PosDef"; then
  echo "FAIL: forbidden reference"; exit 1
fi

echo "== no axiom / sorry / native_decide / structure / class in $J"
if grep -nE "^axiom |\bsorry\b|native_decide|^(structure|class) " "$J"; then
  echo "FAIL: forbidden construct"; exit 1
fi

echo "== boundaries stated in the RestrictedGram docstring"
grep -n "There is no positivity statement here" "$J"
grep -n "is not proved or assumed. Weil positivity" "$J"
grep -n "It proves no positivity, and the$" ATNP.lean

echo "== week 04 (main line A): key declarations in $K"
for d in "theorem exists_rank_factorization" "theorem rank_kronecker" "theorem rank_fromBlocks_zero" \
  "theorem det_kronecker_submatrix" "theorem map_kronecker" "theorem MinorDvd.dvd_of_kronecker" \
  "theorem dvd_det_kronecker_submatrix" "theorem MinorDvd.kronecker_one" \
  "theorem MinorDvd.kronecker_left" "theorem minorDvd_mul_mul_iff" "theorem minorDvd_two_diag" \
  "theorem not_minorDvd_two_diag_kronecker_one" "def iTensorProd" "theorem iflat₁_iTensorProd" \
  "theorem iflat₂_iTensorProd" "theorem iflat₃_iTensorProd" "theorem flatRank₁_castT_iTensorProd" \
  "theorem flatRank₂_castT_iTensorProd" "theorem flatRank₃_castT_iTensorProd" \
  "theorem nat_mul_lt_mul_iff" "theorem flatRank₁_iTensorProd_drop_iff" \
  "theorem minorDvd_iflat₁_iTensorProd_iff" "theorem flatRank₁_iTensorProd_deficiency" \
  "theorem flatRank₁_iTensorProd_not_drop_of_rank_zero" "theorem iTensorProd_zero_right" \
  "theorem rank_eq_rank_submatrix_of_zero" "def iTensorSum" "def sumEmb" "theorem sumEmb_injective" \
  "theorem mem_range_sumEmb_of" "theorem flatRank₁_castT_iTensorSum" \
  "theorem flatRank₂_castT_iTensorSum" "theorem flatRank₃_castT_iTensorSum" \
  "theorem flatRank₁_iTensorSum_drop_iff" "theorem minorDvd_iflat₁_iTensorSum_iff"; do
  grep -nE "^$d( |$)" "$K"
done

echo "== KroneckerRank imports exactly TensorMultiplicity and one Mathlib module"
test "$(grep -cE "^(public )?import " "$K")" -eq 2
grep -nE "^public import ATNP\.Tensor\.TensorMultiplicity$" "$K"
grep -nE "^public import Mathlib\.LinearAlgebra\.Matrix\.Kronecker$" "$K"

echo "== no zeta / number-theory layer / Frobenius / Dwork / external code in $K (code after the docstring)"
if sed '1,/^namespace ATNP$/d' "$K" | grep -nE "riemannZeta|LSeries|[Zz]eta|NumberTheory|PrimeExcess|Frobenius|frob|Dwork|ArtinHasse|ahCoeff|DivWeightGE|entropy|OAI|[Oo]pen[Aa][Ii]|openai"; then
  echo "FAIL: forbidden reference"; exit 1
fi

echo "== no axiom / sorry / native_decide / structure / class in $K"
if grep -nE "^axiom |\bsorry\b|native_decide|^(structure|class) " "$K"; then
  echo "FAIL: forbidden construct"; exit 1
fi

echo "== boundaries stated in the KroneckerRank docstring"
grep -n "No \`ATNP.NumberTheory.\*\`, no \`ζ\`, no Frobenius" "$K"
grep -n "is false" "$K"
grep -n "Nothing here is a Strassen spectral point" "$K"
grep -n "is false. Nothing there is a Strassen spectral point." ATNP.lean

echo "== week 04 (bridge): key declarations in $M"
for d in "theorem minorDvd_natCast_iff" "theorem minorDvd_two_of_rows" "def frobTensor" \
  "theorem minorDvd_iflat₁_frobTensor" "def frobPair" "theorem det_frobPair_minor" \
  "theorem not_minorDvd_iflat₁_frobPair" "theorem frobPair_rows" \
  "theorem minorDvd_iflat₁_frobPair_iff" "theorem frobPair_precision_iff" \
  "theorem flatRank₁_castT_rat_frobPair" "theorem flatRank₁_castT_zmod_frobPair" \
  "theorem minorDvd_iflat₁_iTensorProd_frobPair" "theorem prod_pow_le_natAbs_of_minorDvd" \
  "theorem prod_le_natAbs_of_rank_drop"; do
  grep -nE "^$d( |$)" "$M"
done

echo "== LocalGlobalGain imports exactly DworkDivisibility and KroneckerRank (plan C8 whitelist)"
test "$(grep -cE "^(public )?import " "$M")" -eq 2
grep -nE "^public import ATNP\.NumberTheory\.DworkDivisibility$" "$M"
grep -nE "^public import ATNP\.Tensor\.KroneckerRank$" "$M"

echo "== no zeta / prime excess / Weil / external code / entropy / gain in $M (code after the docstring)"
if sed '1,/^namespace ATNP$/d' "$M" | grep -nE "riemannZeta|LSeries|[Zz]eta|PrimeExcess|Weil|weilGram|entropy|normalizedGain|ArithmeticGain|OAI|[Oo]pen[Aa][Ii]|openai"; then
  echo "FAIL: forbidden reference"; exit 1
fi

echo "== no axiom / sorry / native_decide / structure / class in $M"
if grep -nE "^axiom |\bsorry\b|native_decide|^(structure|class) " "$M"; then
  echo "FAIL: forbidden construct"; exit 1
fi

echo "== boundaries stated in the LocalGlobalGain docstring"
grep -n "iteration does not change any field rank" "$M"
grep -n "This uses only coprimality, no independence" "$M"
grep -n "No Strassen spectral point, no asymptotic statement, no entropy, no gain inequality" "$M"
grep -n "not a gain inequality and does not use" ATNP.lean

echo "== week 04 (main line B): key declarations in $N"
for d in "theorem coe_add_weil" "theorem coe_smul_weil" "theorem poleCorrection_add" \
  "theorem poleCorrection_smul" "theorem primePowerTerm_add" "theorem primePowerTerm_smul" \
  "theorem primePowerContribution_add" "theorem primePowerContribution_smul" \
  "theorem archimedeanIntegrand_add" "theorem archimedeanIntegrand_smul" \
  "theorem archimedeanContribution_add" "theorem archimedeanContribution_smul" \
  "theorem explicitFormulaRHS_add" "theorem explicitFormulaRHS_smul" \
  "theorem integrable_logConv_integrand" "theorem logConv_add_left" "theorem logConv_add_right" \
  "theorem logConv_smul_left" "theorem logConv_smul_right" "theorem mulConv_apply" \
  "theorem mulConv_add_left" "theorem mulConv_add_right" "theorem mulConv_smul_left" \
  "theorem mulConv_smul_right" "theorem invol_add" "theorem invol_smul" "theorem weilGram_add_left" \
  "theorem weilGram_smul_left" "theorem weilGram_add_right" "theorem weilGram_smul_right" \
  "noncomputable def weilGramₛₗ" "theorem weilGramₛₗ_apply" "theorem weilGram_sum_sum" \
  "noncomputable def weilGramMatrix" "theorem isHermitian_weilGramMatrix" \
  "theorem weilGramMatrix_quadForm" "theorem posSemidef_weilGramMatrix_iff"; do
  grep -nE "^$d( |$)" "$N"
done

echo "== GramExpansion imports exactly RestrictedGram and one Mathlib module"
test "$(grep -cE "^(public )?import " "$N")" -eq 2
grep -nE "^public import ATNP\.Weil\.RestrictedGram$" "$N"
grep -nE "^public import Mathlib\.LinearAlgebra\.Matrix\.PosDef$" "$N"

echo "== no zeta / tensor / external code, no explicit-formula hypothesis, no positive definiteness in $N"
if sed '1,/^namespace ATNP$/d' "$N" | grep -nE "riemannZeta|LSeries|[Zz]eta|PrimeExcess|Tensor|OAI|[Oo]pen[Aa][Ii]|openai|ExplicitFormulaStatement|RiemannHypothesis|weilQuadraticForm|ZeroContribution|\bPosDef\b"; then
  echo "FAIL: forbidden reference"; exit 1
fi

echo "== no axiom / sorry / native_decide / structure / class in $N"
if grep -nE "^axiom |\bsorry\b|native_decide|^(structure|class) " "$N"; then
  echo "FAIL: forbidden construct"; exit 1
fi

echo "== boundaries stated in the GramExpansion docstring"
grep -n "There is no positivity statement here" "$N"
grep -n "This is a reformulation, not a proof of either side" "$N"
grep -n "No explicit formula is used or assumed" "$N"
grep -n "on a span iff that matrix is positive semidefinite. It proves no positivity," ATNP.lean

echo "== month-09 freeze: 8 modules (scripts/Month09Final.sha256)"
test "$(wc -l < scripts/Month09Final.sha256)" -eq 8
sha256sum -c scripts/Month09Final.sha256

echo "== no sorry / axiom in ATNP sources"
if grep -rnE "\bsorry\b|^axiom " ATNP ATNP.lean; then
  echo "FAIL: sorry or axiom found"; exit 1
fi

echo "== build"
b="$(lake build 2>&1)"
echo "$b" | tail -1
for f in "$F" "$G" "$H" "$I" "$J" "$K" "$M" "$N"; do
  if grep -q "$f:" <<<"$b"; then
    grep -A2 "$f:" <<<"$b"; echo "FAIL: lake build reports warnings in $f"; exit 1
  fi
done
lake env lean ATNP.lean
echo "root module OK"
for f in "$F" "$G" "$H" "$I" "$J" "$K" "$M" "$N"; do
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
grep -q "module ATNP.Tensor.TensorMultiplicity: [1-9][0-9]* constants" <<<"$all" || { echo "FAIL: no constants scanned"; exit 1; }
grep -q "module ATNP.Weil.RestrictedGram: [1-9][0-9]* constants" <<<"$all" || { echo "FAIL: no constants scanned"; exit 1; }
grep -q "module ATNP.Tensor.KroneckerRank: [1-9][0-9]* constants" <<<"$all" || { echo "FAIL: no constants scanned"; exit 1; }
grep -q "module ATNP.Tensor.LocalGlobalGain: [1-9][0-9]* constants" <<<"$all" || { echo "FAIL: no constants scanned"; exit 1; }
grep -q "module ATNP.Weil.GramExpansion: [1-9][0-9]* constants" <<<"$all" || { echo "FAIL: no constants scanned"; exit 1; }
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
L="TensorMultiplicity layer"
grep -q "$L layer 1 (file imports): [0-9]* modules; other ATNP modules: 0; L-series/zeta modules: 0; whitelisted ATNP imports: \[ATNP.Tensor.ArithmeticTensorSpectrum\]" <<<"$depflat" || { echo "FAIL: $L layer 1"; exit 1; }
grep -q "$L layer 2 (declaration calls, proofs not followed): closure size [0-9]*; forbidden: 0" <<<"$depflat" || { echo "FAIL: $L layer 2"; exit 1; }
grep -q "$L layer 3 (proof dependencies): closure size [0-9]*; forbidden: 0" <<<"$depflat" || { echo "FAIL: $L layer 3"; exit 1; }
grep -q "$L ATNP modules in the layer-3 closure (2): \[ATNP.Tensor.ArithmeticTensorSpectrum, ATNP.Tensor.TensorMultiplicity\]" <<<"$depflat" || { echo "FAIL: $L layer-3 modules"; exit 1; }
grep -q "$L positive controls .* in the layer-3 closure: true" <<<"$depflat" || { echo "FAIL: $L positive controls"; exit 1; }
L="Weil Gram"
grep -q "$L layer 1 (file imports): [0-9]* modules; other ATNP modules: 0; L-series/zeta modules: [0-9]* (allowed); whitelisted ATNP imports: " <<<"$depflat" || { echo "FAIL: $L layer 1"; exit 1; }
grep -q "$L layer 2 (declaration calls, proofs not followed): closure size [0-9]*; forbidden: 0" <<<"$depflat" || { echo "FAIL: $L layer 2"; exit 1; }
grep -q "$L layer 3 (proof dependencies): closure size [0-9]*; forbidden: 0" <<<"$depflat" || { echo "FAIL: $L layer 3"; exit 1; }
grep -q "$L ATNP modules outside the whitelist: 0" <<<"$depflat" || { echo "FAIL: $L layer-3 modules"; exit 1; }
grep -q "$L positive controls .* in the layer-3 closure: true" <<<"$depflat" || { echo "FAIL: $L positive controls"; exit 1; }
L="KroneckerRank layer"
grep -q "$L layer 1 (file imports): [0-9]* modules; other ATNP modules: 0; L-series/zeta modules: 0; whitelisted ATNP imports: " <<<"$depflat" || { echo "FAIL: $L layer 1"; exit 1; }
grep -q "$L layer 2 (declaration calls, proofs not followed): closure size [0-9]*; forbidden: 0" <<<"$depflat" || { echo "FAIL: $L layer 2"; exit 1; }
grep -q "$L layer 3 (proof dependencies): closure size [0-9]*; forbidden: 0" <<<"$depflat" || { echo "FAIL: $L layer 3"; exit 1; }
grep -q "$L ATNP modules in the layer-3 closure (3): \[ATNP.Tensor.ArithmeticTensorSpectrum, ATNP.Tensor.KroneckerRank, ATNP.Tensor.TensorMultiplicity\]" <<<"$depflat" || { echo "FAIL: $L layer-3 modules"; exit 1; }
grep -q "$L positive controls .* in the layer-3 closure: true" <<<"$depflat" || { echo "FAIL: $L positive controls"; exit 1; }
L="LocalGlobalGain bridge"
grep -q "$L layer 1 (file imports): [0-9]* modules; other ATNP modules: 0; L-series/zeta modules: 0; whitelisted ATNP imports: " <<<"$depflat" || { echo "FAIL: $L layer 1"; exit 1; }
grep -q "$L layer 2 (declaration calls, proofs not followed): closure size [0-9]*; forbidden: 0" <<<"$depflat" || { echo "FAIL: $L layer 2"; exit 1; }
grep -q "$L layer 3 (proof dependencies): closure size [0-9]*; forbidden: 0" <<<"$depflat" || { echo "FAIL: $L layer 3"; exit 1; }
grep -q "$L ATNP modules in the layer-3 closure (5): \[ATNP.NumberTheory.DworkDivisibility, ATNP.Tensor.ArithmeticTensorSpectrum, ATNP.Tensor.KroneckerRank, ATNP.Tensor.LocalGlobalGain, ATNP.Tensor.TensorMultiplicity\]" <<<"$depflat" || { echo "FAIL: $L layer-3 modules"; exit 1; }
grep -q "$L positive controls .* in the layer-3 closure: true" <<<"$depflat" || { echo "FAIL: $L positive controls"; exit 1; }
grep -q "$L Artin–Hasse / p-integrality constants in the layer-3 closure: 0" <<<"$depflat" || { echo "FAIL: $L negative control"; exit 1; }
L="Weil Gram expansion"
grep -q "$L layer 1 (file imports): [0-9]* modules; other ATNP modules: 0; L-series/zeta modules: [0-9]* (allowed); whitelisted ATNP imports: " <<<"$depflat" || { echo "FAIL: $L layer 1"; exit 1; }
grep -q "$L layer 2 (declaration calls, proofs not followed): closure size [0-9]*; forbidden: 0" <<<"$depflat" || { echo "FAIL: $L layer 2"; exit 1; }
grep -q "$L layer 3 (proof dependencies): closure size [0-9]*; forbidden: 0" <<<"$depflat" || { echo "FAIL: $L layer 3"; exit 1; }
grep -q "$L ATNP modules outside the whitelist: 0" <<<"$depflat" || { echo "FAIL: $L layer-3 modules"; exit 1; }
grep -q "$L positive controls .* in the layer-3 closure: true" <<<"$depflat" || { echo "FAIL: $L positive controls"; exit 1; }
echo "dependency audit OK"
