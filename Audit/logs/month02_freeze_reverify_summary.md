# Month02 final freeze re-verification

date_utc: 2026-12-17T09:37:28Z
freeze_commit: FREEZE_COMMIT_PLACEHOLDER
lean_toolchain: leanprover/lean4:v4.37.0
mathlib_rev: b19a33db3379b26e9dd8e640ee93c4f0548fca0a
mathlib_short: b19a33db3379

## Binding rule

This log is valid **only** for `freeze_commit` above.
It must not be used to certify any earlier or later commit.
Earlier commit `0ab9740` still contained `ClassicalWeilQuadraticFormDefined` and the outdated Positivity nonempty claim; do not cite that commit as freeze evidence.
Source deletions landed in `8ed8b74` (marker) and wording sync in `b94b7d0`; this freeze package re-binds evidence to one snapshot.

## P0 source checks (`git grep -- ATNP`)

### ClassicalWeilQuadraticFormDefined
```
'(no matches)'
```

### classicalWeilQuadraticForm_not_defined
```
'(no matches)'
```

### Nonemptiness is not proved
```
'(no matches)'
```

## Root imports (`ATNP.lean`)

```
10:import ATNP.Weil.TestFunctions
11:import ATNP.Weil.MellinTransform
12:import ATNP.Weil.QuadraticForm
13:import ATNP.Weil.Positivity
14:import ATNP.Weil.HilbertRepresentation
```

## sorry / axiom scan (`ATNP/`)

```
(none)
```

## lake build

```
Build completed successfully (7519 jobs).
```

## lake env lean ATNP.lean

exit=0
stdout_bytes=0

## #print axioms

```
'ATNP.LinearInnerRepresentation.normSquare_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.LinearInnerRepresentation.normSquare_eq_re_inner' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.zero_represents_zeroFunctional' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.RepresentsByNormSquare.isPositive' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.zero_hilbert_represents_zeroFunctional' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.WeilTestFunction.nonempty' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.nonzeroWeilTestFunction_ne_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.exists_uniform_vertical_decay_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.normSquareRepresentation_implies_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
'ATNP.zeroRealFunctional_isPositive' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## GitHub permalinks for this freeze (fill after push)

- HilbertRepresentation: https://github.com/dgdxzgj-prog/ANTP-RH/blob/FREEZE_COMMIT_PLACEHOLDER/ATNP/Weil/HilbertRepresentation.lean
- Positivity: https://github.com/dgdxzgj-prog/ANTP-RH/blob/FREEZE_COMMIT_PLACEHOLDER/ATNP/Weil/Positivity.lean
- ATNP.lean: https://github.com/dgdxzgj-prog/ANTP-RH/blob/FREEZE_COMMIT_PLACEHOLDER/ATNP.lean
- This log: https://github.com/dgdxzgj-prog/ANTP-RH/blob/FREEZE_COMMIT_PLACEHOLDER/Audit/logs/month02_freeze_reverify_summary.md
