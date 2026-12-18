module

public import ATNP.Weil.ExplicitFormula
public import ATNP.Weil.HilbertRepresentation
public import ATNP.Basic.RHStatement

@[expose] public section

/-!
# Weil quadratic form candidate: truncations, limit, and interfaces (Month 03 · Week 04)

This module constructs the formal Weil quadratic form candidate on `WeilTestFunction`
from the multiplicity-weighted zero pairing sum:

* Finite truncation (unconditional):
  `weilPairingSumTruncated T g = ∑_{|Im ρ| ≤ T} m_ρ G(ρ) conj(G(1 - conj ρ))`,
  and its real part `weilQuadraticFormTruncated T : RealFunctional`.
* Infinite limit (meaningful under a counting bound or `RiemannVonMangoldtStatement`):
  `weilPairingSum g = ∑'_ρ m_ρ G(ρ) conj(G(1 - conj ρ))`,
  and its real part `weilQuadraticForm : RealFunctional`.

## Proved here

* Quadratic homogeneity: `Q (c • g) = ‖c‖² * Q g` (both truncated and limit).
* Conjugation symmetry of the pairing term:
  `conj (zeroPairTerm G ρ) = zeroPairTerm G (1 - conj ρ)`.
* Real-valuedness of `weilPairingSumTruncated T g` under multiplicity invariance under
  `ρ ↦ 1 - conj ρ` (`MultiplicityOneSubConjInvariant`, stated as a `Prop`, not proved).
* Truncation convergence: under `NontrivialZeroCountingBound` (or
  `RiemannVonMangoldtStatement`), `weilQuadraticFormTruncated T g → weilQuadraticForm g`
  as `T → ∞`.
* Dependency link to Month 02: `WeilNormSquareRepresentationExists weilQuadraticForm`
  implies `IsPositive weilQuadraticForm`.

## Explicitly NOT proved

* `IsPositive weilQuadraticForm` (Weil positivity) is **not proved**.
* `WeilNormSquareRepresentationExists weilQuadraticForm` is **not proved**.
* `RHStatement` is **not proved**.
* Equivalence of `weilQuadraticForm` with the prime/Archimedean side of the explicit
  formula is **not proved** (`ExplicitFormulaStatement` remains open).
-/

namespace ATNP

open Complex Set Finset Filter ComplexConjugate
open scoped Topology

/-! ## Algebraic properties of the pairing term -/

/-- Conjugation swaps the two factors of `zeroPairTerm`, corresponding to `ρ ↦ 1 - conj ρ`. -/
theorem zeroPairTerm_conj_eq (G : ℂ → ℂ) (ρ : ℂ) :
    star (zeroPairTerm G ρ) = zeroPairTerm G (1 - star ρ) := by
  simp [zeroPairTerm, mul_comm]

theorem zeroPairTerm_smul (c : ℂ) (g : WeilTestFunction) (ρ : ℂ) :
    zeroPairTerm (testMellin (c • g)) ρ = ((‖c‖ ^ 2 : ℝ) : ℂ) * zeroPairTerm (testMellin g) ρ := by
  simp only [zeroPairTerm, testMellin_smul, star_mul']
  have hc : c * star c = ((‖c‖ ^ 2 : ℝ) : ℂ) := by
    rw [Complex.star_def, Complex.mul_conj, Complex.normSq_eq_norm_sq]
  calc (c * testMellin g ρ) * (star c * star (testMellin g (1 - star ρ)))
      = (c * star c) * (testMellin g ρ * star (testMellin g (1 - star ρ))) := by ring
    _ = ((‖c‖ ^ 2 : ℝ) : ℂ) * (testMellin g ρ * star (testMellin g (1 - star ρ))) := by rw [hc]

theorem zeroPairTerm_zero (ρ : ℂ) : zeroPairTerm (testMellin (0 : WeilTestFunction)) ρ = 0 := by
  have h := zeroPairTerm_smul 0 (0 : WeilTestFunction) ρ
  simpa using h

/-! ## Finite-height truncated Weil quadratic form (unconditional) -/

/-- Complex multiplicity-weighted pairing sum over nontrivial zeros with `|Im ρ| ≤ T`. -/
noncomputable def weilPairingSumTruncated (T : ℝ) (g : WeilTestFunction) : ℂ :=
  ∑ ρ ∈ (nontrivialZerosAbsImBounded_finite T).toFinset,
    (zeroMultiplicity ρ : ℂ) * zeroPairTerm (testMellin g) ρ

/-- Real-valued truncated Weil quadratic form candidate (`RealFunctional`). -/
noncomputable def weilQuadraticFormTruncated (T : ℝ) : RealFunctional :=
  fun g => (weilPairingSumTruncated T g).re

theorem weilPairingSumTruncated_smul (T : ℝ) (c : ℂ) (g : WeilTestFunction) :
    weilPairingSumTruncated T (c • g) =
      ((‖c‖ ^ 2 : ℝ) : ℂ) * weilPairingSumTruncated T g := by
  unfold weilPairingSumTruncated
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun ρ _ => ?_
  rw [zeroPairTerm_smul]
  ring

theorem weilQuadraticFormTruncated_smul (T : ℝ) (c : ℂ) (g : WeilTestFunction) :
    weilQuadraticFormTruncated T (c • g) = ‖c‖ ^ 2 * weilQuadraticFormTruncated T g := by
  rw [weilQuadraticFormTruncated, weilPairingSumTruncated_smul, Complex.re_ofReal_mul]
  rfl

theorem weilQuadraticFormTruncated_zero (T : ℝ) :
    weilQuadraticFormTruncated T 0 = 0 := by
  have h := weilQuadraticFormTruncated_smul T 0 0
  simpa using h

/-- **Open hypothesis (not proved here).** Multiplicity invariance under the reflection
`ρ ↦ 1 - conj ρ`. Equivalent to multiplicity invariance under `ρ ↦ 1 - ρ` given Week 03's
`zeroMultiplicity_conj`. -/
def MultiplicityOneSubConjInvariant : Prop :=
  ∀ ρ : ℂ, NontrivialZero ρ → zeroMultiplicity (1 - star ρ) = zeroMultiplicity ρ

/-- Under `MultiplicityOneSubConjInvariant`, the truncated pairing sum is real-valued
(`conj S = S`, hence `S.im = 0`). -/
theorem weilPairingSumTruncated_conj_eq_self (hinv : MultiplicityOneSubConjInvariant)
    (T : ℝ) (g : WeilTestFunction) :
    star (weilPairingSumTruncated T g) = weilPairingSumTruncated T g := by
  unfold weilPairingSumTruncated
  rw [star_sum]
  refine Finset.sum_bij (fun ρ _ => 1 - star ρ) ?_ ?_ ?_ ?_
  · intro ρ hρ
    rw [Set.Finite.mem_toFinset] at hρ ⊢
    exact ⟨nontrivialZero_one_sub_conj hρ.1, by simpa [Complex.star_def] using hρ.2⟩
  · intro a _ b _ hab
    have h1 : star a = star b := by linear_combination -hab
    simpa using congrArg star h1
  · intro ρ hρ
    refine ⟨1 - star ρ, ?_, by simp⟩
    rw [Set.Finite.mem_toFinset] at hρ ⊢
    exact ⟨nontrivialZero_one_sub_conj hρ.1, by simpa [Complex.star_def] using hρ.2⟩
  · intro ρ hρ
    have hρ' := (nontrivialZerosAbsImBounded_finite T).mem_toFinset.mp hρ
    simp only [star_mul', star_natCast, zeroPairTerm_conj_eq, hinv ρ hρ'.1]

theorem weilPairingSumTruncated_im_eq_zero (hinv : MultiplicityOneSubConjInvariant)
    (T : ℝ) (g : WeilTestFunction) :
    (weilPairingSumTruncated T g).im = 0 := by
  have h := congrArg Complex.im (weilPairingSumTruncated_conj_eq_self hinv T g)
  simp only [Complex.star_def, Complex.conj_im] at h
  linarith

/-- **Conditional on `RHStatement` (not proved).** If every nontrivial zero lies on the
critical line, then each truncated Weil quadratic form is nonnegative. -/
theorem weilQuadraticFormTruncated_nonneg_of_RH (hRH : RHStatement) (T : ℝ)
    (g : WeilTestFunction) : 0 ≤ weilQuadraticFormTruncated T g := by
  unfold weilQuadraticFormTruncated weilPairingSumTruncated
  rw [Complex.re_sum]
  refine Finset.sum_nonneg fun ρ hρ => ?_
  have hρz : NontrivialZero ρ :=
    ((nontrivialZerosAbsImBounded_finite T).mem_toFinset.mp hρ).1
  have hre : ρ.re = 1 / 2 := hRH ρ hρz
  have hfix : 1 - star ρ = ρ := by
    apply Complex.ext
    · simp; linarith
    · simp
  have hterm : zeroPairTerm (testMellin g) ρ = ((‖testMellin g ρ‖ ^ 2 : ℝ) : ℂ) := by
    rw [zeroPairTerm, hfix, Complex.star_def, Complex.mul_conj, Complex.normSq_eq_norm_sq]
  rw [hterm]
  simp only [Complex.mul_re, Complex.natCast_re, Complex.ofReal_re, Complex.natCast_im,
    Complex.ofReal_im, mul_zero, sub_zero]
  positivity

/-! ## Infinite Weil quadratic form candidate and truncation convergence -/

/-- Complex multiplicity-weighted pairing sum over all nontrivial zeros (unordered `tsum`).
Mathematically meaningful under `NontrivialZeroCountingBound` / `RiemannVonMangoldtStatement`. -/
noncomputable def weilPairingSum (g : WeilTestFunction) : ℂ :=
  ∑' ρ : nontrivialZeroSet, (zeroMultiplicity ρ.val : ℂ) * zeroPairTerm (testMellin g) ρ.val

/-- Formal Weil quadratic form candidate (`RealFunctional`). -/
noncomputable def weilQuadraticForm : RealFunctional :=
  fun g => (weilPairingSum g).re

theorem weilPairingSum_smul (c : ℂ) (g : WeilTestFunction) :
    weilPairingSum (c • g) = ((‖c‖ ^ 2 : ℝ) : ℂ) * weilPairingSum g := by
  unfold weilPairingSum
  rw [← tsum_mul_left]
  congr 1
  ext ρ
  rw [zeroPairTerm_smul]
  ring

theorem weilQuadraticForm_smul (c : ℂ) (g : WeilTestFunction) :
    weilQuadraticForm (c • g) = ‖c‖ ^ 2 * weilQuadraticForm g := by
  rw [weilQuadraticForm, weilPairingSum_smul, Complex.re_ofReal_mul]
  rfl

theorem weilQuadraticForm_zero : weilQuadraticForm 0 = 0 := by
  have h := weilQuadraticForm_smul 0 0
  simpa using h

/-- **Conditional theorem.** Under a counting bound, the finite-height truncated pairing
sums converge to `weilPairingSum g` as `T → ∞`. -/
theorem tendsto_weilPairingSumTruncated (g : WeilTestFunction) {C : ℝ} {d : ℕ}
    (hC : 0 ≤ C) (hcount : NontrivialZeroCountingBound C d) :
    Tendsto (fun T : ℝ => weilPairingSumTruncated T g) atTop (𝓝 (weilPairingSum g)) := by
  classical
  have habs := nontrivialZeroSum_weightedAbsConv_of_countingBound g hC hcount
  have hs : Summable fun ρ : nontrivialZeroSet =>
      (zeroMultiplicity ρ.val : ℂ) * zeroPairTerm (testMellin g) ρ.val := by
    refine Summable.of_norm (habs.congr fun ρ => ?_)
    simp
  let S : ℝ → Finset nontrivialZeroSet := fun T =>
    (nontrivialZerosAbsImBounded_finite T).toFinset.subtype (· ∈ nontrivialZeroSet)
  have hmono : Monotone S := by
    intro a b hab ρ hρ
    simp only [S, Finset.mem_subtype, Set.Finite.mem_toFinset] at hρ ⊢
    exact ⟨hρ.1, hρ.2.trans hab⟩
  have hcover : ∀ ρ, ∃ T, ρ ∈ S T := fun ρ =>
    ⟨|ρ.val.im|, by
      simp only [S, Finset.mem_subtype, Set.Finite.mem_toFinset]
      exact ⟨ρ.property, le_rfl⟩⟩
  have hlim : Tendsto (fun T => ∑ ρ ∈ S T,
      (zeroMultiplicity ρ.val : ℂ) * zeroPairTerm (testMellin g) ρ.val)
      atTop (𝓝 (weilPairingSum g)) :=
    (hs.hasSum : Tendsto _ atTop _).comp (tendsto_atTop_finset_of_monotone hmono hcover)
  refine hlim.congr fun T => ?_
  exact Finset.sum_subtype_of_mem
    (fun ρ => (zeroMultiplicity ρ : ℂ) * zeroPairTerm (testMellin g) ρ)
    (fun ρ hρ => ((nontrivialZerosAbsImBounded_finite T).mem_toFinset.mp hρ).1)

/-- **Conditional theorem.** Under a counting bound, the truncated Weil quadratic forms
converge pointwise to `weilQuadraticForm`. -/
theorem tendsto_weilQuadraticFormTruncated (g : WeilTestFunction) {C : ℝ} {d : ℕ}
    (hC : 0 ≤ C) (hcount : NontrivialZeroCountingBound C d) :
    Tendsto (fun T : ℝ => weilQuadraticFormTruncated T g) atTop (𝓝 (weilQuadraticForm g)) :=
  (Complex.continuous_re.tendsto _).comp (tendsto_weilPairingSumTruncated g hC hcount)

/-- **Conditional theorem.** Same truncation convergence directly under
`RiemannVonMangoldtStatement`. -/
theorem tendsto_weilQuadraticFormTruncated_of_riemannVonMangoldt
    (h : RiemannVonMangoldtStatement) (g : WeilTestFunction) :
    Tendsto (fun T : ℝ => weilQuadraticFormTruncated T g) atTop (𝓝 (weilQuadraticForm g)) := by
  obtain ⟨C, hC, hcount⟩ := nontrivialZeroCountingBound_of_riemannVonMangoldt h
  exact tendsto_weilQuadraticFormTruncated g hC hcount

/-! ## Connection to Month 02 Hilbert representation interface (dependency analysis only) -/

/-- **Dependency link (not a proof of positivity or existence of `V`).**
If a Hilbert norm-square representation exists for `weilQuadraticForm`, then
`weilQuadraticForm` is positive (`IsPositive`). Neither the hypothesis nor the conclusion
is proved in this repository. -/
theorem weilQuadraticForm_isPositive_of_hilbertRep
    (h : WeilNormSquareRepresentationExists weilQuadraticForm) :
    IsPositive weilQuadraticForm := by
  obtain ⟨H, _, _, _, R, hrep⟩ := h
  exact hrep.isPositive

end ATNP
