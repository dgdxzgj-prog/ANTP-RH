module

public import ATNP.Weil.Positivity
public import Mathlib.Analysis.InnerProductSpace.Basic

@[expose] public section

/-!
# Complex linear norm-square representation interface

Month-02 week 4 upgrades the older `NormSquareRepresentation` data into a layered interface:

1. a complex inner-product space `H` (completeness optional);
2. a complex-linear map `V` from Weil test functions into `H`;
3. the associated real functional `g ↦ ‖V g‖²`.

Distinctions recorded explicitly:

* `InnerProductSpace` ≠ `CompleteSpace` (Hilbert);
* algebraic linearity ≠ continuity / boundedness;
* abstract norm-square representation ≠ classical Weil quadratic form;
* the zero map represents the zero functional only — it is **not** called a Weil representation.

Existence of a representation for a genuine Weil form `Q_W` is an independent research
proposition (`WeilNormSquareRepresentationExists`). This file does not prove Weil positivity
or RH.
-/

namespace ATNP

open Complex

/-- Complex-linear map from Weil test functions into a complex inner-product space.
Continuity is not assumed. Completeness of the target is not assumed. -/
structure LinearInnerRepresentation
    (H : Type*) [NormedAddCommGroup H] [InnerProductSpace ℂ H] where
  /-- Underlying complex-linear map. -/
  V : WeilTestFunction →ₗ[ℂ] H

/-- Same data with a complete target — the Hilbert-space layer. -/
structure HilbertInnerRepresentation
    (H : Type*) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H] where
  V : WeilTestFunction →ₗ[ℂ] H

/-- Forget completeness. -/
def HilbertInnerRepresentation.toLinearInnerRepresentation
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (R : HilbertInnerRepresentation H) : LinearInnerRepresentation H where
  V := R.V

/-- Continuity of the representation map, recorded separately from linearity. -/
def LinearInnerRepresentation.IsContinuous
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (R : LinearInnerRepresentation H) : Prop :=
  Continuous R.V

/-- Operator boundedness with respect to a chosen test-function norm `p`.
Not identified with continuity unless the topology on test functions matches `p`. -/
def LinearInnerRepresentation.IsBoundedWith
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (R : LinearInnerRepresentation H) (p : WeilTestFunction → ℝ) : Prop :=
  ∃ C : ℝ, ∀ g, ‖R.V g‖ ≤ C * p g

/-- Norm-square functional attached to a linear representation. -/
noncomputable def LinearInnerRepresentation.normSquare
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (R : LinearInnerRepresentation H) : RealFunctional :=
  fun g => ‖R.V g‖ ^ 2

theorem LinearInnerRepresentation.normSquare_eq_re_inner
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (R : LinearInnerRepresentation H) (g : WeilTestFunction) :
    R.normSquare g = RCLike.re (inner ℂ (R.V g) (R.V g)) := by
  simpa [LinearInnerRepresentation.normSquare] using
    (InnerProductSpace.norm_sq_eq_re_inner (𝕜 := ℂ) (R.V g))

/-- Norm squares are nonnegative. This is not Weil positivity. -/
theorem LinearInnerRepresentation.normSquare_nonneg
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (R : LinearInnerRepresentation H) : IsPositive R.normSquare := by
  intro g
  exact sq_nonneg _

/-- `Q` is represented by `R` when `Q g = ‖R.V g‖²` for every test function. -/
def RepresentsByNormSquare
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (Q : RealFunctional) (R : LinearInnerRepresentation H) : Prop :=
  ∀ g, Q g = R.normSquare g

theorem RepresentsByNormSquare.isPositive
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    {Q : RealFunctional} {R : LinearInnerRepresentation H}
    (h : RepresentsByNormSquare Q R) : IsPositive Q := by
  intro g
  rw [h g]
  exact sq_nonneg _

/-- Convert a week-4 linear representation that agrees with `Q` into the older
`NormSquareRepresentation` package. -/
def RepresentsByNormSquare.toNormSquareRepresentation
    {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    {Q : RealFunctional} {R : LinearInnerRepresentation H}
    (h : RepresentsByNormSquare Q R) : NormSquareRepresentation Q H where
  V := R.V
  agrees := h

/-- Research proposition: some complete complex inner-product space carries a linear
representation of `Q`. Not proved for any Weil candidate in this repository. -/
def WeilNormSquareRepresentationExists (Q : RealFunctional) : Prop :=
  ∃ (H : Type) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H) (_ : CompleteSpace H),
    ∃ R : HilbertInnerRepresentation H,
      RepresentsByNormSquare Q R.toLinearInnerRepresentation

/-- The zero map into `ℂ`. It represents the zero functional only.
It is **not** a Weil representation. -/
noncomputable def zeroLinearInnerRepresentation : LinearInnerRepresentation ℂ where
  V := 0

theorem zeroLinearInnerRepresentation_normSquare :
    zeroLinearInnerRepresentation.normSquare = fun _ : WeilTestFunction => 0 := by
  ext g
  simp [LinearInnerRepresentation.normSquare, zeroLinearInnerRepresentation]

theorem zero_represents_zeroFunctional :
    RepresentsByNormSquare (fun _ : WeilTestFunction => 0) zeroLinearInnerRepresentation := by
  intro g
  simp [LinearInnerRepresentation.normSquare, zeroLinearInnerRepresentation]

/-- Completeness layer for the zero example. Still not a Weil representation. -/
noncomputable def zeroHilbertInnerRepresentation : HilbertInnerRepresentation ℂ where
  V := 0

theorem zero_hilbert_represents_zeroFunctional :
    RepresentsByNormSquare (fun _ : WeilTestFunction => 0)
      zeroHilbertInnerRepresentation.toLinearInnerRepresentation :=
  zero_represents_zeroFunctional

/-! ## Connection status with Weil / candidate forms

As of Month 02 week 4 (and the freeze revision of 2026-12-17):

* `ZeroSumCandidate` / `ExplicitFormulaCandidate` are **candidates**, not a formal `Q_W`;
* no definition in this repository is named as the classical Weil quadratic form;
* therefore `WeilNormSquareRepresentationExists` is not instantiated for a Weil form;
* constructing the zero map and calling it a Weil representation is forbidden by project rules.

The research status “classical Weil quadratic form not yet established” is recorded in
`PROJECT_STATUS.md`, `Research/OpenProblems.md` (P12), and `Research/Definitions.md`.
It is **not** encoded as a Lean proposition set to `False`.
-/

end ATNP
