# Month02 final freeze re-verification

date_utc: 2026-12-17T09:42:00Z
lean_toolchain: leanprover/lean4:v4.37.0
mathlib_rev: b19a33db3379b26e9dd8e640ee93c4f0548fca0a

## How to read this log

1. Open this file on the Git commit you are reviewing (`master` tip or a pinned SHA).
2. Run the checks below on **that same commit**.
3. Do not use this log to certify a different commit.

P0 Lean source fixes (unchanged since these commits):

- `8ed8b74` — deleted `ClassicalWeilQuadraticFormDefined` / `classicalWeilQuadraticForm_not_defined`
- `b94b7d0` — updated `Positivity.lean` so it no longer says nonempty is unproved

Do **not** treat `0ab9740` as freeze evidence: that commit still contains the false marker and the outdated Positivity comment.

## Mandatory checks

```sh
git status --short
git rev-parse HEAD
git log -5 --oneline
git grep -n ClassicalWeilQuadraticFormDefined -- ATNP
git grep -n 'Nonemptiness is not proved' -- ATNP
rg -n 'MellinTransform|HilbertRepresentation' ATNP.lean
lake build
lake env lean ATNP.lean
```

Expected: both `git grep` commands print nothing; `ATNP.lean` imports both modules; build succeeds.

## Results recorded when this log was authored

### git grep ClassicalWeilQuadraticFormDefined -- ATNP

(no matches)

### git grep Nonemptiness is not proved -- ATNP

(no matches)

### Root imports (ATNP.lean)

```
11:import ATNP.Weil.MellinTransform
14:import ATNP.Weil.HilbertRepresentation
```

### sorry / axiom scan in ATNP/

(none)

### lake build

Build completed successfully (7519 jobs).

### lake env lean ATNP.lean

exit=0

### #print axioms (key theorems)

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

## Evidence boundary

This is a **local** re-verification record. It is not an external reviewer’s independent reproduction.
Theorem-level `#print axioms` does not replace project-wide transitive axiom closure or RH-independence.

## Permalink (always tip unless you pin a SHA)

- https://github.com/dgdxzgj-prog/ANTP-RH/blob/master/ATNP/Weil/HilbertRepresentation.lean
- https://github.com/dgdxzgj-prog/ANTP-RH/blob/master/ATNP/Weil/Positivity.lean
- https://github.com/dgdxzgj-prog/ANTP-RH/blob/master/ATNP.lean
