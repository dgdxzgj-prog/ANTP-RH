module

public import ATNP.Weil.ZeroSymmetry
public import Mathlib.NumberTheory.ArithmeticFunction.VonMangoldt
public import Mathlib.NumberTheory.Harmonic.EulerMascheroni
public import Mathlib.MeasureTheory.Integral.IntegralEqImproper
public import Mathlib.Order.Filter.AtTopBot.Finset
public import Mathlib.Algebra.Order.Floor.Semiring
public import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
public import Mathlib.Analysis.Calculus.MeanValue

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
* Archimedean: `ArchimedeanContribution`, `archimedeanTruncation`.
  `archimedeanIntegrable` and `tendsto_archimedeanTruncation_unconditional` are proved
  **unconditionally** for every `WeilTestFunction` (Week 04).
* Pole: `PoleCorrection`. Invariance under `mellinDual` proved in `poleCorrection_mellinDual`.
* FE symmetry: `mellinDual`, `mellin_mellinDual`, plus prime-power, pole, and
  Archimedean integrand invariance.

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

/-- Mellin dual identity: the Mellin transform of `g♯(x) = x⁻¹ g(x⁻¹)` at `s` equals
the Mellin transform of `g` at `1 - s`. -/
theorem mellin_mellinDual (f : ℝ → ℂ) (s : ℂ) :
    mellin (mellinDual f) s = mellin f (1 - s) := by
  have h : mellin (mellinDual f) s = mellin (fun t => f t⁻¹) (s - 1) := by
    unfold mellin mellinDual
    refine setIntegral_congr_fun measurableSet_Ioi fun t ht => ?_
    have ht0 : (t : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (ne_of_gt ht)
    simp only [smul_eq_mul]
    rw [← mul_assoc, ← div_eq_mul_inv, Complex.cpow_sub (s - 1) 1 ht0, Complex.cpow_one]
  rw [h, mellin_comp_inv]
  congr 1
  ring

/-- For a Weil test function, `mellin (mellinDual ⇑g) s = testMellin g (1 - s)`. -/
theorem mellin_mellinDual_testFunction (g : WeilTestFunction) (s : ℂ) :
    mellin (mellinDual (⇑g)) s = testMellin g (1 - s) :=
  mellin_mellinDual (⇑g) s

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

/-- The pole correction `ĝ(0) + ĝ(1)` is invariant under `g ↦ g♯`. -/
theorem poleCorrection_mellinDual (g : WeilTestFunction) :
    mellin (mellinDual (⇑g)) 0 + mellin (mellinDual (⇑g)) 1 = PoleCorrection g := by
  rw [mellin_mellinDual_testFunction, mellin_mellinDual_testFunction]
  simp only [sub_zero, sub_self, PoleCorrection, add_comm]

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

/-- Integrability of the Archimedean integrand on `(1, ∞)`.
Proved unconditionally for every `WeilTestFunction` in `archimedeanIntegrable` below
(Month 03 · Week 04). -/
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

/-- Numerator of `archimedeanIntegrand (⇑g)`. -/
private noncomputable def archimedeanNumerator (g : WeilTestFunction) (x : ℝ) : ℂ :=
  g x + ((x : ℂ))⁻¹ * g x⁻¹ - 2 * ((x : ℂ))⁻¹ * g 1

private lemma contDiffAt_archimedeanNumerator (g : WeilTestFunction) {x : ℝ} (hx : x ≠ 0) :
    ContDiffAt ℝ 1 (archimedeanNumerator g) x := by
  unfold archimedeanNumerator
  have hg : ContDiff ℝ (⊤ : ℕ∞) (⇑g) := g.contDiff
  have h1 : ContDiffAt ℝ 1 (⇑g) x := (hg.of_le (by simp)).contDiffAt
  have hinv_r : ContDiffAt ℝ 1 (fun t : ℝ => t⁻¹) x := contDiffAt_inv ℝ hx
  have hinv_c : ContDiffAt ℝ 1 (fun t : ℝ => ((t : ℂ))⁻¹) x := by
    have hcomp : ContDiffAt ℝ 1 (fun t : ℝ => ((t⁻¹ : ℝ) : ℂ)) x :=
      (Complex.ofRealCLM.contDiff.contDiffAt (x := x⁻¹)).comp x hinv_r
    simpa [Complex.ofReal_inv] using hcomp
  have hg_inv : ContDiffAt ℝ 1 (fun t : ℝ => g t⁻¹) x :=
    ((hg.of_le (by simp)).contDiffAt (x := x⁻¹)).comp x hinv_r
  exact (h1.add (hinv_c.mul hg_inv)).sub ((contDiffAt_const.mul hinv_c).mul contDiffAt_const)

private lemma continuousOn_archimedeanIntegrand (g : WeilTestFunction) :
    ContinuousOn (archimedeanIntegrand (⇑g)) (Ioi 1) := by
  intro x hx
  have hx1 : (1 : ℝ) < x := hx
  have hx0 : x ≠ 0 := by linarith
  have hnum : ContinuousAt (archimedeanNumerator g) x :=
    (contDiffAt_archimedeanNumerator g hx0).continuousAt
  have hden_ne : (x : ℂ) - ((x : ℂ))⁻¹ ≠ 0 := by
    intro heq
    have h1 : (x : ℂ) = ((x : ℂ))⁻¹ := sub_eq_zero.mp heq
    have h2 : x = x⁻¹ := by exact_mod_cast h1
    have h3 : x * x = 1 := by
      calc x * x = x * x⁻¹ := by nth_rw 2 [h2]
        _ = 1 := mul_inv_cancel₀ hx0
    nlinarith
  have hden : ContinuousAt (fun t : ℝ => (t : ℂ) - ((t : ℂ))⁻¹) x :=
    Complex.continuous_ofReal.continuousAt.sub
      (Complex.continuous_ofReal.continuousAt.inv₀ (Complex.ofReal_ne_zero.mpr hx0))
  exact (hnum.div hden hden_ne).continuousWithinAt

/-- **Unconditional (Month 03 · Week 04 P0).** Every Weil test function satisfies
`ArchimedeanIntegrable g`: near `x = 1` the numerator vanishes to order 1 and is `C¹`
(so the quotient is bounded on `(1, M₀]`); for `x > M₀` outside the support of `g` and
`g ∘ inv`, the integrand is `O(x⁻²)`. -/
theorem archimedeanIntegrable (g : WeilTestFunction) : ArchimedeanIntegrable g := by
  obtain ⟨ε, hε, hlb⟩ := g.exists_pos_le_of_mem_tsupport
  obtain ⟨M, hM⟩ := g.exists_le_of_mem_tsupport
  set M₀ : ℝ := max (max M ε⁻¹) 2
  have hM₀_ge2 : 2 ≤ M₀ := le_max_right _ _
  have h1_lt_M₀ : (1 : ℝ) < M₀ := by linarith
  have hM₀_pos : 0 < M₀ := by linarith
  have hcont : ContinuousOn (archimedeanIntegrand (⇑g)) (Ioi 1) :=
    continuousOn_archimedeanIntegrand g
  -- Part 1: Integrable on `Ioc 1 M₀` via boundedness from MVT on `[1, M₀]`.
  have hdiff_on : ∀ x ∈ Icc (1 : ℝ) M₀, DifferentiableAt ℝ (archimedeanNumerator g) x := by
    intro x hx
    exact (contDiffAt_archimedeanNumerator g (by linarith [hx.1])).differentiableAt (by simp)
  have hderiv_cont : ContinuousOn (deriv (archimedeanNumerator g)) (Icc (1 : ℝ) M₀) := by
    have hcdOn : ContDiffOn ℝ 1 (archimedeanNumerator g) (Ioi (0 : ℝ)) := fun x hx =>
      (contDiffAt_archimedeanNumerator g (ne_of_gt hx)).contDiffWithinAt
    exact (hcdOn.continuousOn_deriv_of_isOpen isOpen_Ioi (by simp)).mono
      (fun x hx => mem_Ioi.mpr (by linarith [hx.1]))
  obtain ⟨K, hK⟩ := isCompact_Icc.exists_bound_of_continuousOn hderiv_cont
  have hK_nn : 0 ≤ K := le_trans (norm_nonneg _) (hK 1 ⟨le_rfl, h1_lt_M₀.le⟩)
  have hIoc : IntegrableOn (archimedeanIntegrand (⇑g)) (Ioc 1 M₀) := by
    have hmeas : AEStronglyMeasurable (archimedeanIntegrand (⇑g)) (volume.restrict (Ioc 1 M₀)) :=
      (hcont.mono Ioc_subset_Ioi_self).aestronglyMeasurable measurableSet_Ioc
    refine (integrableOn_const (C := K) (hs := measure_Ioc_lt_top.ne)).mono' hmeas ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioc] with x hx
    have hx1 : 1 < x := hx.1
    have hx0 : 0 < x := by linarith
    have hnum_le : ‖archimedeanNumerator g x‖ ≤ K * (x - 1) := by
      have hmvt := Convex.norm_image_sub_le_of_norm_deriv_le hdiff_on hK (convex_Icc 1 M₀)
        ⟨le_rfl, h1_lt_M₀.le⟩ ⟨hx1.le, hx.2⟩
      have h0 : archimedeanNumerator g 1 = 0 := archimedeanIntegrand_numerator_one (⇑g)
      rw [h0, sub_zero, Real.norm_eq_abs, abs_of_pos (sub_pos.mpr hx1)] at hmvt
      exact hmvt
    have hden_eq : (x : ℂ) - ((x : ℂ))⁻¹ = ((x - x⁻¹ : ℝ) : ℂ) := by push_cast; rfl
    have hden_ge : x - 1 ≤ x - x⁻¹ := by
      have : x⁻¹ < 1 := inv_lt_one_of_one_lt₀ hx1
      linarith
    have hden_pos : 0 < x - x⁻¹ := by linarith
    have hnorm : ‖archimedeanIntegrand (⇑g) x‖ = ‖archimedeanNumerator g x‖ / (x - x⁻¹) := by
      simp only [archimedeanIntegrand, archimedeanNumerator, norm_div, hden_eq,
        Complex.norm_real, Real.norm_eq_abs, abs_of_pos hden_pos]
    rw [hnorm, div_le_iff₀ hden_pos]
    exact hnum_le.trans (mul_le_mul_of_nonneg_left hden_ge hK_nn)
  -- Part 2: Integrable on `Ioi M₀` via `O(x⁻²)` decay outside support of `g` and `g ∘ inv`.
  have hIoi : IntegrableOn (archimedeanIntegrand (⇑g)) (Ioi M₀) := by
    have hmeas : AEStronglyMeasurable (archimedeanIntegrand (⇑g)) (volume.restrict (Ioi M₀)) :=
      (hcont.mono (Ioi_subset_Ioi h1_lt_M₀.le)).aestronglyMeasurable measurableSet_Ioi
    have hrpow : IntegrableOn (fun x : ℝ => (4 * ‖g 1‖) * x ^ (-2 : ℝ)) (Ioi M₀) :=
      (integrableOn_Ioi_rpow_of_lt (by norm_num : (-2 : ℝ) < -1) hM₀_pos).const_mul (4 * ‖g 1‖)
    refine hrpow.mono' hmeas ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    have hxM₀ : M₀ < x := hx
    have hx2 : 2 < x := lt_of_le_of_lt hM₀_ge2 hxM₀
    have hx0 : 0 < x := by linarith
    have hg1 : g x = 0 := image_eq_zero_of_notMem_tsupport fun hmem => by
      linarith [hM x hmem, (le_max_left M ε⁻¹).trans (le_max_left _ (2 : ℝ))]
    have hinv : x⁻¹ < ε := inv_lt_of_inv_lt₀ hε
      (lt_of_le_of_lt ((le_max_right M ε⁻¹).trans (le_max_left _ (2 : ℝ))) hxM₀)
    have hg2 : g x⁻¹ = 0 := image_eq_zero_of_notMem_tsupport fun hmem => by
      linarith [hlb x⁻¹ hmem]
    have hden_eq : (x : ℂ) - ((x : ℂ))⁻¹ = ((x - x⁻¹ : ℝ) : ℂ) := by push_cast; rfl
    have hden_pos : 0 < x - x⁻¹ := by
      have : x⁻¹ < 1 := inv_lt_one_of_one_lt₀ (by linarith)
      linarith
    have hsimp : archimedeanIntegrand (⇑g) x =
        (-2 * ((x : ℂ))⁻¹ * g 1) / ((x - x⁻¹ : ℝ) : ℂ) := by
      rw [archimedeanIntegrand, hg1, hg2, hden_eq]
      ring
    rw [hsimp, norm_div, norm_mul, norm_mul, norm_neg, norm_ofNat, norm_inv,
      Complex.norm_real, Complex.norm_real, Real.norm_eq_abs, Real.norm_eq_abs,
      abs_of_pos hx0, abs_of_pos hden_pos]
    have hprod : x * (x - x⁻¹) = x ^ 2 - 1 := by
      rw [mul_sub, mul_inv_cancel₀ hx0.ne', sq]
    have hsq_pos : 0 < x ^ 2 - 1 := by nlinarith
    have hsq_ge : x ^ 2 / 2 ≤ x ^ 2 - 1 := by nlinarith
    have hpow_eq : x ^ (-2 : ℝ) = (x ^ 2)⁻¹ := by
      rw [Real.rpow_neg hx0.le, Real.rpow_two]
    rw [hpow_eq, div_eq_mul_inv, mul_assoc (2 : ℝ), mul_comm x⁻¹ (‖g 1‖), ← mul_assoc,
      mul_assoc (2 * ‖g 1‖), ← mul_inv, hprod]
    calc 2 * ‖g 1‖ * (x ^ 2 - 1)⁻¹
        ≤ 2 * ‖g 1‖ * (x ^ 2 / 2)⁻¹ := by
          gcongr
      _ = 4 * ‖g 1‖ * (x ^ 2)⁻¹ := by
          rw [inv_div]; ring
  -- Combine `Ioi 1 = Ioc 1 M₀ ∪ Ioi M₀`.
  have hunion : Ioi (1 : ℝ) = Ioc 1 M₀ ∪ Ioi M₀ := (Ioc_union_Ioi_eq_Ioi h1_lt_M₀.le).symm
  rw [ArchimedeanIntegrable, hunion]
  exact hIoc.union hIoi

/-- Unconditional truncation convergence for the Archimedean contribution. -/
theorem tendsto_archimedeanTruncation_unconditional (g : WeilTestFunction) :
    Tendsto (archimedeanTruncation g) atTop (𝓝 (ArchimedeanContribution g)) :=
  tendsto_archimedeanTruncation g (archimedeanIntegrable g)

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
