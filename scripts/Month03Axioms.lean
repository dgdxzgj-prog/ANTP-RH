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
