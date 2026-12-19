# 第六个月证明依赖

## 第 1 周：`ATNP/Physics/BostConnesAlgebra.lean`

导入第五月 `ArithmeticHamiltonian`（取 `L2PNat`、`two_toReal_pos`）及其所导入的 `BostConnes`（取 `heckeProj`、`torsionGen`、`ncard_fiber`）。不导入 \(\zeta\)、Gibbs 态或 `diagUnitary` 的任何结论。

```
群代数层
  MonoidAlgebra.instStarRing（TauCeti，路线参考） ⇢ bcInstStar ─► coeff_star ─► star_single
  induction_linear + single_mul_single ─► bcInstStarRing ─► star_single_mul_self
  Finset.sum_equiv (Equiv.neg) + mem_torsion ─► star_heckeSum ─► star_heckeProj

特征
  Circle.periodic_exp ─► periodic_ratExp ─► ratChar ─► ratChar_add ─► ratChar_neg
  Circle.exp_eq_one + AddCircle.coe_eq_zero_iff ─► ratChar_eq_one_iff
  Circle.coe_inv_eq_conj ─► conj_bcChar

算子
  memℓp_gen_iff + lp.norm_eq_tsum_rpow ─► unitMul ─► bcPhase
  Function.Injective.extend_apply / extend_apply' ─► norm_rpow_extend
     ├─ summable_extend_zero, tsum_extend_zero ─► memℓp_extend ─► pushL2（等距）─► bcIso
     └─ Summable.comp_injective, Summable.tsum_le_tsum_of_inj ─► memℓp_comp ─► pullL2 ─► bcIsoAdj
  lp.inner_eq_tsum + tsum_extend_zero ─► inner_pushL2 ─► adjoint_pushL2 ─► adjoint_bcIso
     (ContinuousLinearMap.eq_adjoint_iff)

关系
  pullL2_comp_pushL2 ─► bcIsoAdj_mul_bcIso ─► adjoint_bcIso_mul_bcIso
  pnat_dvd_cases + bcIso_apply_mul / bcIso_apply_of_not_dvd ─► bcIso_mul, bcIso_one,
     bcIso_two_mul_adjoint_ne_one, bcIso_mul_adjoint_comm (Nat.Coprime.dvd_of_dvd_mul_left)
  bcChar_add ─► bcPhase_add;  conj_bcChar + RCLike.inner_apply' ─► adjoint_bcPhase
  bcChar_nsmul ─► bcIsoAdj_mul_bcPhase_mul_bcIso ─► adjoint_bcIso_mul_bcPhase_mul_bcIso

关键关系
  ncard_fiber（第五月）─► finite_fiber ─► fiberFinset ─► card_fiberFinset
  addOrderOf_torsionGen（第五月）+ ratChar_eq_one_iff ─► bcChar_torsionGen_ne_one
  Finset.sum_equiv (Equiv.addRight (torsionGen n)) ─► sum_fiberFinset_bcChar_of_not_dvd
  上两者 + bcChar_nsmul ─► bcIso_mul_bcPhase_mul_adjoint ─► bcIso_mul_adjoint (fiberFinset_zero)

星同态
  AddMonoidAlgebra.lift + bcPhaseHom ─► bcRegularAlg ─► bcRegularAlg_star (adjoint_bcPhase)
     ─► bcRegular ─► bcRegular_star
  bcIso_mul_adjoint + heckeProj（第五月）─► bcIso_mul_adjoint_eq_heckeProj

接口
  以上关系 ─► BCRep.regular
```

外部参考（只读，非依赖）：星结构路线同 TauCeti `TauCeti/Algebra/MonoidAlgebra/Star.lean :: MonoidAlgebra.instStarRing`；星同态的逐项验证思路同该文件的 `MonoidAlgebra.starLift`（未调用）。

无条件定理；没有未证 `Prop` 作为前提。`BCRep` 是结构定义，没有定理以它为假设。

## 第 2 周：`ATNP/Physics/BostConnesDynamics.lean`

导入第 1 周 `BostConnesAlgebra`（及其导入的第五月 `ArithmeticHamiltonian`：取 `diagUnitary`、`phase`、`phase_add`、`phase_zero`、`continuous_phase`、`arithEnergy_mul`）与 Mathlib `Mathlib.Algebra.Star.UnitaryStarAlgAut`。不导入 \(\zeta\)、`partitionFn`、`gibbsState` 的任何结论（依赖闭包审计确认）。

```
接口（R2）
  μ_mul 1 1 + adjoint_μ_mul_μ ─► BCRep.μ_one
  adjoint_e + e_add + e_zero ─► BCRep.e_mem_unitary
  adjoint_μ_mul_μ ─► BCRep.μ_mul_adjoint_idem;  BCRep.star_μ_mul_adjoint

时间演化
  diagUnitary（第五月）─► bcU ─► bcU_add (phase_add), bcU_zero, star_bcU_apply
  Unitary.conjStarAlgAut ─► bcEvol ─► bcEvol_zero, bcEvol_add, norm_bcEvol (CStarRing)
  arithEnergy_mul（第五月）─► phase_arithEnergy_mul
  bcPhase_apply ─► bcEvol_bcPhase
  bcIso_apply_mul / bcIso_apply_of_not_dvd + phase_arithEnergy_mul ─► bcEvol_bcIso
     ─► bcEvol_bcIsoAdj (map_star, conj_phase), bcEvol_bcIso_one

抽象 twist（计分项）
  phase_arithEnergy_mul, star_phase_mul_phase, phase_mul_star_phase, BCRep.smul_mul_mul_smul
     + BCRep 字段 ─► BCRep.twist ─► twist_zero_μ (phase_zero), twist_twist_μ (phase_add)
  BCRep.regular + bcEvol_bcIso ─► regular_twist_μ

子代数与闭包
  StarAlgHom.map_adjoin + adjoin_le + bcEvol_bcPhase / bcEvol_bcIso ─► bcEvol_mem_bcAlg
  norm_bcEvol ─► isometry_bcEvol ─► bcEvol_mem_bcAlg_closure (map_mem_closure)
  continuous_phase（第五月）─► continuous_bcEvol_bcIso;  continuous_bcEvol_bcPhase
  isometry_bcEvol + continuous_of_uniform_approx_of_continuous ─► isClosed_bcContSub
  上两者 + topologicalClosure_minimal ─► continuous_bcEvol_of_mem_closure

KMS 态
  summable_pnat_iff_summable_nat + Real.summable_nat_rpow ─► summable_rpow_neg ─► bcPartition_pos
     ─► tsum_bcWeight;  Real.mul_rpow ─► bcWeight_mul
  norm_diag_le ─► summable_kms ─► kmsState (mkContinuous, 界 1) ─► kmsState_one
  diag_eq_inner + adjoint_inner_right ─► kmsState_star_mul_self_nonneg
  star_bcU_basis + phase_mul_phase_neg ─► kmsState_bcEvol
  bcPhase_basis ─► kms_bcPhase
  bcIso_basis + bcWeight_mul + tsum_extend_zero ─► kms_bcIso
  bcIsoAdj_basis_mul + bcIsoAdj_basis_of_not_dvd + tsum_extend_zero ─► kms_bcIsoAdj
  kms_bcIso + kms_bcPhase + kms_bcIsoAdj ─► kms_monomial
  kms_bcIso + adjoint_bcIso_mul_bcIso + kmsState_one ─► kmsState_bcIso_mul_adjoint
```

**对 `bcIso_mul_bcPhase_mul_adjoint` 的依赖（审核 R7）**：`scripts/Month06DependencyAudit.lean` 对第六月全部 250 个常量按传递闭包检查，依赖它的只有 `BCRep.regular`（第 1 周，作为字段 `μ_mul_e_mul_adjoint`）与 `regular_twist_μ`（经 `BCRep.regular`）。`BCRep.twist` 只用抽象字段 `ρ.μ_mul_e_mul_adjoint`，不用正则表示中的这一定理；\(\sigma_t\)、闭包、连续性、KMS 的定理都不依赖它。

无条件定理；`kmsState` 及 KMS 定理只以 `1 < β` 为前提，没有未证 `Prop` 作为前提。


## 第 3 周

```
自伴（ArithmeticSelfAdjoint）
  lp.hasSum_single + single_mem_multDomain ─► dense_multDomain
  lp.inner_eq_tsum ─► multOp_isFormalAdjoint ─► IsFormalAdjoint.le_adjoint（需稠密）
  adjoint_isFormalAdjoint + bcBasis_mem_multDomain + multOp_basis + lp.inner_single_right
     ─► D((multOp w)†) ⊆ multDomain w ─► multOp_adjoint (eq_of_le_of_domain_eq) ─► isSelfAdjoint_multOp
  isSelfAdjoint_multOp ─► isSelfAdjoint_bcHam

生成元
  diagUnitary（第五月）+ inner_diagUnitary + continuous_diagUnitary_apply ─► bcUnitaryGroup
  hasDerivAt_phase ─► tendsto_slope_phase;  Real.norm_exp_I_mul_ofReal_sub_one_le ─► norm_slope_phase_sub_le
  上两者 + lp.norm_eq_tsum_rpow + tendsto_tsum_of_dominated_convergence + tendsto_lp_zero
     ─► tendsto_diffQuot_bcUnitaryGroup
  lp.norm_apply_le_norm（坐标连续）+ tendsto_nhds_unique ─► mem_multDomain_of_tendsto
  上两者 + generator 定义（第四月）─► generator_bcUnitaryGroup (= -bcHam)
  generator_bcUnitaryGroup + multOp_neg + isSelfAdjoint_bcHam + dense_multDomain
     ─► stoneGeneratorStatement_bcUnitaryGroup
  bcHam_basis + lp.single 坐标 ─► hasEigenvalue_bcHam_iff;  Real.rpow_def_of_pos ─► bcWeight_eq_exp

R9（BostConnesKMS）
  BCRep 结构 cases ─► BCRep.ext;  twist_zero_μ / twist_twist_μ（第 2 周）─► BCRep.twist_zero / twist_add

单项式与张成
  bcIso_apply_mul / bcIso_apply_of_not_dvd + bcChar_nsmul（逐点）─► bcPhase_mul_bcIso
  bcPhase_mul_bcIso + adjoint_bcPhase + adjoint_mul' ─► adjoint_bcIso_mul_bcPhase
  bcIso_mul + adjoint_bcIso_mul_bcIso + bcIso_mul_adjoint_comm（第 1 周，互素）─► adjoint_bcIso_mul_bcIso_gcd
  上三者 + bcPhase_add ─► bcMono_mul_of_coprime ─► bcMono_mul (Nat.exists_coprime, lift 到 ℕ+)
  adjoint_bcPhase + adjoint_mul' ─► adjoint_bcMono
  bcMono_mul + adjoint_bcMono + Submodule.span_induction ─► mul_mem_span_bcMonoSet, star_mem_span_bcMonoSet
     ─► bcMonoAlg;  bcPhase_eq_bcMono, bcIso_eq_bcMono + adjoin_le ─► bcAlg_eq_bcMonoAlg ─► mem_bcAlg_iff

解析延拓与 KMS
  bcEvol_bcIso, bcEvol_bcPhase, bcEvol_bcIsoAdj（第 2 周）─► bcEvol_bcMono
  monoCoef_ofReal + differentiable_monoCoef ─► isEntireExt_bcMono
  Differentiable.analyticAt + AnalyticOnNhd.eq_of_frequently_eq + tendsto_ofReal_nhdsNE ─► IsEntireExt.unique
  isEntireExt_bcMono + kms_monomial（第 2 周）+ monoCoef_mul_I + span_induction ─► exists_entireExt_kms
     ─► exists_entireExt, kms_entireExt, entireExt_mem_bcAlg

C*-动力系统
  StarSubalgebra.isClosed_topologicalClosure ─► isClosed_bcCStarAlg
  bcEvol_mem_bcAlg_closure + StarAlgHom.codRestrict ─► bcEvolA ─► bcEvolA_zero/_add, norm_bcEvolA
  continuous_bcEvol_of_mem_closure（第 2 周）─► continuous_bcEvolA
  kmsState + subtypeL ─► kmsStateA ─► kmsStateA_one/_star_mul_self_nonneg/_bcEvolA
  bcEvol_mem_bcAlg + exists_entireExt + entireExt_mem_bcAlg + kms_entireExt ─► bcKMSCondition_kmsStateA
     ─► isBCKMSState_kmsStateA

ζ 桥接（BostConnesZeta，唯一导入 riemannZeta 的第六月模块）
  bcPartition（第 2 周，级数定义）+ zeta_eq_tsum_one_div_nat_add_one_cpow + tsum_pnat_eq_tsum_succ
     + Complex.ofReal_cpow ─► ofReal_bcPartition_eq_riemannZeta
```

**模块依赖**：`ArithmeticSelfAdjoint` 导入 `BostConnesDynamics` 与第四月 `StoneGenerator`；`BostConnesKMS` 导入 `BostConnesDynamics` 与 Mathlib `Analysis.Analytic.IsolatedZeros`、`Analysis.Complex.CauchyIntegral`，**不**导入 `ArithmeticSelfAdjoint`（\(\sigma_z\) 由单项式显式延拓，不经函数演算）；`BostConnesZeta` 导入 `BostConnesDynamics` 与 Mathlib `NumberTheory.LSeries.RiemannZeta`，只被根模块导入。

**审计（R11）**：`scripts/Month06DependencyAudit.lean` 对前四个第六月模块 389 个常量的传递闭包（5568 个常量）检查 \(\zeta\) / L 级数（名称、前缀、大小写不敏感子串、Mathlib 模块前缀）、第五月 `partitionFn` / `gibbsState`、`ATNP.Weil`、ATNP 模块白名单（7 个）与桥接隔离（正反对照）。依赖 `bcIso_mul_bcPhase_mul_adjoint` 的仍只有 `BCRep.regular`、`regular_twist_μ`：本周的单项式、KMS、自伴定理都不依赖它。

无条件定理；KMS 定理只以 `1 < β` 为前提；`StoneGeneratorStatement` 只对 `bcUnitaryGroup` 证明，没有未证 `Prop` 作为前提。

## 第 4 周

```
P25（ScatteringRouteAudit）
  Fintype.card_fun + card_subtype_compl + card_subtype_eq ─► card_subtype_ne_fun
  Equiv.funSplitAt + Fintype.prod_eq_mul_prod_subtype_ne + piTensor_one（第五月）─► reindex_piTensor_update
  det_reindex_self + det_kronecker + card_subtype_ne_fun ─► det_piTensor_update
  Finset.induction_on + piTensor_mul（第五月）+ det_mul + det_piTensor_update ─► det_piTensor
  det_piTensor + det_localS + localS_denom_ne_zero（第五月）─► det_localSchemeB

有限维密度矩阵（DensityMatrix，只依赖 Mathlib）
  Matrix.sum_apply ─► ptrace_apply ─► trace_ptrace, ptrace_kronecker
  posSemidef_sum + PosSemidef.submatrix ─► posSemidef_ptrace ─► IsDensityMatrix.ptrace
  PosSemidef.kronecker + trace_kronecker ─► IsDensityMatrix.kronecker
  posSemidef_vecMulVec_self_star ─► isDensityMatrix_pureState;  pureState_mul_self
  Equiv.piEquivPiSubtypeProd + Equiv.sum_comp + IsDensityMatrix.ptrace ─► IsDensityMatrix.reducedState
  trace_eq_sum_eigenvalues + PosSemidef.eigenvalues_nonneg ─► IsDensityMatrix.eigenvalues_le_one
     + Real.negMulLog_nonneg ─► entropy_nonneg
  mulVec_eigenvectorBasis + smul_eq_zero ─► eigenvalues_sq_of_idempotent ─► entropy_eq_zero_of_idempotent
     + pureState_mul_self ─► entropy_pureState
  roots_charpoly_eq_eigenvalues + charpoly_diagonal + Polynomial.roots_prod + Multiset.map_injective
     ─► map_eigenvalues_diagonal ─► entropy_diagonal ─► entropy_maxMixed

截断（BostConnesTruncation；第五月 partitionFn / gibbsWeight / gibbsState 与第 2 周 kmsState）
  tsum_eq_sum ─► tsum_ite_le ─► partitionFn_eq_tsum ─► tsum_truncWeight, tsum_ite_le_bcWeight
  norm_diag_le（第 2 周）─► summable_truncState ─► truncState（LinearMap.mkContinuous）
  diag_eq_inner + adjoint_inner_right（同第 2 周路线）─► truncState_star_mul_self_nonneg
  star_bcU_basis + phase_mul_phase_neg ─► bcEvol_diag ─► truncState_bcEvol
  tsum_ite_le + Fin.sum_univ_eq_sum_range ─► truncState_eq_sum ─► gibbsState_compress ─► truncState_eq_trace
  PosSemidef.diagonal + trace_gibbsWeight（第五月）─► isDensityMatrix_gibbsDensity
     + entropy_diagonal + Real.log_div + Real.log_rpow ─► entropy_gibbsDensity
  tsum_ite_le_bcWeight + tsum_bcWeight ─► partitionFn_le_bcPartition, tsum_tail_bcWeight
     ─► abs_truncWeight_sub_bcWeight ─► tsum_abs_truncWeight_sub_bcWeight
     + tsum_of_norm_bounded ─► norm_truncState_sub_kmsState_apply_le
     + ContinuousLinearMap.opNorm_le_bound ─► norm_truncState_sub_kmsState_le
  tsum_pnat_eq_tsum_succ + HasSum.tendsto_sum_nat ─► tendsto_partitionFn_bcPartition（不经 ζ）
     ─► tendsto_truncError ─► tendsto_truncState_apply
  bcIsoAdj_basis_of_not_dvd（第 2 周）─► truncState_bcIso_mul_adjoint
     + adjoint_bcIso_mul_bcIso + truncState_one ─► not_kms_truncState

紧预解式（ArithmeticResolvent，R13）
  memℓp_gen_iff ─► memℓp_mul_of_bounded;  lp.norm_le_of_tsum_le ─► norm_diag_mul_le ─► diagOp, norm_diagOp_le
  Complex.abs_im_le_norm / abs_re_le_norm ─► norm_resolventCoeff_le, norm_arithEnergy_mul_resolventCoeff_le
     ─► bcResolvent_mem_domain ─► bcHam_bcResolvent;  bcResolvent_bcHam（multOp_apply，第 3 周）
  Module.Finite.of_injective（restrictFin）─► finiteDimensional_finSupp
     + isCompactOperator_of_locallyCompactSpace_dom + IsCompactOperator.clm_comp ─► isCompactOperator_diagOp_trunc
  Real.log_le_log ─► norm_resolventCoeff_le_of_lt ─► norm_bcResolvent_sub_trunc_le
     + Real.tendsto_log_atTop + isCompactOperator_of_tendsto ─► isCompactOperator_bcResolvent
```

**模块依赖**：`ScatteringRouteAudit` 导入第五月 `LocalScattering`、`PrimeScattering`；`Tensor/DensityMatrix` 只导入 Mathlib（依赖审计第 7 项：闭包中无其他 ATNP 模块的常量）；`BostConnesTruncation` 导入第五月 `ArithmeticHamiltonian`、第 2 周 `BostConnesDynamics`、`DensityMatrix`；`ArithmeticResolvent` 导入第 3 周 `ArithmeticSelfAdjoint` 与 Mathlib `Analysis.Normed.Operator.Compact.Basic`。均不导入 `BostConnesZeta`。

**审计**：`ScatteringRouteAudit`、`ArithmeticResolvent`、`DensityMatrix` 加入无 \(\zeta\) 组（闭包 7224 个常量，ATNP 模块白名单 12 个，新增 `LocalScattering`、`PrimeScattering`）；`BostConnesTruncation` 单独一组：允许第五月 `partitionFn` / `gibbsState`（正对照：闭包中确实出现），其余禁止项不变（闭包 5570 个常量，ATNP 模块 6 个）。`tendsto_partitionFn_riemannZeta`（第五月）不在任何闭包中。

无条件定理；收敛与误差定理以 `1 < β`、`0 < N` 为前提，没有未证 `Prop` 作为前提。
