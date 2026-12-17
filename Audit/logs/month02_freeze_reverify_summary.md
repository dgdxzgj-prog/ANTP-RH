# Month02 freeze re-verification
date: 2026-12-17T09:25:51Z
git_head: 3e1b091da15bdd28f516de51b5a16c243c0055ad
lean_toolchain: leanprover/lean4:v4.37.0
mathlib_rev: b19a33db3379b26e9dd8e640ee93c4f0548fca0a

## source checks
ClassicalWeilQuadraticFormDefined in ATNP/: (absent)
old nonempty claim in Positivity.lean: (absent)
ATNP.lean imports: 11:import ATNP.Weil.MellinTransform
14:import ATNP.Weil.HilbertRepresentation

## sorry/axiom scan in ATNP/
(none)

## lake build
Build completed successfully (7519 jobs).
jobs_line: 2:Build completed successfully (7519 jobs).

## lake env lean ATNP.lean
exit=0
0 /tmp/root_lean.out

## #print axioms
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
