# Month 03 · Week 04 · build / axioms

Evidence is produced by `scripts/verify_month03.sh`, which prints the commit it checked.
The authoritative, tip-bound run is the GitHub Actions run of `lean_action_ci.yml` on the
Week-04 commit.

## Local run (2026-12-18, working tree before commit)

```text
== root imports
ATNP.lean :: import ATNP.Weil.ZeroSum
ATNP.lean :: import ATNP.Weil.ZeroSumConvergence
ATNP.lean :: import ATNP.Weil.ZeroSymmetry
ATNP.lean :: import ATNP.Weil.ExplicitFormula
ATNP.lean :: import ATNP.Weil.WeilQuadraticForm
== no sorry / axiom in ATNP sources
== build
Build completed successfully (7535 jobs).
root module OK
ATNP/Weil/ZeroSum.lean OK
ATNP/Weil/ZeroSumConvergence.lean OK
ATNP/Weil/ZeroSymmetry.lean OK
ATNP/Weil/ExplicitFormula.lean OK
ATNP/Weil/WeilQuadraticForm.lean OK
== axioms
axioms OK (57 declarations, standard three only)
== explicit-formula normalisation (numerical sanity check, not a proof)
center x=2     zeros=-0.198235651712 rhs=-0.198235651735 diff=+2.32e-11
center x=1     zeros=+0.174571042992 rhs=+0.174571092997 diff=-5.00e-08
center x=1/2   zeros=-0.103314532198 rhs=-0.103314532205 diff=+7.58e-12
OK (max |diff| = 5.00e-08)
```

All 57 declarations in `scripts/Month03Axioms.lean` (Week 01: 12, Week 02: 5, Week 03:
11 + 11, Week 04: 5 + 13) depend only on `[propext, Classical.choice, Quot.sound]`.
No `sorryAx`.

## Unproved `Prop` hypotheses (never axioms)

`PositiveZeroCountingBound`, `NontrivialZeroCountingBound`, `RiemannVonMangoldtStatement`,
`ExplicitFormulaStatement`, `MultiplicityOneSubConjInvariant`, `RHStatement`,
`IsPositive weilQuadraticForm`, `WeilNormSquareRepresentationExists weilQuadraticForm`.
(`ArchimedeanIntegrable g` is now **unconditionally proved** as `archimedeanIntegrable`.)
