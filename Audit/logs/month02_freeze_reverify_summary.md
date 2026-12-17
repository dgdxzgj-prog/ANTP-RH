# Month02 final freeze re-verification

date_utc: 2026-12-17T09:37:28Z
freeze_commit: c290cff577cfeec24d1996d419f7b9da283df0ef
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

- HilbertRepresentation: https://github.com/dgdxzgj-prog/ANTP-RH/blob/c290cff577cfeec24d1996d419f7b9da283df0ef/ATNP/Weil/HilbertRepresentation.lean
- Positivity: https://github.com/dgdxzgj-prog/ANTP-RH/blob/c290cff577cfeec24d1996d419f7b9da283df0ef/ATNP/Weil/Positivity.lean
- ATNP.lean: https://github.com/dgdxzgj-prog/ANTP-RH/blob/c290cff577cfeec24d1996d419f7b9da283df0ef/ATNP.lean
- This log: https://github.com/dgdxzgj-prog/ANTP-RH/blob/c290cff577cfeec24d1996d419f7b9da283df0ef/Audit/logs/month02_freeze_reverify_summary.md

## Post-bind confirmation on 2412e5a49445a88462ac54f2613acf21a7b8df42
### git status --short
 M Audit/Month02.md
 M Audit/logs/month02_freeze_reverify_summary.md
?? Audit/week01_review_og.jpg
### git rev-parse HEAD
2412e5a49445a88462ac54f2613acf21a7b8df42
### git log -5 --oneline
2412e5a Bind month-2 freeze evidence to a single Git snapshot.
94883c8 Record re-verification commit SHA in Month02 audit.
b94b7d0 Re-verify month-2 freeze against audit and archive evidence.
3e1b091 Record freeze-revision commit SHA in Month02 audit docs.
8ed8b74 Freeze month-2 B+ after audit: drop false marker, sync docs.
### git grep ClassicalWeilQuadraticFormDefined -- ATNP
(no matches)
### git grep Nonemptiness is not proved -- ATNP
(no matches)

## Evidence-package commit
freeze_commit (evidence package): df4a6f5053a6104f6f10a74f6d6f931c7d72120a
ATNP/Weil source for P0 greps unchanged since 8ed8b74/b94b7d0; package commit only binds docs+log.
### final git grep
(no matches)
(no matches)


## Authoritative tip note

Primary freeze evidence package tip at write time: `fcfcec167612ec93199df52865ab78883852a8d5`.
P0 Lean sources unchanged since `8ed8b74` (marker removed) and `b94b7d0` (Positivity comment).
Re-check on any later tip:

```
git grep -n ClassicalWeilQuadraticFormDefined -- ATNP
git grep -n "Nonemptiness is not proved" -- ATNP
```

Both must be empty.
