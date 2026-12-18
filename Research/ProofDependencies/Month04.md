# Month 04 · 证明依赖

状态词：**已证**（Lean 无条件定理，三项标准公理）／**条件**（Lean 中以假设形式出现）／**候选**（已定义，性质未证）／**未证**／**实数模型**（只在 \(\mathbb R_{>0}\) 上）／**阿代尔结论**（在 `AdeleRing ℤ ℚ` 上）。

## 节点总表（W3 结束时）

| 节点 | 内容 | 状态 | 依据 |
|---|---|---|---|
| M4-01 | 局部 \(p\)-进结构 | **已证**（复用 Mathlib + 特化引理） | `ATNP/Physics/Padic.lean` |
| M4-02 | \(\mathbb A_{\mathbb Q}\)、受限性、对角嵌入、乘积公式 | **已证 · 阿代尔结论** | `ATNP/Physics/Adeles.lean` |
| M4-03 | 阿代尔空间测度研究 | **部分 · 局部结论**：\(\mathbb R_{>0}\) 上 \(dx/x\) 已证；\(\mathbb Q_p\) 上 Haar 测度在 Borel 结构下存在；\(\mathbb A_{\mathbb Q}\) 与类空间上的测度未证（P14、P15） | `ATNP/Physics/AdelicMeasure.lean` |
| M4-04 | \(L^2(\mathbb R_{>0},dx/x)\) 模型 | **已证 · 实数模型** | `ATNP/Physics/AdelicMeasure.lean`、`ATNP/Physics/UnitaryDilation.lean :: logCoordEquiv` |
| M4-05 | 幺正缩放群 | **已证 · 实数模型** | `ATNP/Physics/UnitaryDilation.lean :: dilationHom` |
| M4-06 | 强连续性 | **已证 · 实数模型**（整个 \(L^2(\mathbb R)\) 与 \(L^2(\mathbb R_{>0},dx/x)\)） | `ATNP/Physics/StrongContinuity.lean :: continuous_translation_apply`、`continuous_dilation_apply` |
| M4-07 | Stone 适用性审计 | **完成（审计）**：Mathlib 无 Stone 定理；结论写成未证 `Prop` `StoneGeneratorStatement`，不是公理 | `Research/AdelicPrep/Month04_MathlibSurvey.md` §5；`ATNP/Physics/StoneGenerator.lean` |
| M4-08 | 生成元 | **部分**：`LinearPMap` 生成元与对称性已证；定义域稠密、自伴、与 \(-i\,d/du\) 的等同**未证**（P18、P19） | `ATNP/Physics/StoneGenerator.lean :: generator_isFormalAdjoint` |
| M4-09 | Mellin–Fourier 桥接 | 未证（W4） | — |
| M4-10 | 阿代尔环上的缩放作用；类空间分层 | 未证（W4）；类空间本身不定义（P14） | — |
| M4-11 | 月末审计 | 未开始 | — |

依赖边：M4-01 → M4-02 → M4-10；M4-04 → M4-05 → M4-06 → M4-07 → M4-08；M4-05 → M4-09；M4-03 → M4-10；全部 → M4-11。

## Week 01

```
Mathlib: padicNorm.int_eq_one_iff / nat_eq_one_iff
  └─ padicNorm_eq_one_of_not_dvd
Nat.primeFactors (num.natAbs * den)
  └─ finite_setOf_padicNorm_ne_one            (q ≠ 0 needed: setOf_padicNorm_zero_ne_one_infinite)
       ├─ eventually_padicNorm_eq_one
       └─ eventually_padicNorm_le_one
padicValRat.of_nat + Nat.factorization_def
  └─ padicNorm_natCast_eq_inv_pow
       └─ finprod_padicNorm_natCast   (Nat.prod_primeFactors_pow_factorization)
            └─ rat_product_formula     |q| · ∏ᶠ_p |q|_p = 1        [route B: factorisation]

Mathlib: Rat.HeightOneSpectrum.primesEquiv, Padic.adicCompletionEquiv
  └─ primeIdeal / finiteAdeleComponent
       ├─ finiteAdeleComponent_algebraMap  (AlgEquiv.commutes)
       │    └─ norm_finiteAdeleComponent_algebraMap  (Padic.eq_padicNorm)
       └─ eventually_norm_finiteAdeleComponent_le_one
            (FiniteAdeleRing.cofinite_mem_adicCompletionIntegers
             + PadicInt.coe_adicCompletionIntegersEquiv_symm_apply)

Rat.HeightOneSpectrum.span_natGenerator + RingHom.ext_int
  └─ primeIdeal_asIdeal          (primeIdeal p).asIdeal = (p)
       ├─ absNorm_primeIdeal     (Ideal.absNorm_span_singleton, Algebra.norm_self)
       └─ adicAbv_primeIdeal_natCast_prime
            (intValuation_singleton, WithZeroMulInt.toNNReal_neg_apply, adicAbv_coe_eq_one_iff)
            └─ adicAbv_primeIdeal_eq_padic   (Nat.recOnMul + Rat.AbsoluteValue.eq_on_nat_iff_eq)
                 └─ norm_embedding_primeIdeal  (FinitePlace.norm_embedding)
                      └─ norm_ratFiniteAdele_algebraMap_apply
                           └─ ratFiniteAdele_norm_algebraMap   |q| · ‖q‖_{𝔸_f} = 1
                                (FiniteAdeleRing.norm_eq_finprod_of_isUnit,
                                 finprod_comp_equiv primesEquiv, map_finprod, rat_product_formula)
                                └─ ratAdele_norm_algebraMap_eq_one   ‖q‖_{𝔸_ℚ} = 1
                                     (AdeleRing.norm_def, InfiniteAdeleRing.coe_norm_eq_abs_norm,
                                      Algebra.norm_self)

RingEquiv.piUnique + InfinitePlace.Completion.ringEquivRealOfIsReal Rat.isReal_infinitePlace
  └─ ratInfiniteAdeleEquivReal : InfiniteAdeleRing ℚ ≃+* ℝ
       └─ ratInfiniteAdeleEquivReal_algebraMap   (eq_ratCast, map_ratCast)
```

W1 的所有节点都与 RH、Weil 正性、显式公式无关，也不依赖它们。

## Week 02

```
Real.measurable_exp.measurePreserving
  └─ multHaar := map exp volume
       ├─ measurePreserving_exp_multHaar
       ├─ measurePreserving_log_multHaar        (log ∘ exp = id)
       ├─ multHaar_Iic_zero ─ ae_multHaar_pos
       ├─ multHaar_eq_withDensity               (lintegral_image_eq_lintegral_abs_deriv_mul)
       └─ measurePreserving_mul_left_multHaar   (c e^u = e^{u + log c}; map_add_right_eq_self)
            └─ measurePreserving_dilation
                 └─ dilation t := Lp.compMeasurePreservingₗᵢ ℂ (e^{-t} ·)
                      ├─ coeFn_dilation / norm_dilation / inner_dilation
                      ├─ dilation_zero   (compMeasurePreserving_id_apply)
                      ├─ dilation_add    (compMeasurePreserving_comp_apply)
                      │    └─ dilation_neg_dilation / dilation_dilation_neg
                      │         └─ dilationEquiv
                      │              └─ dilationUnitary  (Unitary.linearIsometryEquiv.symm)
                      │                   ├─ dilationUnitary_zero / _add / _neg (Unitary.star_eq_inv)
                      │                   └─ dilationHom : Multiplicative ℝ →* unitary
                      └─ logCoord_dilation   (e^{-t} e^u = e^{u - t})
                           └─ dilation_eq_conj

measurePreserving_sub_right volume
  └─ translation t ─ translation_zero / translation_add

logCoord (f ↦ f ∘ exp), expCoord (φ ↦ φ ∘ log)
  ├─ logCoord_expCoord   (log ∘ exp = id everywhere)
  └─ expCoord_logCoord   (exp ∘ log = id on (0, ∞); ae_multHaar_pos)
       └─ logCoordEquiv

ProperSpace ℚ_[p] + IsUltrametricDist.isOpen_closedBall
  └─ padicUnitBall : PositiveCompacts ℚ_[p]
       └─ exists_padic_addHaar   ([MeasurableSpace ℚ_[p]] [BorelSpace ℚ_[p]] as instance args;
                                  Measure.addHaarMeasure_self)
```

W2 的节点都只涉及 \(\mathbb R_{>0}\) 与单个 \(\mathbb Q_p\)，与 RH、Weil 正性无关。

## Week 03

```
ContinuousMap.curry ((t, u) ↦ u - t)
  └─ shiftMap : C(ℝ, C(ℝ, ℝ))          (measurePreserving_sub_right)
       └─ continuous_translation_apply   t ↦ T_t φ continuous, every φ ∈ L²(ℝ)
            (Continuous.compMeasurePreservingLp ← Lp.compMeasurePreserving_continuous:
             Lp.simpleFunc.dense + Lp.isometry_compMeasurePreserving;
             instances R1Space ℝ, BorelSpace ℝ, Regular volume, IsLocallyFiniteMeasure volume)
            ├─ tendsto_translation_sub_zero
            └─ expCoord_logCoord_dilation  U_t f = V⁻¹ T_t V f   (logCoord_dilation, expCoord_logCoord)
                 └─ continuous_dilation_apply   (expCoord.continuous ∘ ·)
                      ├─ tendsto_dilation_sub_zero
                      └─ continuous_dilationUnitary_apply

multHaar_Ioo_zero_eq_top   (Real.volume_Iio)
  └─ not_isLocallyFiniteMeasure_multHaar   (why the Mathlib theorem is not applied to dx/x)

StronglyContinuousUnitaryGroup E   (op, map_zero, map_add, inner_map, continuous_apply)
  ├─ norm_map
  ├─ diffQuot ─ diffQuot_add / diffQuot_smul
  │    └─ domain : Submodule ℂ E
  │         └─ derivative (limUnder; tendsto_nhds_unique)
  │              └─ generator : E →ₗ.[ℂ] E,  H v = i · lim (U_t v - v)/t
  │                   ├─ tendsto_diffQuot_generator / generator_eq_of_tendsto
  │                   ├─ generator_isFormalAdjoint   (inner_diffQuot, tendsto_neg_nhdsNE_zero)
  │                   └─ generator_trivial            (Check)
  └─ StoneGeneratorStatement := Dense D(H) ∧ IsSelfAdjoint H      [UNPROVED Prop, not an axiom]
       └─ generator_isClosed_of_stone                              [conditional]

translation_add / inner_translation / continuous_translation_apply ─ translationGroup
dilation_add / inner_dilation_neg / continuous_dilation_apply     ─ dilationGroup
  └─ dilationGroup_generator_isFormalAdjoint / translationGroup_generator_isFormalAdjoint
```

W3 的节点都只涉及 \(\mathbb R\) 与 \(\mathbb R_{>0}\) 上的实数模型，与 RH、Weil 正性、显式公式无关；没有任何节点依赖 `StoneGeneratorStatement`，除了显式以它为假设的 `generator_isClosed_of_stone`。
