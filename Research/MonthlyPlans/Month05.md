# ATNP-RH Month 05 · Executable plan

Period: **2027-03-21 – 2027-04-19**  
Canonical Chinese plan: [`第五个月开发计划.md`](../../第五个月开发计划.md)  
Source brief: <https://chatgpt.com/s/t_6b24f8b1e5c08191b6a63e9d216440c7> (text pasted by the user)  
Stage: [`研发方案.md`](../../研发方案.md) phase 4 (months 5–6), "Bost–Connes and prime scattering".  
Startup survey: [`Research/BostConnes/Month05_Startup.md`](../BostConnes/Month05_Startup.md).

Toolchain: Lean `v4.37.0` / Mathlib `v4.37.0`. No upgrades. No `sorry`. No new axioms.  
Do **not** claim RH, Weil positivity, "spectrum = zeros", or that ζ/ξ is *derived* from a model into which its local factors were inserted.  
Stop after each week and wait for independent review. Week 1 has **not** started.

## Theme

Bost–Connes as the arithmetic base (35%); finite-prime scattering network as the main line (40%); audit (15%); track-A literature audit (10%).

## Mathlib v4.37.0 inventory (probed; `scripts/Month05MathlibSurvey.lean`)

- ℚ/ℤ: `AddCircle (1 : ℚ)` (Mathlib's own convention, cf. `CharacterModule`). Torsion: `AddCircle.finite_torsion`, `AddCircle.card_torsion_le_of_isSMulRegular` (only `≤ n`). Divisibility: `IsDivisibleBy` (`DivisibleBy` deprecated).
- ℕ^×: `ℕ+`. Group algebra: `AddMonoidAlgebra`.
- `CStarAlgebra`, `CStarRing`; matrices are `CStarRing` under `open scoped Matrix.Norms.L2Operator`. **No** crossed products, **no** KMS states.
- ζ: `zeta_eq_tsum_one_div_nat_cpow`, `zeta_nat_eq_tsum_of_gt_one`, `LSeries_one_eq_riemannZeta`; Euler product `riemannZeta_eulerProduct_tprod` / `_hasProd` / `riemannZeta_eulerProduct`; finite layer `EulerProduct.summable_and_hasSum_smoothNumbers_prod_primesBelow_tsum`.
- Matrices: `Matrix.unitaryGroup`, `Matrix.kronecker_mem_unitary`, `Matrix.det_of_mem_unitary`, `Matrix.det_mul`, `Matrix.det_kronecker` (exponents!).
- Infinite products: `HasProd`, `Multipliable`, `multipliable_one_add_of_summable` (**commutative** normed rings only).
- **No** trace class, Hilbert–Schmidt, Fredholm determinant (only Fredholm operators / index), infinite tensor products.
- `Complex.Gamma`, `Complex.Gammaℝ`, `Complex.Gamma_eq_integral`; `lp` with `lp.instInnerProductSpace`.

## Weeks

### Week 01 (2027-03-21 – 03-27) — Bost–Connes arithmetic skeleton (P0)

- `ATNP/Physics/BostConnes.lean`: ℕ+ acting on `AddCircle (1 : ℚ)` by `n • ·` as a monoid hom into `AddMonoid.End`; exact fibre count `#{s | n • s = r} = n`; Hecke idempotent `π_n = (1/n) Σ_{n s = 0} e(s)` in `AddMonoidAlgebra ℂ (AddCircle (1 : ℚ))`, `π_n * π_n = π_n` (stretch: `π_m π_n = π_lcm`); energy `E n = log n`, additivity; coefficient-level time evolution on `(n, r, m) ↦ (n/m)^{it}` (group law, fixes `e(r)`, norm-preserving on finite support). No crossed product claimed.
- Track A: literature comparison.
- Task sheet: [`Month05_Week01.md`](Month05_Week01.md).

### Week 02 (2027-03-28 – 04-03) — partition function & Euler product (P0)

- `ArithmeticHamiltonian.lean`: truncated diagonal `H_N`, `Z_N(β) = Σ_{n≤N} n^{-β}` (real β), monotone, `→ ζ(β)` for β > 1 via Mathlib; finite Euler identity over a finite prime set; `Z_N(β) ≤ ∏_{p≤N}(1-p^{-β})^{-1}`; infinite layer cited from Mathlib with its hypotheses; finite Gibbs state positive and normalised.
- KMS literature audit (β ≤ 1 unique; β > 1 extremal states; transition at β = 1). Not formalised.

### Week 03 (2027-04-04 – 04-10) — finite-prime scattering network (P1, core)

- `LocalScattering.lean`, `PrimeScattering.lean`: local `S_p(s)` on `ℂ^{d_p}`; critical-line unitarity proved for a concrete non-trivial example; model A (ordered product on one space) and model B (Kronecker product) separately; unitarity of each; determinant: model A via `det_mul`, model B via `det_kronecker` with exponents; comparison; independence audit (record explicitly if local Euler factors are inputs).

### Week 04 (2027-04-11 – 04-19) — convergence, regularisation, Γ, audit (P2)

- `GlobalScattering.lean`, `ScatteringDeterminant.lean`: pointwise / uniform-on-compact / operator-norm convergence kept distinct; ordered matrix-product convergence under `Σ_p sup_K ‖S_p - I‖ < ∞` (self-proved, L² operator norm); limit unitarity with the topology stated; determinant limit (model A) or obstruction report (model B: no infinite tensor products); archimedean channel via Tate's local integral (Gaussian is an input; Γ not hard-coded).
- `Audit/Month05.md`, tip-bound evidence, all-constants axiom scan.

## Acceptance

| Grade | Criterion |
|---|---|
| B | BC skeleton + finite-prime scattering model |
| B+ | + concrete local critical-line unitarity, finite global unitarity, model-specific determinant formulas, rigorous β > 1 link Z ↔ ζ |
| A− | + a genuinely non-trivial convergence theorem (ordered matrix product) and a credible archimedean channel |

Target **B+**, stretch **A−**.

## Corrections to the brief (after probing)

1. `|det U| = 1` for unitary `U` is already Mathlib (`Matrix.det_of_mem_unitary`); the content is unitarity of the concrete `S_p`.
2. `det S_N = det S_∞ ∏ det S_p` holds for model A only; model B has exponents (`Matrix.det_kronecker`).
3. `multipliable_one_add_of_summable` needs commutativity; ordered matrix products need their own proof; model B has no fixed ambient ring.
4. The natural scalar candidate `S_p(s) = (1 - p^{-s}) / (1 - p^{-(1-s)})` is a ratio of ζ's local Euler factors; if used, the independence audit must say so, and its finite products are partial `ζ(1-s)/ζ(s)`-type quotients, not a derivation of ζ.
5. `E(mn) = E(m) + E(n)` is about the energy function, not the operator.
6. The infinite Euler product is reused from Mathlib, not re-proved.

## Engineering

`scripts/verify_month05.sh` + `scripts/Month05Axioms.lean` + all-constants scan (pattern of `scripts/Month04AxiomsAll.lean`), wired into CI next to Months 03/04. Evidence bound to SHA + CI run. Cite `path :: declaration`. Every definition gets a Check.
