module

public import ATNP.Basic.Definitions
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

public section

/-!
# Two formulations of RH

`mathlib_RH_implies_RHStatement` uses Mathlib's `RiemannHypothesis` as a hypothesis.
It does not prove the Riemann hypothesis.
-/

namespace ATNP

/-- Mathlib's Riemann hypothesis implies the critical-strip formulation `RHStatement`.

Mathlib's `RiemannHypothesis` says that every zero of `riemannZeta`, other than the
trivial zeros `-2, -4, -6, …` and the excluded point `s = 1`, has real part `1 / 2`.
A zero inside the open strip is neither a negative even integer nor `1`, so the
Mathlib statement forces it onto the critical line.

The converse is not claimed: ruling out zeros outside the open strip is a separate theorem.
-/
theorem mathlib_RH_implies_RHStatement (h : RiemannHypothesis) : RHStatement := by
  intro s hs
  obtain ⟨hz, hre_pos, hre_lt⟩ := hs
  have hs_ne_one : s ≠ 1 := by
    rintro rfl
    simp [Complex.one_re] at hre_lt
  refine h s hz ?_ hs_ne_one
  rintro ⟨n, hn⟩
  let z : ℂ := -2 * ((n : ℂ) + 1)
  have hs_eq : s = z := by
    simpa [z] using hn
  rw [hs_eq] at hre_pos
  have hre_eq : z.re = -2 * ((n : ℝ) + 1) := by
    simp [z, Complex.mul_re, Complex.neg_re, Complex.add_re, Complex.add_im,
      Complex.natCast_re, Complex.natCast_im, Complex.one_re, Complex.one_im]
  rw [hre_eq] at hre_pos
  have hnat : (0 : ℝ) ≤ (n : ℝ) := by
    positivity
  linarith

end ATNP
