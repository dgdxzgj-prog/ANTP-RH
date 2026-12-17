module

public import ATNP.Weil.QuadraticForm

@[expose] public section

/-!
# Positivity as a property

`IsPositive Q` says `∀ g, 0 ≤ Q g`.

The `WeilTestFunction` space is nonempty (`WeilTestFunction.nonempty`, via the zero
element), and an explicit nonzero test function `nonzeroWeilTestFunction` has been
constructed (Month 02 week 1). So `IsPositive` is not an empty-truth statement about an
empty domain.

`IsPositive` only expresses nonnegativity on the test-function space. It does **not**
establish classical Weil positivity. The classical Weil quadratic form is not yet a Lean
object in this repository.

`normSquareRepresentation_implies_positive` assumes a `NormSquareRepresentation`. That
hypothesis already contains `∀ g, Q g = ‖V g‖²`. The proof rewrites each value as one
norm square and applies `sq_nonneg`. There is no signed coefficient and no series.
The converse is not claimed. The zero functional is nonnegative for the same reason;
that fact is not a Weil theorem. Riemann Hypothesis is neither a hypothesis nor a
conclusion.
-/

namespace ATNP

/-- Nonnegativity of a form on every test function in the working class. -/
def IsPositive (Q : TestQuadraticForm) : Prop :=
  ∀ g, 0 ≤ Q g

theorem normSquareRepresentation_implies_positive
    {Q : RealFunctional} {E : Type*} [NormedAddCommGroup E]
    (R : NormSquareRepresentation Q E) : IsPositive Q := by
  intro g
  rw [R.agrees g]
  exact sq_nonneg _

/-- The zero functional is nonnegative. It is not a Weil form. -/
theorem zeroRealFunctional_isPositive :
    IsPositive (fun _ : WeilTestFunction => 0) :=
  fun _ => le_rfl

end ATNP
