module

public import ATNP.Weil.TestFunctions
public import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
public import Mathlib.MeasureTheory.Function.LocallyIntegrable

@[expose] public section

/-!
# Mellin transform of Weil test functions

`testMellin` is Mathlib's `mellin`, i.e. `∫_{t>0} t^(s-1) • g(t) dt`.
`MellinConvergent` is absolute integrability of that integrand on `Ioi 0`.

Every `WeilTestFunction` has compact support inside `(0, ∞)`, hence is bounded away from
`0`. On that support the map `t ↦ (t : ℂ)^(s-1)` is continuous, so the Mellin integrand
extends by zero to a continuous compactly supported function on `ℝ` and is therefore
integrable. Holomorphy of `s ↦ testMellin g s` is not proved here.
-/

namespace ATNP

open Complex MeasureTheory Set
open scoped Topology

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

end ATNP
