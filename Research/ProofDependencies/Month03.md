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
```

未进入本周依赖闭包：无限 `ZeroSumAbsConv`、\(N(T)\) 渐近、显式公式各项、Weil 正性、Hilbert 表示存在性。
