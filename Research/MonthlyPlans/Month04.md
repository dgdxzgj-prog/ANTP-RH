# ATNP-RH Month 04 · Executable plan

Period: **2027-02-19 – 2027-03-20**  
Canonical Chinese plan: [`第四个月开发计划.md`](../../第四个月开发计划.md)  
Source brief: <https://chatgpt.com/s/t_6b24ba6b7858819198688109c9aa2958>  
Stage: [`研发方案.md`](../../研发方案.md) phase 3 (months 3–4), "adelic dynamics and self-adjoint operators".  
External reference (read-only, not a Lake dependency): [TauCetiRoadmap](https://github.com/TauCetiProject/TauCetiRoadmap) — `ZerosOfLFunctions`, `AnalyticNumberTheoryPartI/II/III`.

Toolchain: Lean `v4.37.0` / Mathlib `v4.37.0`. No upgrades. No `sorry`. No new axioms (Stone's theorem included).  
Do **not** claim RH, Weil positivity, \(Q_W=\|Vg\|^2\), or "spectrum = zeros".  
Stop after each week and wait for independent review.

## Theme

From the Month-03 Weil/Mellin interfaces to a **real dynamical model**: an accurately defined, measure-correct, strongly continuous unitary dilation group and its generator.

| Line | Share |
|---|---|
| Adeles + local p-adic structure | 20% |
| Measures, dilation action, unitarity | 25% |
| Strong continuity + Stone generator | 25% |
| Mellin–Fourier bridge (arithmetic bridge) | 20% |
| Audit / CI / docs | 10% |

## Mathlib v4.37.0 inventory (probed locally)

- Reuse: `Padic`, `PadicInt`, `padicNorm`; `RestrictedProduct`; `NumberField.AdeleRing ℤ ℚ`; `algebraMap_injective`; `IdeleGroup`; `NumberField.IdeleClassGroup`.
- Product formula `NumberField.AdeleRing.norm_algebraMap_eq_one_of_ne_zero` is stated on `AdeleRing (𝓞 K) K` only → need a ℤ/𝓞 ℚ transfer lemma.
- **No** `MeasurableSpace ℚ_[p]` instance → local `borelize` + add-Haar.
- `measurePreserving_add_right`, `Lp.compMeasurePreservingₗᵢ`, `Lp.compMeasurePreserving_continuous`, `Filter.Tendsto.compMeasurePreservingLp`: L² translation is isometric and strongly continuous (probe compiled up to the `compMeasurePreserving id = id` glue).
- Plancherel `Lp.norm_fourier_eq` / `Lp.inner_fourier_eq`; `mellin_eq_fourier`; `mellinInv_mellin_eq`.
- Unbounded operators: `LinearPMap.adjoint`, `IsSelfAdjoint` on `E →ₗ.[𝕜] E` (`LinearPMap.isSelfAdjoint_def`; corrected in W1 — there is no constant `LinearPMap.IsSelfAdjoint`), `IsSelfAdjoint.isClosed`, `IsSelfAdjoint.dense_domain`.
- **No** Stone's theorem.

## Conventions (fixed this month)

- \((U_tf)(x)=f(e^{-t}x)\) on \(L^2(\mathbb R_{>0},dx/x)\); log coordinates \(u=\log x\): \((T_t\varphi)(u)=\varphi(u-t)\).
- \(U_t=e^{-itH}\), \(H=-i\,d/du=-i\,x\,d/dx\). (Month-03 prep used \(f(e^tx)\); record the sign change.)
- Mathlib inner product is conjugate-linear in the first slot; Fourier kernel \(e^{-2\pi i u\xi}\), so \(T_t\) becomes multiplication by \(e^{-2\pi i t\xi}\) and \(H\cong 2\pi\xi\).
- Critical-line bridge: \(L^2(dx)\) at \(\operatorname{Re}s=1/2\) ↔ \(L^2(dx/x)\) at \(\operatorname{Re}s=0\) via \(f\mapsto x^{1/2}f\).

## Weeks

### Week 01 (2027-02-19 – 02-25) — p-adics & adeles

- p-adic absolute value, ultrametric, \(\mathbb Z_p\); restricted product; diagonal embedding; product formula for \(\mathbb Q\).
- Separate \(\mathbb A_{\mathbb Q}\), \(\mathbb A_{\mathbb Q}/\mathbb Q^\times\) (adele class space, non-Hausdorff quotient), \(\mathbb A_{\mathbb Q}^\times/\mathbb Q^\times\) (idele class group).
- Lean: `ATNP/Physics/Padic.lean`, `ATNP/Physics/Adeles.lean` — specialisation lemmas only, no redefinitions.
- Report: `Research/WeeklyReports/Month04/Week01.md`. Target B.
- Detailed task sheet: [`Month04_Week01.md`](Month04_Week01.md) (W1-T0 … W1-T10).

### Week 02 (2027-02-26 – 03-04) — measure, L², dilation

- \(dx/x\) invariance; log-coordinate unitary \(L^2(\mathbb R_{>0},dx/x)\cong L^2(\mathbb R)\).
- Construct \(U_t\); prove linear, isometric, \(U_0=I\), \(U_tU_s=U_{t+s}\), \(U_t^{-1}=U_{-t}\).
- Lean: `AdelicMeasure.lean`, `UnitaryDilation.lean` (via `Lp.compMeasurePreservingₗᵢ`).
- Must be an actual construction, not a structure with a `unitary` field. Target B+.

### Week 03 (2027-03-05 – 03-11) — strong continuity & Stone

- Strong continuity, unconditional; cite the exact Mathlib density/continuity theorem and all hypotheses.
- Stone in three layers: A strongly continuous unitary group (prove) / B Stone prerequisites + Mathlib gap (audit; `Prop` interface if needed) / C concrete generator (model).
- Generator \(H=-i\,d/du\): dense domain, symmetry, closedness, adjoint, self-adjointness via `LinearPMap`. Stretch: Plancherel ⇒ multiplication operator \(2\pi\xi\) ⇒ self-adjoint.
- Lean: `StrongContinuity.lean`, `StoneGenerator.lean`. Target B+ (A− if self-adjoint generator proved).

### Week 04 (2027-03-12 – 03-20) — Mellin–Fourier bridge, adelic action, audit

- Mellin on \(\operatorname{Re}s=0\) = log-coordinate Fourier; dilation ↔ phase multiplication; critical-line twist \(x^{1/2}\).
- Adelic action in layers: on \(\mathbb A_{\mathbb Q}\) → quotient → measure/Hilbert space on the quotient (do not skip the middle).
- Lean: `MellinDynamics.lean`; `scripts/verify_month04.sh`, `scripts/Month04Axioms.lean`; CI.
- `Audit/Month04.md`, tip-bound evidence. Target B+.

## Acceptance targets

Overall **B+**, stretch **A−**.

| Id | Item | Target |
|---|---|---|
| M4-01 | Local p-adic structure | B |
| M4-02 | \(\mathbb A_{\mathbb Q}\) + restricted product interface | B+ |
| M4-03 | Adelic measure study | B |
| M4-04 | \(L^2(\mathbb R_{>0},dx/x)\) model | A− |
| M4-05 | Unitary dilation group | A |
| M4-06 | Strong continuity | A |
| M4-07 | Stone applicability audit | B+ |
| M4-08 | Generator + domain | B+ (A− stretch) |
| M4-09 | Mellin–Fourier bridge | B+ |
| M4-10 | Dilation on adele class space | B |
| M4-11 | Month-04 audit | required |
| — | Spectrum = zeros / Weil positivity / RH | not in scope |

## Out of scope this month

Month-03 leftovers stay open in `Research/OpenProblems.md`: P6 (explicit formula), P11 (RvM), P12 (positivity / representation), multiplicity invariance under \(\rho\mapsto1-\rho\), quadratic-form polarisation. TauCeti `ZerosOfLFunctions` §7.4 / §8.4 and `AnalyticNumberTheoryPartI` §1.8a are recorded as future routes, not this month's work.

## Engineering

- Search Mathlib and this repo before defining anything.
- Never package conditional theorems as unconditional; no axioms.
- Weekly `lake build`; month-end also `lake env lean ATNP.lean` and per-module compiles.
- Evidence bound to the same commit SHA and its CI run.
- Cite code as `path :: declaration`, not line numbers.
- Every new definition gets at least one "Checks" item (trivial case / sign / counterexample), TauCeti-style.
- Update ledgers: Definitions / ProofDependencies / OpenProblems / RESEARCH_LOG / process.
