import Mathlib

/-! Month 05 Mathlib survey: every name cited in `Research/BostConnes/Month05_Startup.md` §3.
Run: `lake env lean scripts/Month05MathlibSurvey.lean`. -/

-- ℚ/ℤ, ℕ^×, group algebra
#check @AddCircle
#check @AddCircle.finite_torsion
#check @AddCircle.card_torsion_le_of_isSMulRegular
#check @AddCircle.addOrderOf_div_of_gcd_eq_one
#check @IsDivisibleBy
#check @PNat
#check @AddMonoidAlgebra
example : {u : AddCircle (1 : ℚ) | (3 : ℕ) • u = 0}.Finite := AddCircle.finite_torsion (1 : ℚ) (by norm_num)

-- C*-algebras and matrices
#check @CStarAlgebra
#check @CStarRing
#check @CStarRing.norm_of_mem_unitary
section
open scoped Matrix.Norms.L2Operator
example : CStarRing (Matrix (Fin 2) (Fin 2) ℂ) := inferInstance
end

-- ζ, Euler products, smooth numbers
#check @zeta_eq_tsum_one_div_nat_cpow
#check @zeta_nat_eq_tsum_of_gt_one
#check @LSeries_one_eq_riemannZeta
#check @Real.summable_nat_rpow_inv
#check @riemannZeta_eulerProduct_tprod
#check @riemannZeta_eulerProduct_hasProd
#check @riemannZeta_eulerProduct
#check @EulerProduct.summable_and_hasSum_smoothNumbers_prod_primesBelow_tsum
#check @Nat.smoothNumbers
#check @Nat.smoothNumbersUpTo
#check @Nat.primesBelow

-- finite-dimensional unitaries and determinants
#check @Matrix.unitaryGroup
#check @Matrix.mem_unitaryGroup_iff
#check @Matrix.det_of_mem_unitary
#check @Matrix.det_mul
#check @Matrix.det_diagonal
#check @Matrix.det_kronecker

-- infinite products
#check @HasProd
#check @Multipliable
#check @multipliable_one_add_of_summable

-- Gamma, ℓ²
#check @Complex.Gamma
#check @Complex.Gammaℝ
#check @Complex.Gamma_eq_integral
#check @Complex.GammaIntegral
#check @lp
#check @lp.instInnerProductSpace

-- Week 01 (W1-T0): names used in `ATNP/Physics/BostConnes.lean`
#check @DistribMulAction.toAddMonoidEnd
#check @PNat.coeMonoidHom
#check @AddCircle.nsmul_eq_zero_iff
#check @AddCircle.addOrderOf_period_div
#check @AddCircle.coe_eq_zero_iff
#check @Nat.card_zmultiples
#check @addOrderOf_dvd_iff_nsmul_eq_zero
#check @Set.ncard_image_of_injective
#check @Set.ncard_eq_toFinset_card
#check @AddMonoidAlgebra.single_mul_single
#check @Finset.sum_fiberwise_of_maps_to
#check @Finset.card_nbij'
#check @Finset.sum_equiv
#check @PNat.gcd_coe
#check @PNat.lcm_coe
#check @Nat.gcd_mul_lcm
#check @Nat.coprime_div_gcd_div_gcd
#check @Nat.gcd_eq_gcd_ab
#check @Complex.cpow_def_of_ne_zero
#check @Complex.norm_exp_ofReal_mul_I
#check @Finsupp.ofSupportFinite

-- Week 02: names used in `ATNP/Physics/ArithmeticHamiltonian.lean`
#check @zeta_eq_tsum_one_div_nat_add_one_cpow
#check @Complex.summable_one_div_nat_cpow
#check @EulerProduct.summable_and_hasSum_factoredNumbers_prod_filter_prime_geometric
#check @EulerProduct.summable_and_hasSum_smoothNumbers_prod_primesBelow_geometric
#check @Nat.mem_smoothNumbers_of_lt
#check @hasSum_subtype_iff_indicator
#check @sum_le_hasSum
#check @hasSum_le
#check @Matrix.exp_diagonal
#check @Pi.coe_exp
#check @Real.exp_eq_exp_ℝ
#check @memℓp_gen_iff
#check @lp.norm_eq_tsum_rpow
#check @tendsto_tsum_of_dominated_convergence
#check @Real.continuous_rpow_const
#check @Complex.zero_le_real

-- Week 03: names used in the review additions, `LocalScattering.lean`, `PrimeScattering.lean`
#check @Matrix.single_mul_single_same
#check @Matrix.single_mul_single_of_ne
#check @Matrix.sum_single_one
#check @Matrix.matrix_eq_sum_single
#check @Matrix.smul_single
#check @Complex.exp_conj
#check @Complex.cpow_conj
#check @Complex.natCast_arg
#check @Complex.norm_natCast_cpow_of_pos
#check @Real.rpow_lt_one_of_one_lt_of_neg
#check @Real.log_injOn_pos
#check @Matrix.mem_unitaryGroup_iff
#check @Matrix.mem_unitaryGroup_iff'
#check @Matrix.det_fin_two_of
#check @Matrix.coe_detMonoidHom
#check @List.Perm.prod_eq'
#check @List.pairwise_lt_range
#check @List.norm_prod
#check @Finset.prod_univ_sum
#check @Matrix.det_kronecker

-- Week 04: names used in `GlobalScattering.lean`, `ArchimedeanChannel.lean`
#check @cauchySeq_of_dist_le_of_summable
#check @cauchySeq_tendsto_of_complete
#check @CStarRing.norm_of_mem_unitary
#check @CStarRing.norm_one
#check @isClosed_unitary
#check @Matrix.norm_apply_le_l2_opNorm
#check @Nat.nth_strictMono
#check @Nat.infinite_setOfPred_prime
#check @Nat.prime_nth_prime
#check @not_summable_one_div_on_primes
#check @Real.log_le_rpow_div
#check @Real.tendsto_log_atTop
#check @mellin_comp_rpow
#check @mellin_comp_mul_left
#check @Complex.GammaIntegral_eq_mellin
#check @Complex.Gamma_eq_integral
#check @Complex.Gammaℝ
#check @Complex.Gammaℝ_ne_zero_of_re_pos
#check @integral_conj
