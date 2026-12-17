module

public import Mathlib.NumberTheory.LSeries.RiemannZeta

@[expose] public section

/-!
# Critical-strip vocabulary

`riemannZeta` is Mathlib's Riemann zeta function. This file does not define another zeta,
and it does not assert the Riemann hypothesis.
-/

namespace ATNP

/-- The critical line `Re(s) = 1 / 2`. -/
def CriticalLine (s : ℂ) : Prop :=
  s.re = 1 / 2

/-- A zero of Mathlib's `riemannZeta` in the open critical strip `0 < Re(s) < 1`. -/
def NontrivialZero (s : ℂ) : Prop :=
  riemannZeta s = 0 ∧ 0 < s.re ∧ s.re < 1

/-- Critical-strip form of the Riemann hypothesis.

This is the proposition
`∀ s, riemannZeta s = 0 → 0 < s.re → s.re < 1 → s.re = 1 / 2`.
It is not a theorem and it is not an axiom.
-/
def RHStatement : Prop :=
  ∀ s : ℂ, NontrivialZero s → CriticalLine s

/-- `1 / 2` lies on the critical line. This only checks `CriticalLine`. -/
theorem one_half_on_criticalLine : CriticalLine ((1 : ℂ) / 2) := by
  simp [CriticalLine]

end ATNP
