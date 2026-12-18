import ATNP

/-! Axiom audit for Month 03 declarations. Run: `lake env lean scripts/Month03Axioms.lean`. -/

-- Week 01
#print axioms ATNP.one_le_zeroMultiplicity_of_nontrivialZero
#print axioms ATNP.nontrivialZerosImBounded_finite
#print axioms ATNP.infinite_trivialZeros_in_height_zero_slice
#print axioms ATNP.zeroCountingFunctionUnweighted_le_zeroCountingFunction
#print axioms ATNP.ZeroSumFinite.absConv_unweighted
#print axioms ATNP.ZeroSumWeightedAbsConv.of_finite
#print axioms ATNP.ZeroSumFinite.absConv_weighted
#print axioms ATNP.ZeroSumFinite.sum_eq_tsum
#print axioms ATNP.MultiplicityZeroSum.summable
#print axioms ATNP.ZeroSumFinite.toMultiplicityZeroSum_sum
#print axioms ATNP.zeroSumFinite_nontrivialImBounded_sum_of_nonpos
#print axioms ATNP.ZeroSumFinite.sum_empty

-- Week 02
#print axioms ATNP.weightedSummable_of_countingBound_of_decay
#print axioms ATNP.ZeroSumWeightedAbsConv.of_countingBound_of_decay
#print axioms ATNP.WeightedCountingBound.of_finite
#print axioms ATNP.rapidDecayOn_zeroPairTerm_testMellin
#print axioms ATNP.nontrivialZeroSum_weightedAbsConv_of_countingBound

-- Week 03 (ZeroSymmetry)
#print axioms ATNP.analyticOrderAt_riemannZeta_conj
#print axioms ATNP.zeroMultiplicity_conj
#print axioms ATNP.nontrivialZero_conj_iff
#print axioms ATNP.nontrivialZero_one_sub_conj
#print axioms ATNP.nontrivialZerosAbsImBounded_finite
#print axioms ATNP.zeroCountingFunction_mono
#print axioms ATNP.positiveZeroCountingBound_of_nontrivial
#print axioms ATNP.nontrivialZeroCountingBound_of_positive
#print axioms ATNP.positiveZeroCountingBound_of_riemannVonMangoldt
#print axioms ATNP.nontrivialZeroCountingBound_of_riemannVonMangoldt
#print axioms ATNP.nontrivialZeroSum_weightedAbsConv_of_riemannVonMangoldt

-- Week 03 (ExplicitFormula)
#print axioms ATNP.primePowerTerm_mellinDual
#print axioms ATNP.summable_primePowerTerm
#print axioms ATNP.primePowerContribution_eq_truncation
#print axioms ATNP.tendsto_primePowerTruncation
#print axioms ATNP.archimedeanIntegrand_mellinDual
#print axioms ATNP.tendsto_archimedeanTruncation
#print axioms ATNP.rapidDecayOn_testMellin
#print axioms ATNP.zeroContributionAbsConv_of_countingBound
#print axioms ATNP.tendsto_zeroContributionTruncation
#print axioms ATNP.explicitFormulaStatement_iff_of_countingBound
#print axioms ATNP.zeroContributionAbsConv_of_riemannVonMangoldt

-- Week 04 (ExplicitFormula P0/P1)
#print axioms ATNP.mellin_mellinDual
#print axioms ATNP.mellin_mellinDual_testFunction
#print axioms ATNP.poleCorrection_mellinDual
#print axioms ATNP.archimedeanIntegrable
#print axioms ATNP.tendsto_archimedeanTruncation_unconditional

-- Week 04 (WeilQuadraticForm)
#print axioms ATNP.zeroPairTerm_conj_eq
#print axioms ATNP.zeroPairTerm_smul
#print axioms ATNP.weilPairingSumTruncated_smul
#print axioms ATNP.weilQuadraticFormTruncated_smul
#print axioms ATNP.weilPairingSumTruncated_conj_eq_self
#print axioms ATNP.weilPairingSumTruncated_im_eq_zero
#print axioms ATNP.weilQuadraticFormTruncated_nonneg_of_RH
#print axioms ATNP.weilPairingSum_smul
#print axioms ATNP.weilQuadraticForm_smul
#print axioms ATNP.tendsto_weilPairingSumTruncated
#print axioms ATNP.tendsto_weilQuadraticFormTruncated
#print axioms ATNP.tendsto_weilQuadraticFormTruncated_of_riemannVonMangoldt
#print axioms ATNP.weilQuadraticForm_isPositive_of_hilbertRep
