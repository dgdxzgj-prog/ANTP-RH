# ATNP-RH Month 06 · Executable plan

Period: **2027-04-20 – 2027-05-19** (nominal, shifted schedule; early execution is marked in weekly reports)  
Canonical Chinese plan: [`第六个月开发计划.md`](../../第六个月开发计划.md)  
Source: Month 06 brief (text pasted by the user, 2026-12-18); Month 05 month-end review (B+, passed, frozen; [`Audit/Month05.md`](../../Audit/Month05.md) §8–§10).  
Stage: [`研发方案.md`](../../研发方案.md) phase 4 (Bost–Connes part) and preparation for phase 5 (months 7–8, arithmetic tensor networks).  
Survey: `scripts/Month06MathlibSurvey.lean` (compiles). TauCeti read-only reference at `ee9a02b7` (same toolchain and Mathlib rev `b19a33db3379`).

Toolchain: Lean `v4.37.0` / Mathlib `v4.37.0`. No upgrades. No `sorry`. No new axioms. Frozen modules are not refactored.  
Do **not** claim RH, Weil positivity, "spectrum = zeros", a universal Bost–Connes C*-algebra, a KMS classification or phase transition, unbounded functional calculus, infinite tensor products, or an information-gain lower bound.  
Stop after each week and wait for independent review. Week 1 has **not** started.

## Theme

Bounded route change after Month 05 (raw Cayley product diverges, `det S_p ≡ 1`): Bost–Connes operator-level structure and dynamics (70%), scattering route review (20%), audit and Month 07 hand-over (10%).

## Probed facts that shape the plan

- **No star structure on `AddMonoidAlgebra`** in Mathlib (`#synth StarRing (AddMonoidAlgebra ℂ (AddCircle (1 : ℚ)))` fails). TauCeti: `TauCeti/Algebra/MonoidAlgebra/Star.lean :: instStarRing` (multiplicative `MonoidAlgebra` only).
- `μ_n` are non-unitary isometries: they cannot live in the group algebra or any finite-dimensional algebra. They are realised in the regular representation on `L2PNat = lp (fun _ : ℕ+ => ℂ) 2`, where `L2PNat →L[ℂ] L2PNat` is already a `CStarRing` (`#synth` succeeds) and star is the adjoint.
- Unbounded operators: `LinearPMap.adjoint`, `mem_adjoint_domain_of_exists`, `IsFormalAdjoint.le_adjoint` (dense domain), `isSelfAdjoint_def`, `eq_of_le_of_domain_eq`. TauCeti proves self-adjointness of maximal multiplication operators on `MeasureTheory.Lp _ 2 μ` (`TauCeti/MeasureTheory/Function/Lp/MaximalMultiplication/Basic.lean :: isSelfAdjoint_maximalMultiplication`): a standard result; our `lp` version is self-proved along that route and attributed, not counted as original.
- No unbounded functional calculus: "`U_t = e^{itH}`" is stated in Stone's sense (generator of `U` equals `-H` in the Month 04 convention `G v = i lim (U_t v - v)/t`).
- No partial trace / von Neumann entropy in Mathlib; TauCeti has both and deep properties (`TauCeti/LinearAlgebra/Matrix/Trace/Partial.lean :: partialTraceRight`, `TauCeti/Analysis/Matrix/Entropy.lean :: vonNeumannEntropy`, `.../StrongSubadditivity.lean :: PosSemidef.vonNeumannEntropy_strong_subadditivity`). Month 06 builds a minimal interface only.

## Weeks

### Week 01 (2027-04-20 – 04-26) — Bost–Connes algebra (P0)

`ATNP/Physics/BostConnesAlgebra.lean`: star on `AddMonoidAlgebra ℂ (AddCircle (1 : ℚ))` (`e(r)^* = e(-r)`, conjugate coefficients; `StarRing`, `StarModule`); `heckeProj` self-adjoint. Regular representation on `L2PNat`: `e(r) ε_k = e^{2πikr} ε_k`, `μ_n ε_k = ε_{nk}`, adjoint `μ_n^*`. Relations: `μ_n^* μ_n = 1`, `μ_m μ_n = μ_{mn}`, coprime commutation `μ_m μ_n^* = μ_n^* μ_m`, `μ_n^* e(r) μ_n = e(nr)`, **`μ_n e(r) μ_n^* = (1/n) Σ_{ns=r} e(s)`**, `μ_n μ_n^* = π(heckeProj n)`. Star homomorphism from the group algebra. Interface `BCRep H` (relations as fields; the regular representation is an instance). Task sheet: [`Month06_Week01.md`](Month06_Week01.md).

### Week 02 (2027-04-27 – 05-03) — dynamics and KMS (P0)

`σ_t = Ad U_t` with Month 05 `diagUnitary`: `StarAlgEquiv`, group law, `σ_t(e(r)) = e(r)`, `σ_t(μ_n) = n^{it} μ_n`, preserves the generated star subalgebra and its closure. Abstract: `BCRep` closed under `μ_n ↦ n^{it} μ_n` (the countable content of "relations preserved"; preservation by `Ad U_t` is automatic and not scored). Norm continuity of `t ↦ σ_t(a)` on the closure (not on all of `B(H)`). KMS state for real `β > 1`: `ω_β(a) = Z(β)^{-1} Σ n^{-β} ⟨ε_n, a ε_n⟩`; state; KMS condition `ω(AB) = ω(B σ_{iβ}(A))` for generators `A` (stretch: monomials). Literature on classification and the phase transition only.

### Week 03 (2027-05-04 – 05-10) — unbounded arithmetic Hamiltonian (P0)

`ATNP/Physics/ArithmeticSelfAdjoint.lean`: `D(H) = {f : Σ (log n)² |f n|² < ∞}`, `(H f)(n) = log n · f n` as `L2PNat →ₗ.[ℂ] L2PNat`; well-defined, dense (finite support), symmetric, self-adjoint (adjoint domain via `ε_n`). Package `diagUnitary` as Month 04 `StronglyContinuousUnitaryGroup`; generator `= -H`; `StoneGeneratorStatement` holds for it (first concrete instance; P18 for dilations stays open).

### Week 04 (2027-05-11 – 05-19) — scattering review, tensor preliminaries, audit (P1)

P25 general `piTensor` determinant (Lean attempt); P26–P28 review (a new scattering candidate only with independent motivation and an independence audit; "route paused" is an allowed outcome). `ATNP/Tensor/DensityMatrix.lean`: density matrices, bipartite partial trace (TauCeti convention), product and pure states, entropy via eigenvalues and `Real.negMulLog` (nonnegative, zero on pure states, `log d` on `I/d`); prime-subset reindexing of `piTensor` indices. Deeper entropy properties cited from TauCeti. `Audit/Month06.md`.

## Acceptance

| Grade | Criterion |
|---|---|
| B | star structure; all BC relations in the regular representation; `σ_t` a *-automorphism preserving the generated algebra with correct phases; `H` domain, density, symmetry; density-matrix / partial-trace interface; Month 05 negative results archived; engineering and axiom audit |
| B+ | + `BCRep` closed under the phase action; KMS state for `β > 1` with the KMS condition on generators; `H` self-adjoint |
| A− | + generator of the Month 05 unitary group `= -H` and `StoneGeneratorStatement` for it; norm continuity on the closure; KMS on monomials; basic entropy facts; P25 or a motivated, audited scattering candidate |

Target **B+**, stretch **A−**. Results along TauCeti routes count for deliverables, not as original non-trivial theorems.

## Engineering

`scripts/verify_month06.sh` + `scripts/Month06Axioms.lean` + `scripts/Month06AxiomsAll.lean` (modules loaded + per-module counts), wired into CI next to Months 03/04/05. Evidence bound to SHA + CI run. Cite `path :: declaration`. Every definition gets a Check. No bulk unreviewed code.
