# Month 03 · Week 03 · build / axioms

Evidence is produced by `scripts/verify_month03.sh`, which prints the commit it checked.
The authoritative, tip-bound run is the GitHub Actions run of `lean_action_ci.yml` on the
Week-03 commit (see `git log` / Actions page for that SHA); the local run below was made on
the working tree immediately before committing (parent `45417db` + Week-03 changes).

## Local run (2026-12-18)

```text
== root imports
13:import ATNP.Weil.ZeroSum
14:import ATNP.Weil.ZeroSumConvergence
15:import ATNP.Weil.ZeroSymmetry
16:import ATNP.Weil.ExplicitFormula
== type definitions
ZeroSum.lean:220            def ZeroSumWeightedAbsConv
ZeroSum.lean:281            structure MultiplicityZeroSum
ZeroSymmetry.lean:151       def PositiveZeroCountingBound
ZeroSymmetry.lean:258       def RiemannVonMangoldtStatement
ExplicitFormula.lean:248    def ExplicitFormulaStatement
== no sorry / axiom in ATNP sources
== build
Build completed successfully (7533 jobs).
root module OK
ATNP/Weil/ZeroSum.lean OK
ATNP/Weil/ZeroSumConvergence.lean OK
ATNP/Weil/ZeroSymmetry.lean OK
ATNP/Weil/ExplicitFormula.lean OK
== axioms
axioms OK (39 declarations, standard three only)
== explicit-formula normalisation (numerical sanity check, not a proof)
center x=2     zeros=-0.198235651712 rhs=-0.198235651735 diff=+2.32e-11
center x=1     zeros=+0.174571042992 rhs=+0.174571092997 diff=-5.00e-08
center x=1/2   zeros=-0.103314532198 rhs=-0.103314532205 diff=+7.58e-12
OK (max |diff| = 5.00e-08)
```

All 39 declarations in `scripts/Month03Axioms.lean` (Week 01: 12, Week 02: 5, Week 03:
11 + 11) depend only on `[propext, Classical.choice, Quot.sound]`. No `sorryAx`.

## Script fix

Lean wraps `#print axioms` output for long declaration names
(`nontrivialZeroSum_weightedAbsConv_of_riemannVonMangoldt`), splitting the axiom list
over three lines. The previous line-based count reported a false failure; the script now
flattens whitespace before counting.

## Hypotheses that are `Prop`s, not axioms

`PositiveZeroCountingBound`, `NontrivialZeroCountingBound`, `RiemannVonMangoldtStatement`,
`ArchimedeanIntegrable`, `ExplicitFormulaStatement`. None is proved; each appears only as a
theorem argument or as the subject of an `↔` that does not establish it.
