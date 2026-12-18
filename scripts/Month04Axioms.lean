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
