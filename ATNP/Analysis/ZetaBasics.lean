module

public import ATNP.Basic.RHStatement
public import Mathlib.NumberTheory.LSeries.Nonvanishing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

public section

/-!
# Zeta basics and the two RH formulations

This module does not prove the Riemann hypothesis.

`RHStatement_iff_RiemannHypothesis` is an equivalence of two propositions. It uses
Mathlib's half-plane theorems:

* `riemannZeta_ne_zero_of_one_le_re`
* `riemannZeta_eq_zero_iff_of_re_nonpos`
* `mathlib_RH_implies_RHStatement`
-/

namespace ATNP

/-- A trivial zero `-2(n+1)` is a zero, and it lies outside the open critical strip. -/
theorem trivialZero_outside_strip (n : ℕ) :
    riemannZeta (-2 * (n + 1)) = 0 ∧ ¬ NontrivialZero (-2 * (n + 1)) := by
  refine ⟨riemannZeta_neg_two_mul_nat_add_one n, ?_⟩
  intro h
  rcases h with ⟨_, hpos, _⟩
  let z : ℂ := -2 * ((n : ℂ) + 1)
  have hz : -2 * (n + 1) = z := by
    simp [z]
  have hre : z.re = -2 * ((n : ℝ) + 1) := by
    simp [z, Complex.mul_re, Complex.neg_re, Complex.add_re, Complex.add_im,
      Complex.natCast_re, Complex.natCast_im, Complex.one_re, Complex.one_im]
  rw [hz] at hpos
  rw [hre] at hpos
  have hnat : (0 : ℝ) ≤ (n : ℝ) := by
    positivity
  linarith

/-- The critical-strip formulation implies Mathlib's `RiemannHypothesis`.

The left half-plane is handled by `riemannZeta_eq_zero_iff_of_re_nonpos`, and the
half-plane `1 ≤ re s` by `riemannZeta_ne_zero_of_one_le_re`. Neither step assumes RH.
-/
theorem RHStatement_implies_RiemannHypothesis (h : RHStatement) : RiemannHypothesis := by
  intro s hz htriv _hs1
  cases le_or_gt s.re 0 with
  | inl hnonpos =>
      exact False.elim <| htriv ((riemannZeta_eq_zero_iff_of_re_nonpos hnonpos).1 hz)
  | inr hpos =>
      cases le_or_gt 1 s.re with
      | inl hge =>
          exact absurd hz (riemannZeta_ne_zero_of_one_le_re hge)
      | inr hlt =>
          exact h s ⟨hz, hpos, hlt⟩

/-- The two formal Riemann-hypothesis statements are equivalent.

This theorem does not supply a proof of either statement.
-/
theorem RHStatement_iff_RiemannHypothesis : RHStatement ↔ RiemannHypothesis :=
  ⟨RHStatement_implies_RiemannHypothesis, mathlib_RH_implies_RHStatement⟩

/-!
## Analytic continuation

`riemannZeta` is already Mathlib's continued function. The Dirichlet series is only the
representation on `1 < re s`. Nothing here constructs a second continuation.
-/

/-- Dirichlet series on the half-plane of absolute convergence. -/
theorem zeta_dirichletSeries_of_one_lt_re {s : ℂ} (hs : 1 < s.re) :
    riemannZeta s = ∑' n : ℕ, 1 / (n : ℂ) ^ s :=
  zeta_eq_tsum_one_div_nat_cpow hs

/-- Differentiability of Mathlib's zeta off the point `s = 1`. -/
theorem zeta_differentiableAt_off_one {s : ℂ} (hs : s ≠ 1) :
    DifferentiableAt ℂ riemannZeta s :=
  differentiableAt_riemannZeta hs

/-- The hypotheses of `riemannZeta_one_sub` hold throughout the open critical strip.

The identity supplied by that theorem still contains the factor
`2 * (2π)^(-s) * Gamma s * cos(π s / 2)`. This lemma does not prove the factor is nonzero.
Zero symmetry of nontrivial zeros is `nontrivialZero_one_sub`.
-/
theorem riemannZeta_one_sub_applicable_of_strip {s : ℂ} (h0 : 0 < s.re) (h1 : s.re < 1) :
    (∀ n : ℕ, s ≠ -(n : ℂ)) ∧ s ≠ 1 := by
  refine ⟨?_, ?_⟩
  · intro n hn
    have hre : s.re = -((n : ℕ) : ℝ) := by
      rw [hn]
      simp [Complex.neg_re, Complex.natCast_re]
    linarith
  · rintro rfl
    simp [Complex.one_re] at h1

open Complex

theorem riemannZeta_one_sub_of_strip {s : ℂ} (h0 : 0 < s.re) (h1 : s.re < 1) :
    riemannZeta (1 - s) =
      2 * (2 * (Real.pi : ℂ)) ^ (-s) * Gamma s *
        cos ((Real.pi : ℂ) * s / 2) * riemannZeta s := by
  obtain ⟨hn, hs1⟩ := riemannZeta_one_sub_applicable_of_strip h0 h1
  exact riemannZeta_one_sub hn hs1

end ATNP
