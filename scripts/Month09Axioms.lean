import ATNP

/-! Axiom audit for Month 09 declarations. Run: `lake env lean scripts/Month09Axioms.lean`. -/

-- Week 01 (FrobeniusStructure)
#print axioms ATNP.isPeriodicPt_pow_iff
#print axioms ATNP.card_fixed_pow_le
#print axioms ATNP.pow_card_eq_self_of_card
#print axioms ATNP.pow_pow_eq_self_iff_gcd
#print axioms ATNP.minimalPeriod_pow_dvd
#print axioms ATNP.card_fixed_pow_pow_le
#print axioms ATNP.exists_pow_ne_self
#print axioms ATNP.galoisField_two_two_exists_pow_ne_self
#print axioms ATNP.galoisField_two_two_minimalPeriod
#print axioms ATNP.zmod_natCast_pow_pred_ne_zero
#print axioms ATNP.zmod_pow_eq_zero_of_dvd
#print axioms ATNP.zmod_dvd_of_not_isUnit
#print axioms ATNP.le_prime_pow_pred
#print axioms ATNP.zmod_pow_not_injective
#print axioms ATNP.zmod_not_ringHom_pow
#print axioms ATNP.zmod_pow_pow_eq
#print axioms ATNP.zmod_pow_iterate_succ
#print axioms ATNP.zmod_teichmuller_fixed
#print axioms ATNP.zmod_teichmuller_of_fixed
#print axioms ATNP.zmod_eq_zero_of_pow_eq_self
#print axioms ATNP.zmod_pow_pred_eq_one
#print axioms ATNP.zmod9_fixed_pow_three
#print axioms ATNP.zmod9_image_pow_three
#print axioms ATNP.zmod27_card_image_pow_three
#print axioms ATNP.zmod27_image_pow_nine
#print axioms ATNP.zmod27_fixed_pow_three
#print axioms ATNP.isArithFrobAt_id_iff
#print axioms ATNP.frobClass
#print axioms ATNP.frobClass_eq
#print axioms ATNP.AuxPrimeCond
#print axioms ATNP.AuxPrimeCond.coprime
#print axioms ATNP.AuxPrimeCond.not_dvd
#print axioms ATNP.exists_auxPrimes
