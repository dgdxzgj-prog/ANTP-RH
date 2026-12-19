module

public import ATNP.Physics.BostConnesDynamics
public import Mathlib.NumberTheory.LSeries.RiemannZeta

@[expose] public section

/-!
# `Z(β) = ζ(β)` (Month 06 · Week 03)

Order of the argument: `bcPartition β` is *defined* in Week 02 (`BostConnesDynamics`) as the
series `∑_{n ≥ 1} n^{-β}`, without `ζ`. This module, and only this module among the Month 06
modules, imports Mathlib's `riemannZeta`; it proves `Z(β) = ζ(β)` for real `β > 1` from Mathlib's
Dirichlet series `zeta_eq_tsum_one_div_nat_add_one_cpow`. No other Month 06 module imports it
(checked by `scripts/Month06DependencyAudit.lean`).

**Boundary.** Real `β > 1` only: no analytic continuation, no zeros, no spectral statement.
-/

noncomputable section
namespace ATNP

/-- **`Z(β) = ζ(β)` for real `β > 1`.** `bcPartition` is defined in Week 02 as the series
`∑_{n ≥ 1} n^{-β}`, without `ζ`; this theorem compares it afterwards with Mathlib's
`riemannZeta` through the Dirichlet series `zeta_eq_tsum_one_div_nat_add_one_cpow`. -/
theorem ofReal_bcPartition_eq_riemannZeta {β : ℝ} (hβ : 1 < β) :
    (bcPartition β : ℂ) = riemannZeta β := by
  rw [zeta_eq_tsum_one_div_nat_add_one_cpow (by simpa using hβ), bcPartition, Complex.ofReal_tsum,
    tsum_pnat_eq_tsum_succ (f := fun n : ℕ => (((n : ℝ) ^ (-β) : ℝ) : ℂ))]
  refine tsum_congr fun n => ?_
  rw [Complex.ofReal_cpow (by positivity), Complex.ofReal_neg, Complex.cpow_neg, one_div]
  push_cast; rfl

end ATNP
