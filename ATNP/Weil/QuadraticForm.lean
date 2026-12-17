module

public import ATNP.Weil.TestFunctions
public import Mathlib.Analysis.Normed.Group.Basic
public import Mathlib.Analysis.RCLike.Basic

@[expose] public section

/-!
# Real functionals and sesquilinear data

`RealFunctional` is any map from `WeilTestFunction` to `ℝ`. The older name
`TestQuadraticForm` is an abbreviation for this type. A function of that type is not,
by itself, a quadratic form.

`HermitianSesquilinearForm` records the algebraic laws that would make a diagonal
real functional come from a Hermitian sesquilinear form: additive in each argument,
conjugate-linear in the first, linear in the second, and `B h g = star (B g h)`.
No field supplies the Weil explicit formula. The zero form is constructed so that the
structure is inhabited; its diagonal is the zero functional, not a Weil form.

`NormSquareRepresentation` says that one map `V` satisfies `Q g = ‖V g‖²` for every
test function `g`. The right-hand side is a single norm square. It has no signed
coefficient and no infinite series. `HasNormSquareRepresentation` is the existence of
some such `V`, still quantified as `∀ g` inside the representation. It is not the
weaker statement “for each `g` there exists a vector”. Neither statement is proved for
a form built from `riemannZeta`.
-/

namespace ATNP

/-- Any real-valued map on the working test-function type. -/
abbrev RealFunctional := WeilTestFunction → ℝ

/-- Historical name for `RealFunctional`. The type alone does not impose quadraticity. -/
abbrev TestQuadraticForm := RealFunctional

/-- Hermitian sesquilinear data on test functions. -/
structure HermitianSesquilinearForm where
  B : WeilTestFunction → WeilTestFunction → ℂ
  add_left : ∀ g₁ g₂ h, B (g₁ + g₂) h = B g₁ h + B g₂ h
  add_right : ∀ g h₁ h₂, B g (h₁ + h₂) = B g h₁ + B g h₂
  conjLinear_left : ∀ (c : ℂ) (g h : WeilTestFunction), B (c • g) h = star c * B g h
  linear_right : ∀ (c : ℂ) (g h : WeilTestFunction), B g (c • h) = c * B g h
  hermitian : ∀ g h, B h g = star (B g h)

/-- The zero sesquilinear form. Its existence does not bear on the Weil formula. -/
def HermitianSesquilinearForm.zero : HermitianSesquilinearForm where
  B := fun _ _ => 0
  add_left := by intros; simp
  add_right := by intros; simp
  conjLinear_left := by intros; simp
  linear_right := by intros; simp
  hermitian := by intros; simp

theorem HermitianSesquilinearForm.diagonal_conj_eq (β : HermitianSesquilinearForm)
    (g : WeilTestFunction) : star (β.B g g) = β.B g g :=
  (β.hermitian g g).symm

theorem HermitianSesquilinearForm.diagonal_im_eq_zero (β : HermitianSesquilinearForm)
    (g : WeilTestFunction) : (β.B g g).im = 0 := by
  have hstar : star (β.B g g) = β.B g g := β.diagonal_conj_eq g
  rw [Complex.star_def] at hstar
  exact (RCLike.conj_eq_iff_im (K := ℂ)).1 hstar

/-- The diagonal of a Hermitian sesquilinear form, read as a real functional. -/
def HermitianSesquilinearForm.toRealFunctional (β : HermitianSesquilinearForm) :
    RealFunctional :=
  fun g => (β.B g g).re

theorem HermitianSesquilinearForm.zero_toRealFunctional :
    HermitianSesquilinearForm.zero.toRealFunctional = fun _ => 0 := by
  ext g
  simp [HermitianSesquilinearForm.toRealFunctional, HermitianSesquilinearForm.zero]

/-- Data of a representation `Q g = ‖V g‖²` for every test function `g`. -/
structure NormSquareRepresentation (Q : RealFunctional) (E : Type*) [NormedAddCommGroup E] where
  V : WeilTestFunction → E
  agrees : ∀ g, Q g = ‖V g‖ ^ 2

/-- Existence of one map `V` such that `Q g = ‖V g‖²` holds for every `g`.
This is not proved for any functional built from the zeta function. -/
def HasNormSquareRepresentation (Q : RealFunctional) : Prop :=
  ∃ (E : Type) (inst : NormedAddCommGroup E),
    Nonempty (@NormSquareRepresentation Q E inst)

/-- The zero functional has the zero representation. This is not a Weil identity. -/
theorem zeroRealFunctional_hasNormSquare :
    HasNormSquareRepresentation (fun _ : WeilTestFunction => 0) := by
  refine ⟨ℂ, inferInstance, ⟨⟨fun _ => (0 : ℂ), ?_⟩⟩⟩
  intro g
  simp [norm_zero]

end ATNP
