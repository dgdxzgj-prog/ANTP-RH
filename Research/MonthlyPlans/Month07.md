# ATNP-RH Month 07 · Executable plan

Period: **2027-05-20 – 2027-06-18** (nominal; the actual start is set when the user approves; early execution is marked in weekly reports)  
Canonical Chinese plan: [`第七个月开发计划.md`](../../第七个月开发计划.md) (version 1.0)  
Sources: Month 07 brief A (arithmetic tensor networks and information gain; pasted by the user, 2026-12-19); brief B (use `openai/math` as an external reference, audit before adjusting; pasted by the user, 2026-12-19); Month 06 month-end audit ([`Audit/Month06.md`](../../Audit/Month06.md), A−, passed) and review archive [`Audit/Month06_Week04.md`](../../Audit/Month06_Week04.md) (R16–R20).  
Stage: [`研发方案.md`](../../研发方案.md) phase 5 (months 7–8), §3.5 three layers, §4.2–§4.4.  
Survey: `scripts/Month07MathlibSurvey.lean` (compiles). Read-only references: TauCeti `ee9a02b7`; `openai/math` `d8a83e95` (Lean `v4.34.1`, Mathlib `d13f23b7`: **not importable**); `mrubinst/openai-erh-lean-check` `d6688059`.

Toolchain: Lean `v4.37.0` / Mathlib `v4.37.0`. No upgrades. No `sorry`. No new axioms. Frozen modules (Month 04: 8, Month 05: 6, Month 06: 9) are not modified.  
Do **not** claim RH, Weil positivity, "spectrum = zeros", infinite-dimensional entropy or tensor products, or that any finite-dimensional bound persists in a limit. External claims are quoted as "claimed by `openai/math` (2026-12-11); third-party formal check reported …; not independently reviewed by this project".  
Stop after each week and wait for independent review. Week 1 has **not** started.

## External reference check (§0 of the Chinese plan)

Verified on 2026-12-19 by read-only shallow clones in `/tmp`: the two preprints, `lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Main.lean :: dedekindZeta_criticalLine` and `riemannHypothesis`, proved by `critical_line_of_comparison` from `PrimeTarget`, `HasDigitPrimes`, `ArithmeticBound`, `GainLowerBound`; 631 Lean files in that directory; `ComparatorChallenges/` uses `sorry` by design. The third-party check reports 1083 modules compiled, three standard axioms, replay 1083/0, comparator accepted, five checkers accepted; lean4lean failed at first on a version mismatch and passed after a matching rebuild. The project has **not** reviewed the paper or rebuilt the development. The `⌊√log m⌋` and the two-sided squeeze in `研发方案.md` §4.4 come from this work, but its "gain" is a geometric tensor functional (Strassen asymptotic-spectrum route), not von Neumann entropy. **Decision D1** (user, after Week 1): whether the long-term direction changes.

## Weeks

### Week 01 (2027-05-20 – 05-26) — finite arithmetic tensor model (P0)

`ATNP/Tensor/ArithmeticTensorModel.lean`. Primes `P_N` (first `N` primes). Main model `d_p = p`, `H_p = ℂ[ℤ/p]`; the CRT (`ZMod.prodEquivPi`) gives `ℂ[ℤ/M_N] ≅ ⊗_{p ∈ P_N} ℂ[ℤ/p]`, `M_N = ∏ p`, so the factorisation is arithmetic, not tuned. Control model `d_p = 2` (uniform, reuses `piTensor`, `reducedState`). Both choices are fixed in Week 1. Dimension `M_N`; CRT unitary (basis to basis). States: product states; entangled states with explicit structure (interval state `∑_{k<L} |k⟩`; GHZ as non-arithmetic control). Conjecture to test: under the CRT, multiplicative data (e.g. the coprimality indicator) give product states, additive/order data generally give entangled states. Density matrices via `pureState`; reduced states: uniform model reuses `reducedState`; dependent-type version `Π p, Fin (d p)` in the new module, with a consistency theorem. Acceptance: dimension, normalisation, single-site marginals of product states are pure, at least one entangled instance has a non-pure marginal (proved), provenance list. Side track X (≈15%): import graph and definitions from `Main.lean` to the four hypotheses; concept comparison table; local rebuild feasibility (time-boxed 2 h, `-j 2`, `Main` only); `Research/External/OpenAIMath.md`. Engineering: R20 `ATNP/Core.lean` proposal only (separate commit after approval). Task sheet: [`Month07_Week01.md`](Month07_Week01.md).

### Week 02 (2027-05-27 – 06-02) — divisibility and shared indices (P0)

`ATNP/Tensor/ArithmeticDivisibility.lean`, `ATNP/Tensor/SharedIndexNetwork.lean`. Divisibility digraph on `{1..N}` (cover edges `a → ap`, compared with the full relation). Map: vertex `n ↦ ℂ[ℤ/n]`, edge `a ∣ b ↦` reduction `r_{a←b}` induced by `ZMod.castHom`. Properties to prove: functoriality `r_{a←b} ∘ r_{b←c} = r_{a←c}` (transitivity as composition of index links); compatibility with the CRT for squarefree moduli; candidate shared index `ℤ/gcd(a,b)` and whether it is unique. Hand-checkable instance (`N = 12`). Obstructions recorded.

### Week 03 (2027-06-03 – 06-09) — information gain and lower bound (focus)

`ATNP/Tensor/InformationGain.lean`, `ATNP/Tensor/InformationLowerBound.lean`, `Research/InformationGain.md`. Fix `e(T) = ΔI(T)/N_out` before the week starts; candidate `ΔI(T) = Σ_o S(ρ_o) − S(ρ_O)` (multi-information, relative to the product reference); amplification `m = q^r` with an explicit construction. Counterexample directions: product states, low entanglement, special dimensions, degenerate networks, `m` growing without gain growth. Expected obstruction (to be proved, not assumed): from `S(ρ_O) ≥ 0` (Month 06 `entropy_nonneg`) and `S(ρ_o) ≤ log d_o`, `e(T) ≤ max_o log d_o` (no subadditivity needed), so no unbounded lower bound `c √log m` holds for bounded local dimension; naive tensor powers leave `e` unchanged. At least one non-trivial finite information theorem (candidates: `S(ρ_A) ≤ log rank ≤ Σ_{e∈∂A} log d_e`; the dimension obstruction; an entropic CRT product/entanglement criterion). Negative results allowed.

### Week 04 (2027-06-10 – 06-18) — integration, audit, month-end

`Audit/Month07.md`, `scripts/verify_month07.sh`, `Month07Axioms.lean`, `Month07AxiomsAll.lean`, `Month07DependencyAudit.lean`, `scripts/Month07Frozen.sha256` (23 modules: Month 06's 19 + Month 06 Week 04's 4). Cycles, axioms, full constant scan, dependency closure (no `riemannZeta`, L-series, `ATNP.Weil`, `BostConnesZeta`), statement fidelity, independent counterexample search, dependency graph, list of unfinished tasks.

## Acceptance

| Grade | Criterion |
|---|---|
| B | concrete finite arithmetic tensor model with independently motivated local dimensions; dimension, normalisation, reduced states, entropy in Lean |
| B+ | + verified map from divisibility to shared indices (concrete linear maps with structural properties such as functoriality) and a non-trivial instance |
| A− | + a non-trivial information-gain theorem, or a rigorous counterexample/obstruction to the target bound; independent audit passed |
| A | + a substantive information-gain lower bound under general natural conditions with an independent mathematical audit |

Standard results (entropy nonnegativity, `S ≤ log d`, subadditivity, partial trace, CRT) and results along TauCeti or `openai/math` routes do not count as original. Side track X does not count towards the grade. Even an A does not mean RH is proved by this project.
