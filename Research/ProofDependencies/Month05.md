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

## 第 2 周：`ATNP/Physics/ArithmeticHamiltonian.lean`

导入 `BostConnes`（用 `arithEnergy`、`phase`、`diagEvolution`）与 Mathlib。

```
zeta_eq_tsum_one_div_nat_add_one_cpow, Complex.summable_one_div_nat_cpow ─► tendsto_partitionFn_riemannZeta
rpowNegHom + EulerProduct.summable_and_hasSum_factoredNumbers_prod_filter_prime_geometric ─► hasSum_factoredNumbers_eulerFactor
rpowNegHom + EulerProduct.summable_and_hasSum_smoothNumbers_prod_primesBelow_geometric ─► hasSum_smoothNumbers_eulerFactor
hasSum_smoothNumbers_eulerFactor + Nat.mem_smoothNumbers_of_lt + sum_le_hasSum ─► partitionFn_le_eulerProduct
hasSum_smoothNumbers_eulerFactor + hasSum_rpow_neg (Real.summable_nat_rpow_inv) + hasSum_le ─► eulerProduct_le_tsum
zeta_eq_tsum_one_div_nat_cpow ─► ofReal_tsum_rpow_neg;  riemannZeta_eulerProduct ─► tendsto_eulerProduct_riemannZeta
Matrix.exp_diagonal, Pi.coe_exp, Real.exp_eq_exp_ℝ ─► exp_neg_smul_truncEnergy ─► trace_exp_neg_smul_truncEnergy
partitionFn_pos ─► gibbsState_one, gibbsState_conjTranspose_mul_self_nonneg
Complex.exp_add ─► truncEvolution_add, truncEvolution_mul;  exp_truncEvolution_I_mul ─► gibbsState_kms
memℓp_gen_iff, norm_phase ─► memℓp_phase_mul ─► diagUnitaryLinear ─► diagUnitary (lp.norm_eq_tsum_rpow)
continuous_phase + tendsto_tsum_of_dominated_convergence + Real.continuous_rpow_const ─► continuous_diagUnitary_apply
```

无条件定理；没有未证 `Prop` 作为前提。
