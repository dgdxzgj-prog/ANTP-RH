module

public import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension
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
the zero extension of a function supported in `(0, ∞)`.

`Nonempty` is immediate from the zero test function. That is not existence of a nonzero
test function. This file constructs an explicit nonzero example via a `ContDiffBump`
centered at `1`, with topological support inside `[1/4, 7/4] ⊂ (0, ∞)`.

`testMellin` is Mathlib's `mellin`. Naming the integral does not prove convergence.
-/

namespace ATNP

open scoped Topology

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

/-- A real bump centered at `1`, with inner radius `1/2` and outer radius `3/4`.

Its topological support is the closed ball `[1/4, 7/4]`, which lies in `(0, ∞)`. -/
noncomputable def standardRealBump : ContDiffBump (1 : ℝ) where
  rIn := 1 / 2
  rOut := 3 / 4
  rIn_pos := by norm_num
  rIn_lt_rOut := by norm_num

theorem standardRealBump_tsupport_eq :
    tsupport (⇑standardRealBump) = Metric.closedBall (1 : ℝ) (3 / 4) := by
  simpa [standardRealBump] using standardRealBump.tsupport_eq

theorem standardRealBump_tsupport_subset_Icc :
    tsupport (⇑standardRealBump) ⊆ Set.Icc (1 / 4 : ℝ) (7 / 4) := by
  rw [standardRealBump_tsupport_eq, Real.closedBall_eq_Icc]
  intro x hx
  simp only [Set.mem_Icc] at hx ⊢
  constructor <;> linarith

theorem standardRealBump_tsupport_subset_positiveRay :
    tsupport (⇑standardRealBump) ⊆ (positiveRay : Set ℝ) := by
  intro x hx
  have hxIcc := standardRealBump_tsupport_subset_Icc hx
  simp only [positiveRay, TopologicalSpace.Opens.coe_mk, Set.mem_Ioi]
  have : (1 / 4 : ℝ) ≤ x := hxIcc.1
  linarith

theorem standardRealBump_one : standardRealBump (1 : ℝ) = 1 := by
  refine standardRealBump.one_of_mem_closedBall ?_
  exact Metric.mem_closedBall_self (by norm_num : (0 : ℝ) ≤ 1 / 2)

/-- Complexification of `standardRealBump`. -/
noncomputable def standardComplexBump : ℝ → ℂ :=
  Complex.ofRealCLM ∘ standardRealBump

theorem standardComplexBump_contDiff : ContDiff ℝ (⊤ : ℕ∞) standardComplexBump :=
  Complex.ofRealCLM.contDiff.comp standardRealBump.contDiff

theorem standardComplexBump_hasCompactSupport : HasCompactSupport standardComplexBump :=
  standardRealBump.hasCompactSupport.comp_left (by simp)

theorem standardComplexBump_tsupport_subset_positiveRay :
    tsupport standardComplexBump ⊆ (positiveRay : Set ℝ) :=
  (tsupport_comp_subset (by simp) _).trans standardRealBump_tsupport_subset_positiveRay

theorem standardComplexBump_tsupport_subset_Icc :
    tsupport standardComplexBump ⊆ Set.Icc (1 / 4 : ℝ) (7 / 4) :=
  (tsupport_comp_subset (by simp) _).trans standardRealBump_tsupport_subset_Icc

theorem standardComplexBump_one : standardComplexBump 1 = 1 := by
  simp [standardComplexBump, standardRealBump_one]

/-- An explicit nonzero Weil test function: the complexification of `standardRealBump`. -/
noncomputable def nonzeroWeilTestFunction : WeilTestFunction where
  toFun := standardComplexBump
  contDiff' := standardComplexBump_contDiff
  hasCompactSupport' := standardComplexBump_hasCompactSupport
  tsupport_subset' := by
    simpa [positiveRay] using standardComplexBump_tsupport_subset_positiveRay

theorem nonzeroWeilTestFunction_apply (x : ℝ) :
    nonzeroWeilTestFunction x = standardComplexBump x :=
  rfl

theorem nonzeroWeilTestFunction_one : nonzeroWeilTestFunction 1 = 1 :=
  standardComplexBump_one

theorem nonzeroWeilTestFunction_ne_zero : nonzeroWeilTestFunction ≠ 0 := by
  intro h
  have := congrArg (fun g : WeilTestFunction => g 1) h
  simp [nonzeroWeilTestFunction_one] at this

/-- There exists a point of the positive ray at which the explicit test function is nonzero. -/
theorem exists_pos_ne_zero_nonzeroWeilTestFunction :
    ∃ x : ℝ, 0 < x ∧ nonzeroWeilTestFunction x ≠ 0 := by
  refine ⟨1, by norm_num, ?_⟩
  simp [nonzeroWeilTestFunction_one]

theorem nonzeroWeilTestFunction_tsupport_subset_Icc :
    tsupport (⇑nonzeroWeilTestFunction) ⊆ Set.Icc (1 / 4 : ℝ) (7 / 4) :=
  standardComplexBump_tsupport_subset_Icc

/-- Every point of the topological support is at least `1/4` away from `0` on the right. -/
theorem nonzeroWeilTestFunction_tsupport_away_from_zero :
    ∀ x ∈ tsupport (⇑nonzeroWeilTestFunction), (1 / 4 : ℝ) ≤ x := by
  intro x hx
  exact (nonzeroWeilTestFunction_tsupport_subset_Icc hx).1

theorem nonzeroWeilTestFunction_hasCompactSupport :
    HasCompactSupport (⇑nonzeroWeilTestFunction) :=
  nonzeroWeilTestFunction.hasCompactSupport

/-- Existence of a nonzero Weil test function. -/
theorem exists_nonzero_WeilTestFunction : ∃ g : WeilTestFunction, g ≠ 0 :=
  ⟨nonzeroWeilTestFunction, nonzeroWeilTestFunction_ne_zero⟩

/-- The Mellin integral used below. This definition does not assert convergence. -/
noncomputable def testMellin (g : WeilTestFunction) (s : ℂ) : ℂ :=
  mellin (fun x => g x) s

/-- Convergence of `testMellin g s`, i.e. Mathlib `MellinConvergent`.
Witnesses are proved in `ATNP.Weil.MellinTransform`. -/
def testMellinConvergent (g : WeilTestFunction) (s : ℂ) : Prop :=
  MellinConvergent (fun x => g x) s

end ATNP
