# Month 03 · Week 02 · build / axioms

Code commit: `81562bb`. Module: `ATNP/Weil/ZeroSumConvergence.lean` (imported by `ATNP.lean`).

```text
$ lake build
Build completed successfully (7529 jobs).
$ lake env lean ATNP.lean
(exit 0)
```

`#print axioms` — all `[propext, Classical.choice, Quot.sound]`:

- `ATNP.weightedSummable_of_countingBound_of_decay`
- `ATNP.ZeroSumWeightedAbsConv.of_countingBound_of_decay`
- `ATNP.WeightedCountingBound.of_finite`
- `ATNP.rapidDecayOn_zeroPairTerm_testMellin`
- `ATNP.nontrivialZeroSum_weightedAbsConv_of_countingBound`

No `sorryAx`. `NontrivialZeroCountingBound` is a `Prop` passed as a theorem argument, not an axiom.
