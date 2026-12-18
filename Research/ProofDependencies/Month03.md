# Month 03 · 证明依赖

## Week 01

```
analyticOn_riemannZeta / differentiableAt_riemannZeta (s ≠ 1)
  └─ analyticOrderAt / analyticOrderNatAt
       └─ zeroMultiplicity
            └─ one_le_zeroMultiplicity_of_nontrivialZero
                 (uses AnalyticOnNhd.analyticOrderAt_ne_top_of_isPreconnected on {1}ᶜ)

IsCompact.inter_riemannZetaZeros_finite
  └─ nontrivialZerosImBounded_finite
       └─ zeroCountingFunction / ZeroSumFinite (height truncation)

riemannZeta_neg_two_mul_nat_add_one
  └─ infinite_trivialZeros_in_height_zero_slice
       (blocks “height-only truncation of all zeros is finite”)

ZeroSumAbsConv.of_finite (Month 02)
  └─ ZeroSumFinite.absConv_unweighted
       └─ ZeroSumFinite.toZeroSumCandidate  (discards weights)

hasSum_fintype
  └─ ZeroSumWeightedAbsConv.of_finite
       └─ ZeroSumFinite.absConv_weighted
            └─ ZeroSumFinite.toMultiplicityZeroSum  (keeps weights; same value)

ZeroSumWeightedAbsConv + Summable.of_norm
  └─ MultiplicityZeroSum.summable
```

## Week 02

```
summable_of_sum_le + Finset.sum_fiberwise_of_maps_to + Nat.floor
  + Real.summable_one_div_nat_pow (p = 2)
  └─ weightedSummable_of_countingBound_of_decay      [abstract, RH-free]
       └─ ZeroSumWeightedAbsConv.of_countingBound_of_decay

exists_uniform_vertical_decay_bound g 0 1 m  (Month 02)
  + add_pow_le (for (1+x)^m ≤ 2^m (1+x^m))
  └─ mellin_bound_rescale
       └─ rapidDecayOn_zeroPairTerm_testMellin       [both factors, Re ∈ [0,1]]

NontrivialZeroCountingBound C d                      [HYPOTHESIS — not proved]
  + rapidDecayOn_zeroPairTerm_testMellin (m = d+2)
  └─ nontrivialZeroSum_weightedAbsConv_of_countingBound   [conditional]
       └─ nontrivialMultiplicityZeroSum
```

## Week 03

```
riemannZeta_conj (Mathlib) + deriv_conj_conj (Mathlib)
  └─ iteratedDeriv_conj_conj → iteratedDeriv_riemannZeta_conj
       + natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero (Mathlib)
       + analyticOrderAt_riemannZeta_ne_top (Week 01)
       └─ analyticOrderAt_riemannZeta_conj
            └─ zeroMultiplicity_conj                         [unconditional]
riemannZeta_conj └─ nontrivialZero_conj(_iff)
nontrivialZero_one_sub (Month 01, CompletedZeta) └─ nontrivialZero_one_sub_conj

zeroCountingFunction (Week 01, Im > 0)
  ├─ sum_le_zeroCountingFunction_of_pos
  ├─ sum_le_zeroCountingFunction_of_neg   (conj injective + zeroMultiplicity_conj)
  └─ sum_le_realAxisZeroWeight             (realAxisNontrivialZeros_finite)
       └─ nontrivialZeroCountingBound_of_positive :
            PositiveZeroCountingBound C d ⇒ NontrivialZeroCountingBound (2C + C₀) d
  positiveZeroCountingBound_of_nontrivial : converse (same C)

RiemannVonMangoldtStatement                           [HYPOTHESIS — not proved]
  + zeroCountingFunction_mono + log x ≤ x − 1
  └─ positiveZeroCountingBound_of_riemannVonMangoldt   (K = 4(1+|C|), d = 2)
       └─ nontrivialZeroCountingBound_of_riemannVonMangoldt
            └─ nontrivialZeroSum_weightedAbsConv_of_riemannVonMangoldt   [conditional]

ExplicitFormula.lean (Bombieri 2000 normalisation)
  exists_uniform_vertical_decay_bound + mellin_bound_rescale
    └─ rapidDecayOn_testMellin
         + weightedSummable_of_countingBound_of_decay (Week 02)
         └─ zeroContributionAbsConv_of_countingBound          [conditional]
              + tendsto_atTop_finset_of_monotone (Mathlib)
              └─ tendsto_zeroContributionTruncation           [conditional]
  WeilTestFunction support bounds (Month 02)
    └─ primePowerTerm_eventually_zero → summable / = truncation / tendsto   [unconditional]
  ArchimedeanIntegrable g                                     [OPEN — not proved]
    + intervalIntegral_tendsto_integral_Ioi (Mathlib)
    └─ tendsto_archimedeanTruncation                          [conditional]
  ExplicitFormulaStatement g                                  [NOT PROVED, not assumed]
    explicitFormulaStatement_iff_of_countingBound : only identifies the limit
```

### 文献 — 定理依赖表

| 文献结果 | Lean 对象 | 状态 |
|---|---|---|
| \(\zeta(\bar s)=\overline{\zeta(s)}\) | `riemannZeta_conj` | Mathlib |
| 函数方程 | `riemannZeta_one_sub`；Month 01 `nontrivialZero_one_sub` | Mathlib / 已证 |
| 重数共轭不变 | `zeroMultiplicity_conj` | 已证 |
| 重数 \(\rho\mapsto1-\rho\) 不变 | — | 未证 |
| Riemann–von Mangoldt（Titchmarsh Thm 9.4） | `RiemannVonMangoldtStatement` | 假设 |
| 显式公式（Bombieri 2000） | `ExplicitFormulaStatement` | 未证 |
| Archimedean 积分收敛 | `ArchimedeanIntegrable` | 开放 |

未进入依赖闭包：Riemann–von Mangoldt 的证明、Archimedean 可积性、显式公式本身、Weil 正性、Hilbert 表示存在性。

## Week 04

```
ContDiff ℝ ⊤ (⇑g) + Convex.norm_image_sub_le_of_norm_deriv_le (on [1, M₀])
  + integrableOn_Ioi_rpow_of_lt (p = -2, on (M₀, ∞))
  └─ ExplicitFormula.lean :: archimedeanIntegrable             [UNCONDITIONAL]
       └─ tendsto_archimedeanTruncation_unconditional

mellin_comp_inv + Complex.cpow_sub
  └─ ExplicitFormula.lean :: mellin_mellinDual
       └─ poleCorrection_mellinDual                            [UNCONDITIONAL]

WeilQuadraticForm.lean
  nontrivialZerosAbsImBounded_finite + zeroPairTerm
    └─ weilPairingSumTruncated / weilQuadraticFormTruncated    [UNCONDITIONAL]
         ├─ weilQuadraticFormTruncated_smul (quadratic homogeneity)
         ├─ MultiplicityOneSubConjInvariant ⇒ weilPairingSumTruncated_im_eq_zero
         └─ RHStatement ⇒ weilQuadraticFormTruncated_nonneg_of_RH
  NontrivialZeroCountingBound / RiemannVonMangoldtStatement    [HYPOTHESIS]
    └─ tendsto_weilQuadraticFormTruncated (_of_riemannVonMangoldt)
  WeilNormSquareRepresentationExists weilQuadraticForm         [NOT PROVED]
    └─ weilQuadraticForm_isPositive_of_hilbertRep ⇒ IsPositive weilQuadraticForm
```

**完整二次型结构尚缺的后续工作（不与二次齐次性混同）**：加法展开、极化恒等式、对应的半双线性形式、完整共轭对称性、以及非零性 `∃ g, weilQuadraticForm g ≠ 0` 的形式化证明。
