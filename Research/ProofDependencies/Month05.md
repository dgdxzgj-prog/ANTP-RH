# 第五个月证明依赖

## 第 1 周：`ATNP/Physics/BostConnes.lean`

只依赖 Mathlib（不导入本项目其他模块，不导入 \(\zeta\)）。

```
AddCircle.addOrderOf_period_div ─► addOrderOf_torsionGen ─┐
AddCircle.nsmul_eq_zero_iff ─────► torsion_eq_zmultiples ─┴─► natCard_torsion (Nat.card_zmultiples)
                                                              └─► ncard_torsion ─► ncard_fiber (+ exists_nsmul_eq)
                                                                         └─► card_torsionFinset
single_mul_heckeSum ─► heckeSum_mul_self ─► heckeProj_mul_self
Nat.gcd_eq_gcd_ab, Nat.coprime_div_gcd_div_gcd ─► exists_add_of_mem_torsion_lcm ─┐
mem_torsion_gcd_iff (addOrderOf_dvd_iff_nsmul_eq_zero, Nat.dvd_gcd_iff) ──────────┴─► card_filter_add_eq
card_filter_add_eq + Finset.sum_fiberwise_of_maps_to ─► heckeSum_mul_heckeSum ─► heckeProj_mul (Nat.gcd_mul_lcm)
Real.log_mul ─► arithEnergy_mul;  Real.log_lt_log ─► arithEnergy_strictMono ─► arithEnergy_eq_zero_iff
Complex.exp_add ─► phase_add ─► phaseEvolution_add ─► bcEvolution_add
Complex.norm_exp_ofReal_mul_I ─► norm_phase ─► norm_phaseEvolution_apply ─► sum_norm_sq_phaseEvolution ─► diagEvolution_norm
Complex.cpow_def_of_ne_zero, Real.log_div ─► phase_bcEnergy_eq_cpow ─► bcEvolution_single_mu
```

外部参考（只读，非依赖）：`natCard_torsion` 的路线同 TauCeti `TauCeti/Algebra/AddCircle.lean :: AddCircle.natCard_torsionBy`。

无条件定理；没有未证 `Prop` 作为前提。
