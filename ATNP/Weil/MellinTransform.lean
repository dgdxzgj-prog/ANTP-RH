module

public import ATNP.Weil.TestFunctions
public import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
public import Mathlib.Analysis.Calculus.ContDiff.Basic
public import Mathlib.Analysis.Calculus.Deriv.Support
public import Mathlib.Analysis.Asymptotics.Lemmas
public import Mathlib.Analysis.MellinInversion
public import Mathlib.Analysis.Fourier.FourierTransformDeriv
public import Mathlib.Analysis.Calculus.IteratedDeriv.Lemmas
public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
public import Mathlib.MeasureTheory.Function.LocallyIntegrable
public import Mathlib.MeasureTheory.Function.JacobianOneDim

@[expose] public section

/-!
# Mellin transform of Weil test functions

`testMellin` is Mathlib's `mellin`, i.e. `∫_{t>0} t^(s-1) • g(t) dt`.
`MellinConvergent` is absolute integrability of that integrand on `Ioi 0`.

Every `WeilTestFunction` has compact support inside `(0, ∞)`, hence is bounded away from
`0`. On that support the map `t ↦ (t : ℂ)^(s-1)` is continuous, so the Mellin integrand
extends by zero to a continuous compactly supported function on `ℝ` and is therefore
integrable.

## Month 02 · Week 02–03 source map

| Topic | Theorems (this file) |
|---|---|
| Absolute convergence / linearity | `testMellinConvergent`, `testMellin_linear` |
| Entirety | `differentiable_testMellin`, `hasDerivAt_testMellin`, `entire_testMellin` |
| Log pullback | `mellinLogPullback`, `testMellin_eq_logIntegral` |
| Fixed-σ vertical decay | `testMellin_vertical_eq_fourier`, `exists_vertical_decay_bound` |
| Uniform strip decay | `exists_uniform_vertical_decay_bound` |

These results do not assert Weil positivity or RH. Fixed-σ decay is weaker than
uniform decay on a compact real-part interval; both are recorded explicitly.
-/

namespace ATNP

open Complex MeasureTheory Set Filter Asymptotics Real
open scoped Topology FourierTransform

/-- Lower bound for points of the topological support of a Weil test function.
Compact subsets of `(0, ∞)` stay a positive distance from `0`. -/
theorem WeilTestFunction.exists_pos_le_of_mem_tsupport (g : WeilTestFunction) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ x ∈ tsupport (⇑g), ε ≤ x := by
  by_cases hne : (tsupport (⇑g)).Nonempty
  · obtain ⟨x, hx, hmin⟩ :=
      g.hasCompactSupport.exists_isMinOn hne continuous_id.continuousOn
    refine ⟨x, ?_, fun y hy => hmin hy⟩
    exact (mem_Ioi.mp ((g.tsupport_subset_positiveRay hx)))
  · refine ⟨1, by norm_num, ?_⟩
    intro x hx
    exact (hne ⟨x, hx⟩).elim

/-- The Mellin integrand as a total function on `ℝ`.
Wherever `g` vanishes, the product is zero even if the complex power is wild. -/
noncomputable def mellinIntegrand (g : ℝ → ℂ) (s : ℂ) (t : ℝ) : ℂ :=
  (t : ℂ) ^ (s - 1) * g t

theorem mellinIntegrand_eq_smul (g : ℝ → ℂ) (s : ℂ) (t : ℝ) :
    mellinIntegrand g s t = (t : ℂ) ^ (s - 1) • g t := by
  simp [mellinIntegrand, smul_eq_mul]

theorem mellinIntegrand_eq_zero_of_eq_zero {g : ℝ → ℂ} {s : ℂ} {t : ℝ}
    (hg : g t = 0) : mellinIntegrand g s t = 0 := by
  simp [mellinIntegrand, hg]

/-- If `g` vanishes on `(-∞, ε]` with `ε > 0`, the Mellin integrand is continuous on `ℝ`. -/
theorem continuous_mellinIntegrand_of_vanishes_below {g : ℝ → ℂ} {s : ℂ} {ε : ℝ}
    (hε : 0 < ε) (hg_cont : Continuous g)
    (hg_below : ∀ t ≤ ε, g t = 0) : Continuous (mellinIntegrand g s) := by
  refine continuous_iff_continuousAt.2 fun x => ?_
  by_cases hx : x < ε
  · have hnhds : ∀ᶠ t in 𝓝 x, t < ε := Iio_mem_nhds hx
    refine ContinuousAt.congr
      (continuousAt_const : ContinuousAt (fun _ : ℝ => (0 : ℂ)) x) ?_
    filter_upwards [hnhds] with t ht
    exact (by
      simp [mellinIntegrand, hg_below t ht.le] : (0 : ℂ) = mellinIntegrand g s t)
  · have hxε : ε ≤ x := not_lt.mp hx
    have hx0 : x ≠ 0 := (hε.trans_le hxε).ne'
    have hpow : ContinuousAt (fun t : ℝ => (t : ℂ) ^ (s - 1)) x :=
      continuousAt_ofReal_cpow_const x (s - 1) (Or.inr hx0)
    exact (hpow.mul hg_cont.continuousAt)

theorem hasCompactSupport_mellinIntegrand {g : ℝ → ℂ} {s : ℂ}
    (hg : HasCompactSupport g) : HasCompactSupport (mellinIntegrand g s) := by
  have : mellinIntegrand g s = (fun t : ℝ => (t : ℂ) ^ (s - 1)) * g := by
    ext t; rfl
  rw [this]
  exact hg.mul_left

/-- Vanishing of a Weil test function on `(-∞, ε]`. -/
theorem WeilTestFunction.eq_zero_of_le_of_tsupport_lb (g : WeilTestFunction) {ε : ℝ}
    (hε : 0 < ε) (hlb : ∀ x ∈ tsupport (⇑g), ε ≤ x) {t : ℝ} (ht : t ≤ ε / 2) :
    g t = 0 := by
  refine image_eq_zero_of_notMem_tsupport ?_
  intro hmem
  have : ε ≤ t := hlb t hmem
  linarith

/-- Every Weil test function has absolutely convergent Mellin transform at every `s : ℂ`.

This is integrability of `t ↦ t^(s-1) • g(t)` on `(0, ∞)`. It is not holomorphy in `s`. -/
theorem WeilTestFunction.testMellinConvergent (g : WeilTestFunction) (s : ℂ) :
    testMellinConvergent g s := by
  obtain ⟨ε, hε, hlb⟩ := g.exists_pos_le_of_mem_tsupport
  let ε' := ε / 2
  have hε' : 0 < ε' := half_pos hε
  have hbelow : ∀ t ≤ ε', g t = 0 := fun t ht =>
    g.eq_zero_of_le_of_tsupport_lb hε hlb ht
  have hcont : Continuous (mellinIntegrand (⇑g) s) :=
    continuous_mellinIntegrand_of_vanishes_below hε' g.continuous hbelow
  have hsupp : HasCompactSupport (mellinIntegrand (⇑g) s) :=
    hasCompactSupport_mellinIntegrand g.hasCompactSupport
  have hint : Integrable (mellinIntegrand (⇑g) s) :=
    hcont.integrable_of_hasCompactSupport hsupp
  refine (hint.integrableOn (s := Ioi 0)).congr_fun ?_ measurableSet_Ioi
  intro t ht
  exact (mellinIntegrand_eq_smul (⇑g) s t).symm

/-- Absolute Mellin convergence for the explicit nonzero test function (Week 02 P0). -/
theorem testMellinConvergent_nonzeroWeilTestFunction (s : ℂ) :
    testMellinConvergent nonzeroWeilTestFunction s :=
  nonzeroWeilTestFunction.testMellinConvergent s

theorem testMellin_eq (g : WeilTestFunction) (s : ℂ) :
    testMellin g s = mellin (fun x => g x) s :=
  rfl

/-- Linearity in the test function for fixed `s` (Week 02 P1). -/
theorem testMellin_add (g h : WeilTestFunction) (s : ℂ) :
    testMellin (g + h) s = testMellin g s + testMellin h s := by
  have hg := g.testMellinConvergent s
  have hh := h.testMellinConvergent s
  simp only [testMellin, mellin]
  have hinterg : IntegrableOn (fun t : ℝ => (t : ℂ) ^ (s - 1) • g t) (Ioi 0) := hg
  have hinterh : IntegrableOn (fun t : ℝ => (t : ℂ) ^ (s - 1) • h t) (Ioi 0) := hh
  calc
    ∫ t in Ioi (0 : ℝ), (t : ℂ) ^ (s - 1) • (g + h) t
        = ∫ t in Ioi (0 : ℝ), (t : ℂ) ^ (s - 1) • g t + (t : ℂ) ^ (s - 1) • h t := by
          congr 1
          funext t
          change (t : ℂ) ^ (s - 1) • (g t + h t) = _
          simp only [smul_eq_mul, mul_add]
    _ = (∫ t in Ioi (0 : ℝ), (t : ℂ) ^ (s - 1) • g t) +
          ∫ t in Ioi (0 : ℝ), (t : ℂ) ^ (s - 1) • h t :=
        integral_add hinterg hinterh

theorem testMellin_smul (c : ℂ) (g : WeilTestFunction) (s : ℂ) :
    testMellin (c • g) s = c * testMellin g s := by
  simpa [testMellin, smul_eq_mul] using mellin_const_smul (fun t => g t) s c

theorem testMellin_linear (a b : ℂ) (g h : WeilTestFunction) (s : ℂ) :
    testMellin (a • g + b • h) s = a * testMellin g s + b * testMellin h s := by
  rw [testMellin_add, testMellin_smul, testMellin_smul]

/-! ## Entirety and log-coordinate pullback (Month 02 · Week 03 P0-1) -/

/-! ## Entirety and log-coordinate pullback (Month 02 · Week 03 P0-1) -/

theorem WeilTestFunction.exists_le_of_mem_tsupport (g : WeilTestFunction) :
    ∃ M : ℝ, ∀ x ∈ tsupport (⇑g), x ≤ M := by
  by_cases hne : (tsupport (⇑g)).Nonempty
  · obtain ⟨x, hx, hmax⟩ :=
      g.hasCompactSupport.exists_isMaxOn hne continuous_id.continuousOn
    exact ⟨x, fun y hy => hmax hy⟩
  · exact ⟨0, fun x hx => (hne ⟨x, hx⟩).elim⟩

theorem WeilTestFunction.eventuallyEq_zero_atTop (g : WeilTestFunction) :
    (⇑g : ℝ → ℂ) =ᶠ[atTop] 0 := by
  obtain ⟨M, hM⟩ := g.exists_le_of_mem_tsupport
  filter_upwards [eventually_gt_atTop (max M 1)] with t ht
  refine image_eq_zero_of_notMem_tsupport ?_
  intro hmem
  linarith [hM t hmem, (le_max_left M (1 : ℝ)).trans_lt ht]

theorem WeilTestFunction.eventuallyEq_zero_nhdsWithin_zero (g : WeilTestFunction) :
    (⇑g : ℝ → ℂ) =ᶠ[nhdsWithin (0 : ℝ) (Ioi 0)] 0 := by
  obtain ⟨ε, hε, hlb⟩ := g.exists_pos_le_of_mem_tsupport
  have hmem : ∀ᶠ t in nhdsWithin (0 : ℝ) (Ioi 0), t < ε :=
    eventually_nhdsWithin_of_eventually_nhds (eventually_lt_nhds hε)
  filter_upwards [hmem, self_mem_nhdsWithin] with t ht _ht0
  refine image_eq_zero_of_notMem_tsupport ?_
  intro hts
  linarith [hlb t hts]

theorem WeilTestFunction.isBigO_rpow_atTop (g : WeilTestFunction) (a : ℝ) :
    (⇑g : ℝ → ℂ) =O[atTop] (fun t : ℝ => t ^ (-a)) :=
  g.eventuallyEq_zero_atTop.trans_isBigO (isBigO_zero _ _)

theorem WeilTestFunction.isBigO_rpow_nhdsWithin_zero (g : WeilTestFunction) (b : ℝ) :
    (⇑g : ℝ → ℂ) =O[nhdsWithin (0 : ℝ) (Ioi 0)] (fun t : ℝ => t ^ (-b)) :=
  g.eventuallyEq_zero_nhdsWithin_zero.trans_isBigO (isBigO_zero _ _)

theorem WeilTestFunction.locallyIntegrableOn_Ioi (g : WeilTestFunction) :
    LocallyIntegrableOn (⇑g) (Ioi 0) :=
  g.continuous.locallyIntegrable.locallyIntegrableOn _

theorem WeilTestFunction.differentiable_testMellin (g : WeilTestFunction) :
    Differentiable ℂ (testMellin g) := by
  intro s
  refine mellin_differentiableAt_of_isBigO_rpow
    (a := s.re + 1) (b := s.re - 1)
    g.locallyIntegrableOn_Ioi
    (g.isBigO_rpow_atTop (s.re + 1))
    (by linarith)
    (g.isBigO_rpow_nhdsWithin_zero (s.re - 1))
    (by linarith)

theorem WeilTestFunction.hasDerivAt_testMellin (g : WeilTestFunction) (s : ℂ) :
    HasDerivAt (testMellin g) (mellin (fun t => Real.log t • g t) s) s :=
  (mellin_hasDerivAt_of_isBigO_rpow
    (a := s.re + 1) (b := s.re - 1)
    g.locallyIntegrableOn_Ioi
    (g.isBigO_rpow_atTop (s.re + 1))
    (by linarith)
    (g.isBigO_rpow_nhdsWithin_zero (s.re - 1))
    (by linarith)).2

theorem entire_testMellin (g : WeilTestFunction) :
    Differentiable ℂ (testMellin g) :=
  g.differentiable_testMellin

theorem differentiable_testMellin_nonzeroWeilTestFunction :
    Differentiable ℂ (testMellin nonzeroWeilTestFunction) :=
  entire_testMellin _

abbrev weilContDiffOrder : WithTop ℕ∞ := ↑(⊤ : ℕ∞)

noncomputable def mellinLogPullback (g : WeilTestFunction) (u : ℝ) : ℂ :=
  g (Real.exp u)

theorem mellinLogPullback_contDiff (g : WeilTestFunction) :
    ContDiff ℝ weilContDiffOrder (mellinLogPullback g) := by
  change ContDiff ℝ weilContDiffOrder (⇑g ∘ Real.exp)
  exact g.contDiff.comp Real.contDiff_exp

theorem mellinLogPullback_hasCompactSupport (g : WeilTestFunction) :
    HasCompactSupport (mellinLogPullback g) := by
  have hpos : tsupport (⇑g) ⊆ Ioi 0 := g.tsupport_subset_positiveRay
  have hclog : ContinuousOn Real.log (tsupport (⇑g)) :=
    continuousOn_log.mono fun x hx => ne_of_gt (mem_Ioi.mp (hpos hx))
  have hK : IsCompact (Real.log '' tsupport (⇑g)) :=
    g.hasCompactSupport.image_of_continuousOn hclog
  refine HasCompactSupport.intro hK ?_
  intro u hu
  change g (Real.exp u) = 0
  refine image_eq_zero_of_notMem_tsupport ?_
  intro hmem
  exact hu ⟨Real.exp u, hmem, Real.log_exp u⟩

private theorem rexp_pos_deriv (x : ℝ) (_ : x ∈ (univ : Set ℝ)) :
    HasDerivWithinAt Real.exp (Real.exp x) univ x :=
  (Real.hasDerivAt_exp x).hasDerivWithinAt

private theorem rexp_image_univ : Real.exp '' (univ : Set ℝ) = Ioi 0 := by
  rw [image_univ, Real.range_exp]

private theorem rexp_injOn_univ : (univ : Set ℝ).InjOn Real.exp :=
  Real.exp_injective.injOn

theorem testMellin_eq_logIntegral (g : WeilTestFunction) (s : ℂ) :
    testMellin g s = ∫ u : ℝ, cexp (s * u) • mellinLogPullback g u := by
  simp only [testMellin, mellin, mellinLogPullback]
  rw [← rexp_image_univ,
    integral_image_eq_integral_abs_deriv_smul (F := ℂ)
      MeasurableSet.univ rexp_pos_deriv rexp_injOn_univ
      (fun t : ℝ => (t : ℂ) ^ (s - 1) • g t),
    Measure.restrict_univ]
  refine integral_congr_ae (Eventually.of_forall fun u => ?_)
  have hpos : 0 < Real.exp u := Real.exp_pos u
  have hx0 : (Real.exp u : ℂ) ≠ 0 := ofReal_ne_zero.mpr hpos.ne'
  simp only [Real.abs_exp, smul_eq_mul]
  have hpow :
      (Real.exp u : ℂ) ^ (s - 1) * (Real.exp u : ℂ) = (Real.exp u : ℂ) ^ s := by
    calc
      (Real.exp u : ℂ) ^ (s - 1) * (Real.exp u : ℂ)
          = (Real.exp u : ℂ) ^ (s - 1) * (Real.exp u : ℂ) ^ (1 : ℂ) := by
            simp [cpow_one]
      _ = (Real.exp u : ℂ) ^ ((s - 1) + 1) := (cpow_add _ _ hx0).symm
      _ = (Real.exp u : ℂ) ^ s := by ring_nf
  calc
    Real.exp u * ((Real.exp u : ℂ) ^ (s - 1) * g (Real.exp u))
        = ((Real.exp u : ℂ) ^ (s - 1) * Real.exp u) * g (Real.exp u) := by ring
    _ = (Real.exp u : ℂ) ^ s * g (Real.exp u) := by rw [hpow]
    _ = cexp (Complex.log (Real.exp u) * s) * g (Real.exp u) := by
          rw [cpow_def_of_ne_zero hx0]
    _ = cexp ((Real.log (Real.exp u) : ℂ) * s) * g (Real.exp u) := by
          rw [← Complex.ofReal_log hpos.le]
    _ = cexp ((u : ℂ) * s) * g (Real.exp u) := by
          simp [Real.log_exp]
    _ = cexp (s * u) * g (Real.exp u) := by
          rw [mul_comm (u : ℂ) s]

/-! ## Vertical rapid decay (Month 02 · Week 03 P0-2) -/

noncomputable def mellinFourierKernel (g : WeilTestFunction) (σ : ℝ) : ℝ → ℂ :=
  fun u => Real.exp (-σ * u) • g (Real.exp (-u))

theorem mellinFourierKernel_hasCompactSupport (g : WeilTestFunction) (σ : ℝ) :
    HasCompactSupport (mellinFourierKernel g σ) := by
  have hbase : HasCompactSupport (fun u : ℝ => g (Real.exp (-u))) := by
    have hK : IsCompact ((fun u : ℝ => -u) '' tsupport (mellinLogPullback g)) :=
      (mellinLogPullback_hasCompactSupport g).image continuous_neg
    refine HasCompactSupport.intro hK ?_
    intro u hu
    have : mellinLogPullback g (-u) = 0 := by
      refine image_eq_zero_of_notMem_tsupport ?_
      intro hmem
      exact hu ⟨-u, hmem, by simp⟩
    simpa [mellinLogPullback] using this
  have heq : mellinFourierKernel g σ =
      (fun u : ℝ => (Real.exp (-σ * u) : ℂ)) * fun u => g (Real.exp (-u)) := by
    ext u; rfl
  rw [heq]
  exact hbase.mul_left

theorem contDiff_rexp_neg_mul (σ : ℝ) :
    ContDiff ℝ weilContDiffOrder (fun u : ℝ => Real.exp (-σ * u)) :=
  Real.contDiff_exp.comp <|
    ContDiff.const_smul (-σ)
      (contDiff_id : ContDiff ℝ weilContDiffOrder (id : ℝ → ℝ))

theorem contDiff_ofReal_rexp_neg_mul (σ : ℝ) :
    ContDiff ℝ weilContDiffOrder (fun u : ℝ => (Real.exp (-σ * u) : ℂ)) :=
  Complex.ofRealCLM.contDiff.comp (contDiff_rexp_neg_mul σ)

theorem mellinFourierKernel_contDiff (g : WeilTestFunction) (σ : ℝ) :
    ContDiff ℝ weilContDiffOrder (mellinFourierKernel g σ) := by
  have hg : ContDiff ℝ weilContDiffOrder (fun u : ℝ => g (Real.exp (-u))) :=
    g.contDiff.comp (Real.contDiff_exp.comp contDiff_neg)
  exact (contDiff_ofReal_rexp_neg_mul σ).smul hg

theorem hasCompactSupport_iteratedDeriv_real {f : ℝ → ℂ}
    (hf : HasCompactSupport f) (n : ℕ) :
    HasCompactSupport (iteratedDeriv n f) := by
  induction n with
  | zero => simpa [iteratedDeriv_zero] using hf
  | succ n ih => simpa [iteratedDeriv_succ] using ih.deriv

private theorem le_weilContDiffOrder (n : ℕ) :
    (n : WithTop ℕ∞) ≤ weilContDiffOrder := by
  change (n : WithTop ℕ∞) ≤ ↑(⊤ : ℕ∞)
  exact_mod_cast (le_top : (n : ℕ∞) ≤ ⊤)

theorem integrable_iteratedDeriv_mellinFourierKernel
    (g : WeilTestFunction) (σ : ℝ) (n : ℕ) :
    Integrable (iteratedDeriv n (mellinFourierKernel g σ)) := by
  have hn : ContDiff ℝ n (mellinFourierKernel g σ) :=
    (mellinFourierKernel_contDiff g σ).of_le (le_weilContDiffOrder n)
  have hcont : Continuous (iteratedDeriv n (mellinFourierKernel g σ)) :=
    hn.continuous_iteratedDeriv n (by exact_mod_cast le_rfl)
  exact hcont.integrable_of_hasCompactSupport
    (hasCompactSupport_iteratedDeriv_real
      (mellinFourierKernel_hasCompactSupport g σ) n)

theorem testMellin_vertical_eq_fourier (g : WeilTestFunction) (σ t : ℝ) :
    testMellin g (σ + t * I) =
      𝓕 (mellinFourierKernel g σ) (t / (2 * π)) := by
  have h := mellin_eq_fourier (fun x : ℝ => (g : ℝ → ℂ) x) (s := (σ : ℂ) + t * I)
  simp only [testMellin, add_re, ofReal_re, mul_re, I_re, ofReal_im, I_im, mul_zero,
    sub_zero, add_zero, add_im, mul_im, mul_one, zero_add] at h ⊢
  exact h

theorem exists_vertical_decay_bound (g : WeilTestFunction) (σ : ℝ) (n : ℕ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ t : ℝ,
      ‖testMellin g (σ + t * I)‖ ≤ C * (1 + |t / (2 * π)| ^ n)⁻¹ := by
  set φ := mellinFourierKernel g σ
  have hφ : ContDiff ℝ n φ :=
    (mellinFourierKernel_contDiff g σ).of_le (le_weilContDiffOrder n)
  have hint : ∀ k ≤ n, Integrable (iteratedDeriv k φ) := fun k _ =>
    integrable_iteratedDeriv_mellinFourierKernel g σ k
  refine
    ⟨(∫ v, ‖φ v‖) + ((2 * π) ^ n)⁻¹ * ∫ v, ‖iteratedDeriv n φ v‖, by positivity, fun t => ?_⟩
  have hEq := testMellin_vertical_eq_fourier g σ t
  have bound := Real.one_add_pow_mul_norm_fourier_le hφ hint (t / (2 * π))
  have hpos : 0 < 1 + |t / (2 * π)| ^ n := by positivity
  rw [hEq]
  refine (le_mul_inv_iff₀ hpos).2 ?_
  simpa [φ, mul_comm] using bound

/-! ## Uniform vertical decay on a compact real-part interval -/

/-- Base factor `u ↦ g(e^{-u})`; topological support independent of the real part `σ`. -/
noncomputable def mellinFourierBase (g : WeilTestFunction) : ℝ → ℂ :=
  fun u => g (Real.exp (-u))

theorem mellinFourierKernel_eq_mul (g : WeilTestFunction) (σ : ℝ) :
    mellinFourierKernel g σ =
      (fun u => Complex.ofReal (Real.exp (-σ * u))) * mellinFourierBase g := by
  ext u
  change (Real.exp (-σ * u) : ℂ) * g (Real.exp (-u)) =
    Complex.ofReal (Real.exp (-σ * u)) * mellinFourierBase g u
  rfl

theorem mellinFourierBase_hasCompactSupport (g : WeilTestFunction) :
    HasCompactSupport (mellinFourierBase g) := by
  have h := mellinFourierKernel_hasCompactSupport g 0
  have heq : mellinFourierKernel g 0 = mellinFourierBase g := by
    ext u
    simp [mellinFourierKernel, mellinFourierBase, Real.exp_zero]
  simpa [heq] using h

theorem mellinFourierBase_contDiff (g : WeilTestFunction) :
    ContDiff ℝ weilContDiffOrder (mellinFourierBase g) := by
  change ContDiff ℝ weilContDiffOrder (⇑g ∘ fun u : ℝ => Real.exp (-u))
  exact g.contDiff.comp (Real.contDiff_exp.comp contDiff_neg)

/-- On a compact real-part interval the exponential weight is maximized at an endpoint. -/
theorem rexp_neg_mul_le_endpoint_max {σ_lo σ_hi σ u : ℝ} (hσ : σ ∈ Icc σ_lo σ_hi) :
    Real.exp (-σ * u) ≤ max (Real.exp (-σ_lo * u)) (Real.exp (-σ_hi * u)) := by
  have hmono := Real.exp_monotone
  rcases le_total u 0 with hu | hu
  · -- u ≤ 0 ⇒ weight decreases as σ decreases; max at σ_hi
    have hσu : -σ * u ≤ -σ_hi * u := by nlinarith [hσ.2, hu]
    exact (hmono hσu).trans (le_max_right _ _)
  · -- u ≥ 0 ⇒ weight decreases as σ increases; max at σ_lo
    have hσu : -σ * u ≤ -σ_lo * u := by nlinarith [hσ.1, hu]
    exact (hmono hσu).trans (le_max_left _ _)

private theorem iteratedDeriv_ofReal_exp_neg_mul (σ : ℝ) (k : ℕ) (x : ℝ) :
    iteratedDeriv (𝕜 := ℝ) (F := ℂ) k
        (fun t : ℝ => Complex.ofReal (Real.exp (-σ * t))) x =
      Complex.ofReal ((-σ) ^ k * Real.exp (-σ * x)) := by
  induction k generalizing x with
  | zero =>
      simp [iteratedDeriv_zero]
  | succ k ih =>
      rw [iteratedDeriv_succ]
      have hderiv_eq :
          deriv (𝕜 := ℝ)
              (iteratedDeriv (𝕜 := ℝ) (F := ℂ) k
                (fun t => Complex.ofReal (Real.exp (-σ * t)))) x =
            deriv (𝕜 := ℝ)
              (fun t => Complex.ofReal ((-σ) ^ k * Real.exp (-σ * t))) x :=
        EventuallyEq.deriv_eq (Eventually.of_forall fun t => ih t)
      rw [hderiv_eq]
      have hmul : HasDerivAt (fun t : ℝ => (-σ) * t) (-σ) x := by
        convert (hasDerivAt_id x).const_mul (-σ) using 1
        · ext; rfl
        · ring
      have hexp : HasDerivAt (fun t : ℝ => Real.exp (-σ * t))
          ((-σ) * Real.exp (-σ * x)) x := by
        have h := (Real.hasDerivAt_exp ((-σ) * x)).comp x hmul
        convert h using 1
        · ext t; simp [Function.comp_apply]
        · ring
      have hreal : HasDerivAt (fun t : ℝ => (-σ) ^ k * Real.exp (-σ * t))
          ((-σ) ^ (k + 1) * Real.exp (-σ * x)) x := by
        convert hexp.const_mul ((-σ) ^ k) using 1
        ring
      exact (Complex.ofRealCLM.hasFDerivAt.comp_hasDerivAt x hreal).deriv

private theorem abs_mem_Icc_le_max_abs {σ_lo σ_hi σ : ℝ} (hσ : σ ∈ Icc σ_lo σ_hi) :
    |σ| ≤ max |σ_lo| |σ_hi| :=
  abs_le_max_abs_abs hσ.1 hσ.2

private theorem norm_iteratedDeriv_mellinFourierKernel_le
    (g : WeilTestFunction) {σ_lo σ_hi σ : ℝ} (hσ : σ ∈ Icc σ_lo σ_hi) (n : ℕ) (u : ℝ) :
    ‖iteratedDeriv (𝕜 := ℝ) (F := ℂ) n (mellinFourierKernel g σ) u‖ ≤
      ∑ i ∈ Finset.range (n + 1),
        (n.choose i : ℝ) * (max |σ_lo| |σ_hi|) ^ i *
          max (Real.exp (-σ_lo * u)) (Real.exp (-σ_hi * u)) *
            ‖iteratedDeriv (𝕜 := ℝ) (F := ℂ) (n - i) (mellinFourierBase g) u‖ := by
  set f : ℝ → ℂ := fun t => Complex.ofReal (Real.exp (-σ * t))
  set ψ := mellinFourierBase g
  have hf : ContDiff ℝ n f :=
    (contDiff_ofReal_rexp_neg_mul σ).of_le (le_weilContDiffOrder n)
  have hψ : ContDiff ℝ n ψ :=
    (mellinFourierBase_contDiff g).of_le (le_weilContDiffOrder n)
  have hprod :
      iteratedDeriv (𝕜 := ℝ) (F := ℂ) n (mellinFourierKernel g σ) u =
        ∑ i ∈ Finset.range (n + 1),
          (n.choose i : ℂ) *
            iteratedDeriv (𝕜 := ℝ) (F := ℂ) i f u *
              iteratedDeriv (𝕜 := ℝ) (F := ℂ) (n - i) ψ u := by
    rw [mellinFourierKernel_eq_mul g σ]
    exact iteratedDeriv_mul (x := u) hf.contDiffAt hψ.contDiffAt
  have hσabs := abs_mem_Icc_le_max_abs hσ
  have hterm (i : ℕ) :
      ‖(n.choose i : ℂ) *
          iteratedDeriv (𝕜 := ℝ) (F := ℂ) i f u *
            iteratedDeriv (𝕜 := ℝ) (F := ℂ) (n - i) ψ u‖ ≤
        (n.choose i : ℝ) * (max |σ_lo| |σ_hi|) ^ i *
          max (Real.exp (-σ_lo * u)) (Real.exp (-σ_hi * u)) *
            ‖iteratedDeriv (𝕜 := ℝ) (F := ℂ) (n - i) ψ u‖ := by
    have hnorm_f :
        ‖iteratedDeriv (𝕜 := ℝ) (F := ℂ) i f u‖ = |σ| ^ i * Real.exp (-σ * u) := by
      simp only [f, iteratedDeriv_ofReal_exp_neg_mul, Complex.norm_real, Real.norm_eq_abs,
        abs_mul, abs_pow, abs_neg, Real.abs_exp]
    have hnorm_prod :
        ‖(n.choose i : ℂ) *
            iteratedDeriv (𝕜 := ℝ) (F := ℂ) i f u *
              iteratedDeriv (𝕜 := ℝ) (F := ℂ) (n - i) ψ u‖ =
          (n.choose i : ℝ) * (‖iteratedDeriv (𝕜 := ℝ) (F := ℂ) i f u‖ *
            ‖iteratedDeriv (𝕜 := ℝ) (F := ℂ) (n - i) ψ u‖) := by
      rw [norm_mul, norm_mul, Complex.norm_natCast, mul_assoc]
    rw [hnorm_prod, hnorm_f, ← mul_assoc]
    refine mul_le_mul_of_nonneg_right ?_ (norm_nonneg _)
    rw [mul_assoc]
    refine mul_le_mul_of_nonneg_left ?_ (Nat.cast_nonneg _)
    exact mul_le_mul
      (pow_le_pow_left₀ (abs_nonneg _) hσabs i)
      (rexp_neg_mul_le_endpoint_max hσ)
      (Real.exp_nonneg _)
      (by positivity)
  calc
    ‖iteratedDeriv (𝕜 := ℝ) (F := ℂ) n (mellinFourierKernel g σ) u‖
        = ‖∑ i ∈ Finset.range (n + 1),
            (n.choose i : ℂ) *
              iteratedDeriv (𝕜 := ℝ) (F := ℂ) i f u *
                iteratedDeriv (𝕜 := ℝ) (F := ℂ) (n - i) ψ u‖ := by rw [hprod]
    _ ≤ ∑ i ∈ Finset.range (n + 1),
          ‖(n.choose i : ℂ) *
              iteratedDeriv (𝕜 := ℝ) (F := ℂ) i f u *
                iteratedDeriv (𝕜 := ℝ) (F := ℂ) (n - i) ψ u‖ :=
        norm_sum_le _ _
    _ ≤ _ := Finset.sum_le_sum fun i _ => hterm i

/-- Pointwise Leibniz majorant used in the uniform decay constant. -/
noncomputable def uniformDerivMajorant
    (g : WeilTestFunction) (σ_lo σ_hi : ℝ) (n : ℕ) (u : ℝ) : ℝ :=
  ∑ i ∈ Finset.range (n + 1),
    (n.choose i : ℝ) * (max |σ_lo| |σ_hi|) ^ i *
      max (Real.exp (-σ_lo * u)) (Real.exp (-σ_hi * u)) *
        ‖iteratedDeriv (𝕜 := ℝ) (F := ℂ) (n - i) (mellinFourierBase g) u‖

/-- Explicit uniform majorant for the Fourier decay constant on `Icc σ_lo σ_hi`. -/
noncomputable def uniformVerticalDecayConstant
    (g : WeilTestFunction) (σ_lo σ_hi : ℝ) (n : ℕ) : ℝ :=
  (∫ u, max (Real.exp (-σ_lo * u)) (Real.exp (-σ_hi * u)) * ‖mellinFourierBase g u‖) +
    ((2 * π) ^ n)⁻¹ * ∫ u, uniformDerivMajorant g σ_lo σ_hi n u

private theorem continuous_uniform_weight (σ_lo σ_hi : ℝ) :
    Continuous fun u : ℝ => max (Real.exp (-σ_lo * u)) (Real.exp (-σ_hi * u)) :=
  (Real.continuous_exp.comp (continuous_const.mul continuous_id)).max
    (Real.continuous_exp.comp (continuous_const.mul continuous_id))

private theorem integrable_uniform_weight_mul_iteratedDeriv
    (g : WeilTestFunction) (σ_lo σ_hi : ℝ) (k : ℕ) :
    Integrable fun u : ℝ =>
      max (Real.exp (-σ_lo * u)) (Real.exp (-σ_hi * u)) *
        ‖iteratedDeriv (𝕜 := ℝ) (F := ℂ) k (mellinFourierBase g) u‖ := by
  have hsupp :
      HasCompactSupport
        (iteratedDeriv (𝕜 := ℝ) (F := ℂ) k (mellinFourierBase g)) :=
    hasCompactSupport_iteratedDeriv_real (mellinFourierBase_hasCompactSupport g) k
  have hk : ContDiff ℝ k (mellinFourierBase g) :=
    (mellinFourierBase_contDiff g).of_le (le_weilContDiffOrder k)
  have hcont : Continuous fun u : ℝ =>
      max (Real.exp (-σ_lo * u)) (Real.exp (-σ_hi * u)) *
        ‖iteratedDeriv (𝕜 := ℝ) (F := ℂ) k (mellinFourierBase g) u‖ :=
    (continuous_uniform_weight σ_lo σ_hi).mul
      (hk.continuous_iteratedDeriv k (by exact_mod_cast le_rfl)).norm
  refine hcont.integrable_of_hasCompactSupport ?_
  refine HasCompactSupport.intro hsupp fun u hu => ?_
  have :
      iteratedDeriv (𝕜 := ℝ) (F := ℂ) k (mellinFourierBase g) u = 0 :=
    image_eq_zero_of_notMem_tsupport hu
  simp [this]

private theorem integrable_uniformDerivMajorant
    (g : WeilTestFunction) (σ_lo σ_hi : ℝ) (n : ℕ) :
    Integrable (uniformDerivMajorant g σ_lo σ_hi n) := by
  change Integrable fun u =>
    ∑ i ∈ Finset.range (n + 1),
      (n.choose i : ℝ) * (max |σ_lo| |σ_hi|) ^ i *
        max (Real.exp (-σ_lo * u)) (Real.exp (-σ_hi * u)) *
          ‖iteratedDeriv (𝕜 := ℝ) (F := ℂ) (n - i) (mellinFourierBase g) u‖
  refine integrable_finsetSum (Finset.range (n + 1)) fun i _ => ?_
  have h := integrable_uniform_weight_mul_iteratedDeriv g σ_lo σ_hi (n - i)
  simpa [mul_assoc] using h.const_mul ((n.choose i : ℝ) * (max |σ_lo| |σ_hi|) ^ i)

private theorem norm_mellinFourierKernel_eq
    (g : WeilTestFunction) (σ u : ℝ) :
    ‖mellinFourierKernel g σ u‖ =
      Real.exp (-σ * u) * ‖mellinFourierBase g u‖ := by
  simp only [mellinFourierKernel, mellinFourierBase, norm_smul, Real.norm_eq_abs]
  rw [abs_of_nonneg (Real.exp_nonneg _)]

/-- Uniform vertical rapid decay: one constant works for every real part in `[σ_lo, σ_hi]`.
This is the strip estimate needed to control pairing terms
`G(ρ) conj(G(1 - conj ρ))` whose real parts may differ. -/
theorem exists_uniform_vertical_decay_bound
    (g : WeilTestFunction) (σ_lo σ_hi : ℝ) (n : ℕ) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ σ ∈ Icc σ_lo σ_hi, ∀ t : ℝ,
      ‖testMellin g (σ + t * I)‖ ≤ C * (1 + |t / (2 * π)| ^ n)⁻¹ := by
  refine ⟨uniformVerticalDecayConstant g σ_lo σ_hi n, ?_, ?_⟩
  · have h0 : 0 ≤
        ∫ u, max (Real.exp (-σ_lo * u)) (Real.exp (-σ_hi * u)) * ‖mellinFourierBase g u‖ :=
      integral_nonneg fun _ =>
        mul_nonneg (le_max_of_le_left (Real.exp_nonneg _)) (norm_nonneg _)
    have hn : 0 ≤ ∫ u, uniformDerivMajorant g σ_lo σ_hi n u :=
      integral_nonneg fun _ => Finset.sum_nonneg fun _ _ => by positivity
    exact add_nonneg h0 (mul_nonneg (by positivity) hn)
  intro σ hσ t
  set φ := mellinFourierKernel g σ
  have hφ : ContDiff ℝ n φ :=
    (mellinFourierKernel_contDiff g σ).of_le (le_weilContDiffOrder n)
  have hint : ∀ k ≤ n, Integrable (iteratedDeriv (𝕜 := ℝ) (F := ℂ) k φ) := fun k _ =>
    integrable_iteratedDeriv_mellinFourierKernel g σ k
  have bound := Real.one_add_pow_mul_norm_fourier_le hφ hint (t / (2 * π))
  have hpos : 0 < 1 + |t / (2 * π)| ^ n := by positivity
  have h0 :
      (∫ v, ‖φ v‖) ≤
        ∫ u, max (Real.exp (-σ_lo * u)) (Real.exp (-σ_hi * u)) *
          ‖mellinFourierBase g u‖ := by
    refine integral_mono_of_nonneg
      (Eventually.of_forall fun _ => norm_nonneg _)
      (integrable_uniform_weight_mul_iteratedDeriv g σ_lo σ_hi 0)
      (Eventually.of_forall fun u => ?_)
    dsimp only
    rw [show ‖φ u‖ = ‖mellinFourierKernel g σ u‖ from rfl, norm_mellinFourierKernel_eq]
    exact mul_le_mul_of_nonneg_right (rexp_neg_mul_le_endpoint_max hσ) (norm_nonneg _)
  have hn :
      (∫ v, ‖iteratedDeriv (𝕜 := ℝ) (F := ℂ) n φ v‖) ≤
        ∫ u, uniformDerivMajorant g σ_lo σ_hi n u := by
    refine integral_mono_of_nonneg
      (Eventually.of_forall fun _ => norm_nonneg _)
      (integrable_uniformDerivMajorant g σ_lo σ_hi n)
      (Eventually.of_forall fun u => ?_)
    simpa [uniformDerivMajorant, φ] using
      norm_iteratedDeriv_mellinFourierKernel_le g hσ n u
  have hC :
      (∫ v, ‖φ v‖) + ((2 * π) ^ n)⁻¹ * ∫ v, ‖iteratedDeriv (𝕜 := ℝ) (F := ℂ) n φ v‖ ≤
        uniformVerticalDecayConstant g σ_lo σ_hi n := by
    change _ ≤
      (∫ u, max (Real.exp (-σ_lo * u)) (Real.exp (-σ_hi * u)) * ‖mellinFourierBase g u‖) +
        ((2 * π) ^ n)⁻¹ * ∫ u, uniformDerivMajorant g σ_lo σ_hi n u
    gcongr
  have hEq := testMellin_vertical_eq_fourier g σ t
  rw [hEq]
  refine (le_mul_inv_iff₀ hpos).2 ?_
  have : (1 + |t / (2 * π)| ^ n) * ‖𝓕 φ (t / (2 * π))‖ ≤
      uniformVerticalDecayConstant g σ_lo σ_hi n :=
    bound.trans (by simpa [φ] using hC)
  convert this using 1
  ring

end ATNP
