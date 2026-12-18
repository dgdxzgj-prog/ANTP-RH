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

未进入依赖闭包：Riemann–von Mangoldt / \(N(T)=O(T\log T)\) 的形式化、显式公式各项、Weil 正性、Hilbert 表示存在性。
