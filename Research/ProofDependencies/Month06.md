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
