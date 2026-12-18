# Month 03 · Week 02 · build / axioms

## Revision for audit t_6b248db21b5c8191ad92e442ca3996c1 (2026-12-18)

Audited tip at the time: `dc71c62` (Lean sources unchanged since code commit `81562bb`).

### Source consistency (P0-1, P0-2)

```text
$ git show dc71c62:ATNP.lean | grep -n "^import ATNP.Weil.ZeroSum"
13:import ATNP.Weil.ZeroSum
14:import ATNP.Weil.ZeroSumConvergence
$ curl -s https://raw.githubusercontent.com/dgdxzgj-prog/ANTP-RH/master/ATNP.lean | grep -n ZeroSum
13:import ATNP.Weil.ZeroSum
14:import ATNP.Weil.ZeroSumConvergence
$ git grep -n "def ZeroSumWeightedAbsConv\|structure MultiplicityZeroSum" dc71c62 -- ATNP
dc71c62:ATNP/Weil/ZeroSum.lean:220:def ZeroSumWeightedAbsConv ...
dc71c62:ATNP/Weil/ZeroSum.lean:281:structure MultiplicityZeroSum where
```

The audit's view (no `ZeroSumConvergence` import, no weighted types) matches commit `8ba4ac8`.

### Clean clone build (P0-3)

```text
$ git clone https://github.com/dgdxzgj-prog/ANTP-RH.git /tmp/antp-clean
$ git checkout dc71c62            # HEAD dc71c62445fb1a07bf55450e7408c7dc173c9db0
$ cp -al <workspace>/.lake/packages .lake/packages   # Mathlib v4.37.0 oleans reused, not rebuilt
$ lake build
Build completed successfully (7529 jobs).          # all ATNP modules compiled from scratch
$ lake env lean ATNP.lean
ROOT_OK
```

Limitation: Mathlib itself was not recompiled. The GitHub Actions run (fresh runner, Mathlib fetched per manifest) is the more independent check.

### `scripts/verify_month03.sh` (workspace, HEAD dc71c62)

```text
13:import ATNP.Weil.ZeroSum
14:import ATNP.Weil.ZeroSumConvergence
220:def ZeroSumWeightedAbsConv ...
281:structure MultiplicityZeroSum where
Build completed successfully (7529 jobs).
root module OK
axioms OK (17 declarations, standard three only)
```

### CI

`lean_action_ci.yml` now runs `lean-action` then `scripts/verify_month03.sh`. The previous `docgen-action` step was removed: GitHub Pages is not enabled for the repository, so its deploy step failed with HTTP 404 on every run and marked the whole workflow red even though the Lean build step passed (e.g. run 50027203435 for `8ba4ac8`).

## Initial (code commit `81562bb`)

`lake build` succeeded (7529 jobs). `#print axioms` for
`weightedSummable_of_countingBound_of_decay`, `ZeroSumWeightedAbsConv.of_countingBound_of_decay`,
`WeightedCountingBound.of_finite`, `rapidDecayOn_zeroPairTerm_testMellin`,
`nontrivialZeroSum_weightedAbsConv_of_countingBound`: `[propext, Classical.choice, Quot.sound]`.
`NontrivialZeroCountingBound` is a `Prop` argument, not an axiom.
