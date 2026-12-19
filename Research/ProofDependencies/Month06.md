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

