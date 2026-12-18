# Month 03 · Week 01 · build / axioms

## Revision (audit t_6b2487b5fd0481919238c94db53283f3)

Code commit: `81562bb` (pre-revision `8ba4ac8`). Same working tree for all commands.

### Root import (P0)

```text
$ git show 8ba4ac8:ATNP.lean | grep ZeroSum
import ATNP.Weil.ZeroSum
$ git grep -n "import ATNP.Weil.ZeroSum" -- ATNP.lean      # at 81562bb
13:import ATNP.Weil.ZeroSum
14:import ATNP.Weil.ZeroSumConvergence
```

The import was present at `8ba4ac8`; the audit read an older snapshot.

### Build

```text
$ lake build
Build completed successfully (7529 jobs).
$ lake env lean ATNP.lean
(no output, exit 0)
$ lake env lean --stdin   # import ATNP; #check ATNP.zeroMultiplicity …
ATNP.zeroMultiplicity : ℂ → ℕ
ATNP.ZeroSumFinite.absConv_weighted : ∀ (Z : ATNP.ZeroSumFinite), ATNP.ZeroSumWeightedAbsConv Z.G Z.zeros Z.weight
```

### `#print axioms`

All `[propext, Classical.choice, Quot.sound]`:

- `ATNP.one_le_zeroMultiplicity_of_nontrivialZero`
- `ATNP.nontrivialZerosImBounded_finite`
- `ATNP.infinite_trivialZeros_in_height_zero_slice`
- `ATNP.zeroCountingFunctionUnweighted_le_zeroCountingFunction`
- `ATNP.ZeroSumFinite.absConv_unweighted`
- `ATNP.ZeroSumWeightedAbsConv.of_finite`
- `ATNP.ZeroSumFinite.absConv_weighted`
- `ATNP.ZeroSumFinite.sum_eq_tsum`
- `ATNP.MultiplicityZeroSum.summable`
- `ATNP.ZeroSumFinite.toMultiplicityZeroSum_sum`
- `ATNP.zeroSumFinite_nontrivialImBounded_sum_of_nonpos`
- `ATNP.ZeroSumFinite.sum_empty`

No `sorryAx`. No project-added axioms.

## Initial (2026-12-17, commit `8ba4ac8`)

`lake build` succeeded (7527 jobs); the first seven theorems above had the same three axioms.
