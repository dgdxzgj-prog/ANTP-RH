module

public import ATNP.Weil.ZeroSymmetry
public import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
public import Mathlib.NumberTheory.Harmonic.EulerMascheroni
public import Mathlib.MeasureTheory.Integral.IntegralEqImproper
public import Mathlib.Order.Filter.AtTopBot.Finset
public import Mathlib.Algebra.Order.Floor.Semiring

@[expose] public section

/-!
# Classical Weil explicit formula: piecewise construction (Month 03 · Week 03)

## Literature version (single normalisation)

We follow **one** version: Bombieri, *Problems of the Millennium: The Riemann Hypothesis*
(Clay Mathematics Institute, 2000), explicit formula for `g` smooth with compact support
in `(0, ∞)` and `ĝ(s) = ∫₀^∞ g(x) x^{s-1} dx` (`= testMellin g s`):
\[
\sum_\rho \hat g(\rho)
 = \hat g(0) + \hat g(1)
 - \sum_{n\ge1}\Lambda(n)\bigl(g(n)+n^{-1}g(n^{-1})\bigr)
 - (\log 4\pi+\gamma)\,g(1)
 - \int_1^\infty\Bigl(g(x)+x^{-1}g(x^{-1})-\frac{2}{x}g(1)\Bigr)\frac{dx}{x-x^{-1}},
\]
with `∑_ρ` over nontrivial zeros counted with multiplicity, as `lim_{T→∞} ∑_{|Im ρ| ≤ T}`.
The transcription is recorded in `Research/WeilExplicitFormula.md` and **must be checked
against the source** before any downstream use.

## What is defined / proved

* Zero: `ZeroContribution`, `zeroContributionTruncation`. Absolute convergence and the
  `T → ∞` limit are proved **under** a counting bound.
* Prime power: `PrimePowerContribution`, `primePowerTruncation`. Finitely supported
  (unconditional).
* Archimedean: `ArchimedeanContribution`, `archimedeanTruncation`. `R → ∞` limit
  **under** `ArchimedeanIntegrable` (integrability itself is open).
* Pole: `PoleCorrection`. Definition only.
* FE symmetry: `mellinDual`. Prime-power and Archimedean integrands are invariant.

`ExplicitFormulaStatement g` is a `Prop`. It is **not proved**; it is not an axiom; no
theorem here derives it. Absolute convergence of the zero side does **not** establish the
formula (`explicitFormulaStatement_iff_of_countingBound` only identifies the limit).
-/

namespace ATNP

open Complex Set Finset Filter MeasureTheory
open scoped Topology

/-! ## Functional-equation dual of a test function -/

/-- `g♯(x) = x⁻¹ g(x⁻¹)`; on the Mellin side `ĝ♯(s) = ĝ(1 - s)`, the analogue of
`ρ ↦ 1 - ρ`. Only the pointwise identities below are proved. -/
noncomputable def mellinDual (f : ℝ → ℂ) (x : ℝ) : ℂ := ((x : ℂ))⁻¹ * f x⁻¹

lemma mellinDual_one (f : ℝ → ℂ) : mellinDual f 1 = f 1 := by
  simp [mellinDual]

/-! ## Prime-power contribution -/

/-- `Λ(n) (f(n) + n⁻¹ f(n⁻¹))`. -/
noncomputable def primePowerTerm (f : ℝ → ℂ) (n : ℕ) : ℂ :=
  (ArithmeticFunction.vonMangoldt n : ℂ) * (f n + ((n : ℂ))⁻¹ * f ((n : ℝ)⁻¹))

/-- Truncation `∑_{n < N}`. -/
noncomputable def primePowerTruncation (f : ℝ → ℂ) (N : ℕ) : ℂ :=
  ∑ n ∈ range N, primePowerTerm f n

/-- `∑_{n ≥ 1} Λ(n) (g(n) + n⁻¹ g(n⁻¹))`. -/
noncomputable def PrimePowerContribution (g : WeilTestFunction) : ℂ :=
  ∑' n : ℕ, primePowerTerm (⇑g) n

theorem primePowerTerm_mellinDual (f : ℝ → ℂ) (n : ℕ) :
    primePowerTerm (mellinDual f) n = primePowerTerm f n := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [primePowerTerm]
  · have hn' : (n : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
    simp only [primePowerTerm, mellinDual, inv_inv, Complex.ofReal_inv, Complex.ofReal_natCast]
    congr 1
    field_simp
    ring

/-- The prime-power side is a finite sum: `g` vanishes on `[M, ∞)` and on `(0, ε]`. -/
theorem primePowerTerm_eventually_zero (g : WeilTestFunction) :
    ∃ N : ℕ, ∀ n, N ≤ n → primePowerTerm (⇑g) n = 0 := by
  obtain ⟨ε, hε, hlb⟩ := g.exists_pos_le_of_mem_tsupport
  obtain ⟨M, hM⟩ := g.exists_le_of_mem_tsupport
  refine ⟨⌈max M ε⁻¹⌉₊ + 1, fun n hn => ?_⟩
  have hn' : max M ε⁻¹ < n := by
    have h1 := Nat.le_ceil (max M ε⁻¹)
    have h2 : ((⌈max M ε⁻¹⌉₊ + 1 : ℕ) : ℝ) ≤ n := by exact_mod_cast hn
    push_cast at h2
    linarith
  have hg1 : g (n : ℝ) = 0 := image_eq_zero_of_notMem_tsupport fun h => by
    linarith [hM _ h, le_max_left M ε⁻¹]
  have hinv : (n : ℝ)⁻¹ < ε := inv_lt_of_inv_lt₀ hε ((le_max_right M ε⁻¹).trans_lt hn')
  have hg2 : g (n : ℝ)⁻¹ = 0 := image_eq_zero_of_notMem_tsupport fun h => by
    linarith [hlb _ h]
  simp [primePowerTerm, hg1, hg2]

theorem summable_primePowerTerm (g : WeilTestFunction) :
    Summable fun n : ℕ => primePowerTerm (⇑g) n := by
  obtain ⟨N, hN⟩ := primePowerTerm_eventually_zero g
  exact summable_of_ne_finset_zero (s := range N) fun n hn =>
    hN n (by simpa using hn)

/-- Unconditionally, the prime-power contribution equals its truncation for large `N`. -/
theorem primePowerContribution_eq_truncation (g : WeilTestFunction) :
    ∃ N₀ : ℕ, ∀ N, N₀ ≤ N → PrimePowerContribution g = primePowerTruncation (⇑g) N := by
  obtain ⟨N₀, hN₀⟩ := primePowerTerm_eventually_zero g
  refine ⟨N₀, fun N hN => ?_⟩
  exact tsum_eq_sum fun n hn => hN₀ n (hN.trans (by simpa using hn))

theorem tendsto_primePowerTruncation (g : WeilTestFunction) :
    Tendsto (fun N : ℕ => primePowerTruncation (⇑g) N) atTop
      (𝓝 (PrimePowerContribution g)) := by
  obtain ⟨N₀, hN₀⟩ := primePowerContribution_eq_truncation g
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop N₀] with N hN
  exact hN₀ N hN

/-! ## Pole correction -/

/-- `ĝ(0) + ĝ(1)`: contribution of the pole of `ζ` at `1` and of the completed-zeta
pole at `0`. -/
noncomputable def PoleCorrection (g : WeilTestFunction) : ℂ :=
  testMellin g 0 + testMellin g 1

/-! ## Archimedean contribution -/

/-- `log 4π + γ`. -/
noncomputable def archimedeanConstant : ℝ :=
  Real.log (4 * Real.pi) + Real.eulerMascheroniConstant

/-- `(f(x) + x⁻¹ f(x⁻¹) − 2 x⁻¹ f(1)) / (x − x⁻¹)`. The numerator vanishes at `x = 1`. -/
noncomputable def archimedeanIntegrand (f : ℝ → ℂ) (x : ℝ) : ℂ :=
  (f x + ((x : ℂ))⁻¹ * f x⁻¹ - 2 * ((x : ℂ))⁻¹ * f 1) / ((x : ℂ) - ((x : ℂ))⁻¹)

theorem archimedeanIntegrand_mellinDual (f : ℝ → ℂ) {x : ℝ} (hx : x ≠ 0) :
    archimedeanIntegrand (mellinDual f) x = archimedeanIntegrand f x := by
  have hx' : (x : ℂ) ≠ 0 := by exact_mod_cast hx
  simp only [archimedeanIntegrand, mellinDual, inv_inv, Complex.ofReal_inv, inv_one,
    Complex.ofReal_one, one_mul]
  congr 1
  field_simp
  ring

theorem archimedeanIntegrand_numerator_one (f : ℝ → ℂ) :
    f 1 + ((1 : ℝ) : ℂ)⁻¹ * f (1 : ℝ)⁻¹ - 2 * ((1 : ℝ) : ℂ)⁻¹ * f 1 = 0 := by
  simp; ring

/-- **Open analytic condition.** Integrability of the Archimedean integrand on `(1, ∞)`.
Expected true for every Weil test function (removable singularity at `1`, `O(x⁻²)` at
`∞`), but **not proved** here. -/
def ArchimedeanIntegrable (g : WeilTestFunction) : Prop :=
  IntegrableOn (archimedeanIntegrand (⇑g)) (Ioi 1)

/-- `−(log 4π + γ) g(1) − ∫_1^∞ …`. Lean's Bochner integral is `0` off integrability, so
this is meaningful only under `ArchimedeanIntegrable g`. -/
noncomputable def ArchimedeanContribution (g : WeilTestFunction) : ℂ :=
  -(archimedeanConstant : ℂ) * g 1 - ∫ x in Ioi (1 : ℝ), archimedeanIntegrand (⇑g) x

/-- Truncation of the Archimedean integral to `[1, R]`. -/
noncomputable def archimedeanTruncation (g : WeilTestFunction) (R : ℝ) : ℂ :=
  -(archimedeanConstant : ℂ) * g 1 - ∫ x in (1 : ℝ)..R, archimedeanIntegrand (⇑g) x

theorem tendsto_archimedeanTruncation (g : WeilTestFunction) (h : ArchimedeanIntegrable g) :
    Tendsto (archimedeanTruncation g) atTop (𝓝 (ArchimedeanContribution g)) := by
  have hlim := intervalIntegral_tendsto_integral_Ioi (1 : ℝ) h tendsto_id
  exact tendsto_const_nhds.sub hlim

/-! ## Zero contribution -/

/-- `m_ρ ĝ(ρ)`. -/
noncomputable def zeroTerm (g : WeilTestFunction) (ρ : ℂ) : ℂ :=
  (zeroMultiplicity ρ : ℂ) * testMellin g ρ

/-- Symmetric truncation `∑_{|Im ρ| ≤ T} m_ρ ĝ(ρ)` (finite by
`nontrivialZerosAbsImBounded_finite`). -/
noncomputable def zeroContributionTruncation (g : WeilTestFunction) (T : ℝ) : ℂ :=
  ∑ ρ ∈ (nontrivialZerosAbsImBounded_finite T).toFinset, zeroTerm g ρ

/-- Multiplicity-weighted absolute convergence of `∑_ρ ĝ(ρ)`. -/
def ZeroContributionAbsConv (g : WeilTestFunction) : Prop :=
  Summable fun ρ : nontrivialZeroSet => (zeroMultiplicity ρ.val : ℝ) * ‖testMellin g ρ.val‖

/-- `∑_ρ m_ρ ĝ(ρ)` as an unordered sum; meaningful only under `ZeroContributionAbsConv`. -/
noncomputable def ZeroContribution (g : WeilTestFunction) : ℂ :=
  ∑' ρ : nontrivialZeroSet, zeroTerm g ρ.val

/-- Single-factor Mellin decay on any set with real parts in `[0,1]`. -/
theorem rapidDecayOn_testMellin (g : WeilTestFunction) (Z : Set ℂ)
    (hZ : ∀ ρ ∈ Z, ρ.re ∈ Icc (0 : ℝ) 1) (m : ℕ) :
    ∃ K : ℝ, 0 ≤ K ∧ RapidDecayOn Z (testMellin g) K m := by
  obtain ⟨C, hC, hb⟩ := exists_uniform_vertical_decay_bound g 0 1 m
  refine ⟨C * (2 ^ m * (2 * Real.pi) ^ m), by positivity, ?_⟩
  intro ρ hρ
  have hb1 := hb ρ.re (hZ ρ hρ) ρ.im
  rw [← (re_add_im ρ).symm] at hb1
  exact mellin_bound_rescale m (norm_nonneg _) hb1

/-- **Conditional theorem.** A counting bound gives absolute convergence of the zero side. -/
theorem zeroContributionAbsConv_of_countingBound (g : WeilTestFunction) {C : ℝ} {d : ℕ}
    (hC : 0 ≤ C) (hcount : NontrivialZeroCountingBound C d) : ZeroContributionAbsConv g := by
  obtain ⟨K, hK, hdecay⟩ :=
    rapidDecayOn_testMellin g nontrivialZeroSet nontrivialZeroSet_re_mem_Icc (d + 2)
  exact weightedSummable_of_countingBound_of_decay hC hK hcount hdecay

theorem summable_zeroTerm_of_absConv {g : WeilTestFunction} (h : ZeroContributionAbsConv g) :
    Summable fun ρ : nontrivialZeroSet => zeroTerm g ρ.val := by
  refine Summable.of_norm (h.congr fun ρ => ?_)
  simp [zeroTerm]

/-- **Conditional theorem.** Under absolute convergence, the symmetric truncations converge
to `ZeroContribution g` as `T → ∞`. -/
theorem tendsto_zeroContributionTruncation {g : WeilTestFunction}
    (h : ZeroContributionAbsConv g) :
    Tendsto (zeroContributionTruncation g) atTop (𝓝 (ZeroContribution g)) := by
  classical
  have hs := summable_zeroTerm_of_absConv h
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
  have hlim : Tendsto (fun T => ∑ ρ ∈ S T, zeroTerm g ρ.val) atTop (𝓝 (ZeroContribution g)) :=
    (hs.hasSum : Tendsto _ atTop _).comp (tendsto_atTop_finset_of_monotone hmono hcover)
  refine hlim.congr fun T => ?_
  exact Finset.sum_subtype_of_mem (fun ρ => zeroTerm g ρ)
    (fun ρ hρ => ((nontrivialZerosAbsImBounded_finite T).mem_toFinset.mp hρ).1)

/-! ## The explicit-formula candidate -/

/-- Right-hand side in Bombieri's normalisation. -/
noncomputable def explicitFormulaRHS (g : WeilTestFunction) : ℂ :=
  PoleCorrection g - PrimePowerContribution g + ArchimedeanContribution g

/-- **Classical explicit formula, as a statement. Not proved, not assumed.**
The symmetric zero truncations converge to the right-hand side, and the Archimedean
integral exists. -/
def ExplicitFormulaStatement (g : WeilTestFunction) : Prop :=
  ArchimedeanIntegrable g ∧
    Tendsto (zeroContributionTruncation g) atTop (𝓝 (explicitFormulaRHS g))

/-- **Conditional identification (not a proof of the formula).** Under a counting bound and
Archimedean integrability, `ExplicitFormulaStatement g` is equivalent to the unordered
identity `ZeroContribution g = explicitFormulaRHS g`. Neither side is proved. -/
theorem explicitFormulaStatement_iff_of_countingBound (g : WeilTestFunction) {C : ℝ} {d : ℕ}
    (hC : 0 ≤ C) (hcount : NontrivialZeroCountingBound C d) (hint : ArchimedeanIntegrable g) :
    ExplicitFormulaStatement g ↔ ZeroContribution g = explicitFormulaRHS g := by
  have hlim := tendsto_zeroContributionTruncation
    (zeroContributionAbsConv_of_countingBound g hC hcount)
  constructor
  · exact fun h => tendsto_nhds_unique hlim h.2
  · intro h
    exact ⟨hint, h ▸ hlim⟩

/-- **Conditional.** Riemann–von Mangoldt (hypothesis) makes the zero side absolutely
convergent; the explicit formula itself remains unproved. -/
theorem zeroContributionAbsConv_of_riemannVonMangoldt (h : RiemannVonMangoldtStatement)
    (g : WeilTestFunction) : ZeroContributionAbsConv g := by
  obtain ⟨C, hC, hcount⟩ := nontrivialZeroCountingBound_of_riemannVonMangoldt h
  exact zeroContributionAbsConv_of_countingBound g hC hcount

end ATNP
