module

public import ATNP.Weil.MellinTransform
public import Mathlib.Analysis.Normed.Group.Basic
public import Mathlib.Analysis.RCLike.Basic

@[expose] public section

/-!
# Real functionals, sesquilinear data, and Weil candidates

`RealFunctional` is any map from `WeilTestFunction` to `ℝ`. The older name
`TestQuadraticForm` is an abbreviation for this type. A function of that type is not,
by itself, a quadratic form.

`HermitianSesquilinearForm` records the algebraic laws that would make a diagonal
real functional come from a Hermitian sesquilinear form. The zero form is constructed
so that the structure is inhabited; its diagonal is the zero functional, not a Weil form.

Month-2 week 3 adds layered **candidates** for zero-sum and explicit-formula shapes.
They are not the classical Weil quadratic form. Absolute convergence of the zero sum is
an explicit hypothesis (`AbsConv`), not a theorem of this repository. No field asserts
RH or Weil positivity.
-/

namespace ATNP

open Complex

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

/-! ## Month 02 · Week 03 candidates (not classical Weil forms) -/

/-- Pairing term \(G(\rho)\overline{G(1-\overline{\rho})}\) at a single complex point. -/
noncomputable def zeroPairTerm (G : ℂ → ℂ) (ρ : ℂ) : ℂ :=
  G ρ * star (G (1 - star ρ))

/-- Absolute convergence hypothesis for a countable family of pairing terms.
This is an assumption, not a proved statement about zeta zeros. -/
def ZeroSumAbsConv (G : ℂ → ℂ) (zeros : Set ℂ) : Prop :=
  Summable fun ρ : zeros => ‖zeroPairTerm G ρ.val‖

/-- Candidate zero-sum data: a test function, its Mellin transform as `G`, a zero set,
and an explicit absolute-convergence hypothesis. This is **not** a classical Weil form. -/
structure ZeroSumCandidate where
  g : WeilTestFunction
  /-- Mellin transform used as \(G\). -/
  G : ℂ → ℂ := testMellin g
  /-- Working zero set (e.g. a subset of `riemannZetaZeros`). No multiplicity data. -/
  zeros : Set ℂ
  /-- Absolute convergence of pairing terms — required before any sum is formed. -/
  absConv : ZeroSumAbsConv G zeros

/-- Formal sum of pairing terms under the candidate's absolute-convergence hypothesis. -/
noncomputable def ZeroSumCandidate.sum (Z : ZeroSumCandidate) : ℂ :=
  ∑' ρ : Z.zeros, zeroPairTerm Z.G ρ.val

/-- The absolute-convergence hypothesis implies the pairing norms are summable.
This does not identify the sum with any classical Weil expression. -/
theorem ZeroSumCandidate.summable_norm (Z : ZeroSumCandidate) :
    Summable fun ρ : Z.zeros => ‖zeroPairTerm Z.G ρ.val‖ :=
  Z.absConv

/-- Finite zero sets always give absolute convergence of pairing terms.
The infinite case with \(N(T)=O(T\log T)\) plus vertical decay is audited in
`Research/WeilExplicitFormula.md` and is not a theorem of Mathlib `v4.37.0`. -/
theorem ZeroSumAbsConv.of_finite (G : ℂ → ℂ) (zeros : Set ℂ) (hfin : zeros.Finite) :
    ZeroSumAbsConv G zeros := by
  have : Fintype zeros := hfin.fintype
  exact (hasSum_fintype (fun ρ : zeros => ‖zeroPairTerm G ρ.val‖)).summable

/-- Explicit-formula candidate placeholder: records that prime-power and Archimedean
contributions are still missing. Not a classical Weil quadratic form. -/
structure ExplicitFormulaCandidate where
  zeroPart : ZeroSumCandidate
  /-- Prime-power contribution — not constructed in this repository. -/
  hasPrimePowerTerm : Bool := false
  /-- Archimedean / Gamma contribution — not constructed in this repository. -/
  hasArchimedeanTerm : Bool := false
  /-- Contributions at `s = 0` and `s = 1` — not constructed. -/
  hasPoleBoundaryTerm : Bool := false

/-- Sanity: the zero functional's trivial candidate on the empty zero set converges. -/
noncomputable def trivialZeroSumCandidate : ZeroSumCandidate where
  g := 0
  G := fun _ => 0
  zeros := ∅
  absConv := ZeroSumAbsConv.of_finite _ _ Set.finite_empty

theorem trivialZeroSumCandidate_sum :
    trivialZeroSumCandidate.sum = 0 := by
  simp [ZeroSumCandidate.sum, trivialZeroSumCandidate, tsum_empty]

end ATNP
