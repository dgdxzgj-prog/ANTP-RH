import ATNP

/-! Axiom audit for Month 04 declarations. Run: `lake env lean scripts/Month04Axioms.lean`. -/

-- Week 01 (Padic)
#print axioms ATNP.padicNorm_eq_one_of_not_dvd
#print axioms ATNP.finite_setOf_padicNorm_ne_one
#print axioms ATNP.eventually_padicNorm_eq_one
#print axioms ATNP.eventually_padicNorm_le_one
#print axioms ATNP.padicNorm_natCast_eq_inv_pow
#print axioms ATNP.finprod_padicNorm_natCast
#print axioms ATNP.padicNorm_abs
#print axioms ATNP.rat_product_formula
#print axioms ATNP.setOf_padicNorm_zero_ne_one_infinite

-- Week 01 (Adeles)
#print axioms ATNP.ratAdele_algebraMap_injective
#print axioms ATNP.finiteAdeleComponent_algebraMap
#print axioms ATNP.norm_finiteAdeleComponent_algebraMap
#print axioms ATNP.eventually_norm_finiteAdeleComponent_le_one
#print axioms ATNP.primeIdeal_asIdeal
#print axioms ATNP.absNorm_primeIdeal
#print axioms ATNP.adicAbv_primeIdeal_natCast_prime
#print axioms ATNP.adicAbv_primeIdeal_eq_padic
#print axioms ATNP.norm_embedding_primeIdeal
#print axioms ATNP.norm_ratFiniteAdele_algebraMap_apply
#print axioms ATNP.ratFiniteAdele_norm_algebraMap
#print axioms ATNP.ratAdele_norm_algebraMap_eq_one
#print axioms ATNP.ratInfiniteAdeleEquivReal
#print axioms ATNP.ratInfiniteAdeleEquivReal_algebraMap

-- Week 02 (AdelicMeasure)
#print axioms ATNP.multHaar
#print axioms ATNP.measurePreserving_exp_multHaar
#print axioms ATNP.measurePreserving_log_multHaar
#print axioms ATNP.multHaar_Iic_zero
#print axioms ATNP.ae_multHaar_pos
#print axioms ATNP.multHaar_eq_withDensity
#print axioms ATNP.measurePreserving_mul_left_multHaar
#print axioms ATNP.padicUnitBall_eq
#print axioms ATNP.exists_padic_addHaar

-- Week 02 (UnitaryDilation)
#print axioms ATNP.dilation
#print axioms ATNP.coeFn_dilation
#print axioms ATNP.dilation_zero
#print axioms ATNP.dilation_add
#print axioms ATNP.norm_dilation
#print axioms ATNP.inner_dilation
#print axioms ATNP.dilation_neg_dilation
#print axioms ATNP.dilationEquiv
#print axioms ATNP.dilationUnitary
#print axioms ATNP.dilationUnitary_zero
#print axioms ATNP.dilationUnitary_add
#print axioms ATNP.dilationUnitary_neg
#print axioms ATNP.dilationHom
#print axioms ATNP.translation_zero
#print axioms ATNP.translation_add
#print axioms ATNP.logCoord_expCoord
#print axioms ATNP.expCoord_logCoord
#print axioms ATNP.logCoordEquiv
#print axioms ATNP.logCoord_dilation
#print axioms ATNP.dilation_eq_conj
