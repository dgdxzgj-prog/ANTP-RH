# Month02 final freeze re-verification

date_utc: 2026-12-17T09:38:53Z
evidence_tip: f9516102431cad28dcd7c26b5df69fd6ea7644ff
lean_toolchain: leanprover/lean4:v4.37.0
mathlib_rev: b19a33db3379b26e9dd8e640ee93c4f0548fca0a

## Binding rule

Read this log on GitHub at the same commit as `Audit/Month02.md`.
P0 Lean sources are fixed since:
- `8ed8b74` removed `ClassicalWeilQuadraticFormDefined`
- `b94b7d0` updated `Positivity.lean` nonempty wording

Do **not** use `0ab9740` as freeze evidence (it still has the false marker and old comment).

## Required checks on the tip you are reading

```
git status --short
git rev-parse HEAD
git log -5 --oneline
git grep -n ClassicalWeilQuadraticFormDefined -- ATNP
git grep -n 'Nonemptiness is not proved' -- ATNP
```

Expected: both greps empty.

## Results on this workspace (pre-commit of this log file)

### git grep ClassicalWeilQuadraticFormDefined -- ATNP
(no matches)

### git grep Nonemptiness is not proved -- ATNP
(no matches)

### Root imports
11:import ATNP.Weil.MellinTransform
14:import ATNP.Weil.HilbertRepresentation

### sorry/axiom in ATNP/
(none)

### lake build
Build completed successfully (7519 jobs).

### lake env lean ATNP.lean
exit=0

### #print axioms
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

## Permalink pattern

https://github.com/dgdxzgj-prog/ANTP-RH/blob/master/ATNP/Weil/HilbertRepresentation.lean
https://github.com/dgdxzgj-prog/ANTP-RH/blob/master/ATNP/Weil/Positivity.lean
https://github.com/dgdxzgj-prog/ANTP-RH/blob/master/ATNP.lean

Use `master` tip or pin to the commit SHA of this file.

Note: evidence_tip is stamped in a follow-up commit; if it differs from HEAD by one SHA-stamp commit, run git grep on HEAD.
