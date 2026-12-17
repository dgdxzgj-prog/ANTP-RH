# ATNP-RH Month 03 · Executable plan

Period: **2027-01-20 – 2027-02-18**  
Canonical Chinese plan: [`第三个月开发计划.md`](../../第三个月开发计划.md)  
Source brief: <https://chatgpt.com/s/t_6b23b1c448708191b530f175ed8ab906>

Toolchain: Lean `v4.37.0` / Mathlib `v4.37.0`. No upgrades. No `sorry`. No RH-equivalent axioms.  
Do **not** claim RH, Weil positivity, or \(Q_W=\|Vg\|^2\).

## Theme

From Mellin (Month 02) to a **convergent, auditable Weil-type quadratic form**:
explicit formula pieces + zero-sum convergence + formal candidate \(Q_W\).

- Main line **80%**: zeros/multiplicities, abs. convergence, explicit formula, quadratic form.
- Explore line **20%**: adelic scaling prep only (no full Stone / no spectrum = zeros).

## Month goals

1. Multiplicity-aware zeros + finite-height truncations.
2. Abstract abs. convergence: counting growth + rapid decay (reuse `exists_uniform_vertical_decay_bound`).
3. Classical explicit formula: pick **one** literature normalisation; split zero / prime-power / archimedean / pole terms.
4. Formal **candidate** Weil quadratic form + finite truncations + algebraic properties.
5. Wire to Month-02 Hilbert **interface** without assuming a representation exists.
6. Adelic prep report (explore line).

## Weeks

### Week 01 (2027-01-20 – 01-26) — zeros & multiplicity

- Audit Mathlib `riemannZetaZeros`.
- Multiplicity ≠ set; finite truncation ≠ infinite convergence.
- Lean: prefer `ATNP/Weil/ZeroSum.lean`; finite sums; docs.
- Report: `Research/WeeklyReports/Month03/Week01.md`.

### Week 02 (2027-01-27 – 02-02) — abs. convergence

- Abstract theorem independent of RH.
- Conditional bridge to zeta zero-counting; label unproved \(N(T)\) honestly.
- Lean: counting bound / rapid decay / abs. convergent interfaces.
- Report: `Week02.md`.

### Week 03 (2027-02-03 – 02-09) — explicit formula

- One literature version only.
- `ExplicitFormula.lean`: contributions + truncations + dependency table.
- Candidate ≠ proved classical formula.
- Report: `Week03.md`.

### Week 04 (2027-02-10 – 02-18) — Weil quadratic form + audit

- Non-trivial candidate `WeilQuadraticForm` (not the zero functional).
- Truncation → limit; symmetry/reality under stated hypotheses.
- Link `WeilNormSquareRepresentationExists` as open.
- `Audit/Month03.md`; build + `#print axioms` + tip-bound evidence.
- Report: `Week04.md`.

## Explore line (20%)

Write `Research/AdelicPrep/Month03.md`:
- Adeles / class space / measures (definitions survey).
- Model \(L^2(\mathbb R_{>0}, dx/x)\) scaling.
- Stone prerequisites only.

Forbidden: finite-dim unitary generator ⇒ unbounded Stone; generator spectrum ⇒ Riemann zeros.

## Acceptance targets

Overall target **B**, stretch **B+**. Not A-required.

| Id | Item | Target |
|---|---|---|
| M3-1 | Multiplicity + finite truncation | A |
| M3-2 | Abstract abs. convergence | A |
| M3-3 | Full \(N(T)\) formalization | B or D |
| M3-4 | Explicit formula pieces + normalisation | B |
| M3-5 | Unconditional full explicit formula | D OK |
| M3-6 | Weil quadratic candidate | A |
| M3-7 | Algebraic / convergence API | A or B |
| M3-8 | Weil positivity | D |
| M3-9 | Hilbert representation existence | D |
| M3-10 | Adelic prep report | B |

## Engineering

- Search Mathlib before inventing.
- Never package conditional theorems as unconditional.
- Weekly `lake build`; month-end also `lake env lean ATNP.lean`.
- Evidence must match the **same Git tip** being read (Month-02 freeze lesson).
- Update ledgers: Definitions / ProofDependencies / OpenProblems / RESEARCH_LOG / process.
