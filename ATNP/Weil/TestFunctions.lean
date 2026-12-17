module

public import Mathlib.Analysis.Distribution.TestFunction
public import Mathlib.Analysis.MellinTransform
public import Mathlib.Order.Interval.Set.Defs
public import Mathlib.Topology.Order.OrderClosed

@[expose] public section

/-!
# Test functions for the Weil discussion

Mathlib already bundles compactly supported `C^∞` maps in
`TestFunction` (`𝓓(Ω, F)` in `Analysis/Distribution/TestFunction.lean`).
The working class is that object on the open half-line `(0, ∞)`, with values in `ℂ`.

The underlying map has type `ℝ → ℂ`. Its domain is all of `ℝ`. The condition
`tsupport ⊆ positiveRay` forces the map to vanish on `(−∞, 0]`, so the values there are
the zero extension of a function supported in `(0, ∞)`. They are not inputs outside the
carrier type.

`testMellin` is Mathlib's `mellin`: `∫_{t > 0} t^(s - 1) • f(t) dt`.
Naming this integral does not prove `MellinConvergent`, continuity or holomorphy in `s`,
an inversion formula, or a description of the image. This file does not define a Weil
explicit formula.

`Nonempty` is immediate from the zero test function. That fact is not existence of a
nonzero test function. Mathlib already supplies the canonical LF topology on
`TestFunction`; this file records the instance and does not prove completeness of
that topology or continuity of maps on it.
-/

namespace ATNP

/-- The open half-line `(0, ∞)`. -/
def positiveRay : TopologicalSpace.Opens ℝ :=
  ⟨Set.Ioi 0, isOpen_Ioi⟩

/-- `C_c^∞((0, ∞), ℂ)`, as Mathlib's test-function space on `positiveRay`.

`⊤ : ℕ∞` is infinite continuous differentiability. It is not the analytic class `ω`. -/
abbrev WeilTestFunction := _root_.TestFunction positiveRay ℂ ⊤

/-- Type nonempty via the zero element. This is not existence of a nonzero test function. -/
theorem WeilTestFunction.nonempty : Nonempty WeilTestFunction :=
  ⟨0⟩

/-- The zero test function is the zero map. -/
theorem WeilTestFunction.coe_zero (x : ℝ) : (0 : WeilTestFunction) x = 0 :=
  rfl

/-- Mathlib's canonical topology on the test-function space (LF topology). -/
noncomputable instance WeilTestFunction.instTopologicalSpace :
    TopologicalSpace WeilTestFunction :=
  inferInstance

theorem WeilTestFunction.tsupport_subset_positiveRay (g : WeilTestFunction) :
    tsupport (⇑g) ⊆ (positiveRay : Set ℝ) :=
  g.tsupport_subset

/-- On `(−∞, 0]` the `ℝ → ℂ` representative is zero, because those points lie outside
`positiveRay` and `TestFunction.zero_on_compl` applies. -/
theorem WeilTestFunction.zero_of_nonpos (g : WeilTestFunction) {x : ℝ} (hx : x ≤ 0) :
    g x = 0 := by
  refine g.zero_on_compl ?_
  rw [Set.mem_compl_iff, positiveRay, TopologicalSpace.Opens.coe_mk, Set.mem_Ioi]
  exact not_lt_of_ge hx

/-- The Mellin integral used below. This definition does not assert convergence. -/
noncomputable def testMellin (g : WeilTestFunction) (s : ℂ) : ℂ :=
  mellin (fun x => g x) s

/-- Convergence of `testMellin g s`. No theorem in this repository produces a witness. -/
def testMellinConvergent (g : WeilTestFunction) (s : ℂ) : Prop :=
  MellinConvergent (fun x => g x) s

end ATNP
