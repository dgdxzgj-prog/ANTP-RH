import Mathlib
import ATNP

/-!
# Month 06 Mathlib survey (`#check` / `#synth` only, no new mathematics)

Names used by the Month 06 plan (`第六个月开发计划.md` §2), checked on Lean `v4.37.0` /
Mathlib `v4.37.0`.
-/

open scoped ComplexConjugate

/- Star structure on the group algebra `ℂ[ℚ/ℤ]`: Mathlib `v4.37.0` has **no** `Star` / `StarRing`
instance on `AddMonoidAlgebra` (`#synth StarRing (AddMonoidAlgebra ℂ (AddCircle (1 : ℚ)))` fails).
TauCeti has one for multiplicative `MonoidAlgebra` only
(`TauCeti/Algebra/MonoidAlgebra/Star.lean :: instStarRing`). -/
#check @AddMonoidAlgebra.single_mul_single
#check @AddMonoidAlgebra.lift

/- Generators and relations -/
#check @RingQuot
#check @FreeAlgebra
#check @StarSubalgebra
#check @StarAlgHom
#check @StarAlgEquiv
#check @StarAlgebra.adjoin
#check @StarSubalgebra.topologicalClosure

/- Bounded operators on `ℓ²(ℕ+)` as a C*-algebra -/
#synth InnerProductSpace ℂ (lp (fun _ : ℕ+ => ℂ) 2)
#synth CompleteSpace (lp (fun _ : ℕ+ => ℂ) 2)
#synth CStarRing (lp (fun _ : ℕ+ => ℂ) 2 →L[ℂ] lp (fun _ : ℕ+ => ℂ) 2)
#synth StarRing (lp (fun _ : ℕ+ => ℂ) 2 →L[ℂ] lp (fun _ : ℕ+ => ℂ) 2)
#check @ContinuousLinearMap.adjoint_inner_left
#check @lp.single
#check @lp.hasSum_single
#check @lp.inner_eq_tsum
#check @memℓp_gen_iff
#check @AddCircle.toCircle
#check @IsPrimitiveRoot.geom_sum_eq_zero
#check @tsum_comp_le_tsum_of_injective
#check @ContinuousLinearMap.ext_on
#check @Isometry

/- Unbounded operators -/
#check @LinearPMap.adjoint
#check @LinearPMap.mem_adjoint_domain_iff
#check @LinearPMap.mem_adjoint_domain_of_exists
#check @LinearPMap.adjoint_isFormalAdjoint
#check @LinearPMap.IsFormalAdjoint.le_adjoint
#check @LinearPMap.isSelfAdjoint_def
#check @LinearPMap.adjoint_isClosed
#check @LinearPMap.eq_of_le_of_domain_eq

/- Finite-dimensional states and entropy (Mathlib parts only) -/
#check @Matrix.PosSemidef
#check @Matrix.IsHermitian.eigenvalues
#check @Matrix.IsHermitian.spectral_theorem
#check @Matrix.trace_kronecker
#check @Matrix.PosSemidef.kronecker
#check @Real.negMulLog
#check @Real.negMulLog_nonneg
#check @TensorProduct
#check @PiTensorProduct

/- Project objects reused in Month 06 -/
#check @ATNP.ratCircleAction
#check @ATNP.heckeProj_mul
#check @ATNP.bcEvolution
#check @ATNP.L2PNat
#check @ATNP.diagUnitaryLinear
#check @ATNP.continuous_diagUnitary_apply
#check @ATNP.StronglyContinuousUnitaryGroup
#check @ATNP.StronglyContinuousUnitaryGroup.generator
#check @ATNP.StronglyContinuousUnitaryGroup.StoneGeneratorStatement
#check @ATNP.eq_gibbsState_of_kms
#check @ATNP.piTensor_mem_unitary
#check @ATNP.det_localS
#check @ATNP.tendsto_localS_criticalLine

/- Week 01 additions (names actually used in `ATNP/Physics/BostConnesAlgebra.lean`).
`tsum_comp_le_tsum_of_injective` above is for complete lattices (e.g. `ℝ≥0∞`); on `ℝ` the
comparison used is `Summable.tsum_le_tsum_of_inj`. The character of `ℚ/ℤ` is not
`AddCircle.toCircle` (that is for `AddCircle (T : ℝ)`); it is built by `Function.Periodic.lift`. -/
#check @AddMonoidAlgebra.induction_linear
#check @AddMonoidAlgebra.lift_single
#check @Finsupp.equivMapDomain
#check @Function.Periodic.lift
#check @Circle.exp_eq_one
#check @Circle.coe_inv_eq_conj
#check @Circle.coe_eq_one
#check @Function.Injective.extend_apply
#check @Function.extend_apply'
#check @summable_extend_zero
#check @tsum_extend_zero
#check @Summable.tsum_le_tsum_of_inj
#check @Summable.comp_injective
#check @lp.norm_eq_tsum_rpow
#check @RCLike.inner_apply'
#check @ContinuousLinearMap.eq_adjoint_iff
#check @ContinuousLinearMap.star_eq_adjoint
#check @mul_apply_eq_comp
#check @addOrderOf_dvd_of_nsmul_eq_zero
