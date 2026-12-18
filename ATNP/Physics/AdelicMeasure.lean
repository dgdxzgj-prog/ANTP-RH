module

public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.MeasureTheory.Function.JacobianOneDim
public import Mathlib.MeasureTheory.Group.Measure
public import Mathlib.MeasureTheory.Measure.Haar.Basic
public import Mathlib.NumberTheory.Padics.ProperSpace

@[expose] public section

/-!
# Local measures (Month 04 · Week 02)

## The real multiplicative group

`multHaar` is the Haar measure `dx/x` of the multiplicative group `ℝ_{>0}`, realised as a
measure on `ℝ` concentrated on `(0, ∞)`: it is the push-forward of Lebesgue measure under `exp`.
So `L²(ℝ, multHaar)` is `L²((0, ∞), dx/x)`.

* `multHaar_eq_withDensity`: `multHaar = 1_{x > 0} · dx / x` (change of variables `x = e^u`).
* `multHaar_Iic_zero`, `ae_multHaar_pos`: `multHaar` does not charge `(-∞, 0]`.
* `measurePreserving_exp_multHaar`, `measurePreserving_log_multHaar`: logarithmic coordinates.
* `measurePreserving_mul_left_multHaar`: invariance under `x ↦ c x` for every `c > 0`.

## The `p`-adic numbers

Mathlib `v4.37.0` has no `MeasurableSpace ℚ_[p]` instance. `exists_padic_addHaar` takes any
Borel measurable structure as an instance argument and gives an additive Haar measure with
`μ(ℤ_p) = 1`; `padicUnitBall_eq` identifies the closed unit ball with `ℤ_p`.

Nothing here is a measure on the adele ring `𝔸_ℚ`, on the adele class space `𝔸_ℚ / ℚ^×`,
or on the idele class group.
-/

namespace ATNP

open MeasureTheory Set

/-! ## `dx/x` on `(0, ∞)` -/

/-- The multiplicative Haar measure `dx/x` on `(0, ∞)`, as a measure on `ℝ`. -/
noncomputable def multHaar : Measure ℝ := Measure.map Real.exp volume

theorem measurePreserving_exp_multHaar : MeasurePreserving Real.exp volume multHaar :=
  Real.measurable_exp.measurePreserving volume

theorem measurePreserving_log_multHaar : MeasurePreserving Real.log multHaar volume := by
  refine ⟨Real.measurable_log, ?_⟩
  rw [multHaar, Measure.map_map Real.measurable_log Real.measurable_exp]
  have : Real.log ∘ Real.exp = id := funext Real.log_exp
  rw [this, Measure.map_id]

theorem multHaar_Iic_zero : multHaar (Iic 0) = 0 := by
  rw [multHaar, Measure.map_apply Real.measurable_exp measurableSet_Iic]
  have : Real.exp ⁻¹' Iic 0 = ∅ := by
    ext u; simp [(Real.exp_pos u).not_ge]
  simp [this]

theorem ae_multHaar_pos : ∀ᵐ x ∂multHaar, 0 < x := by
  rw [ae_iff]
  convert multHaar_Iic_zero using 2
  ext x; simp

/-- `multHaar` is `dx/x` on `(0, ∞)`. -/
theorem multHaar_eq_withDensity :
    multHaar = (volume.restrict (Ioi (0 : ℝ))).withDensity fun x => ENNReal.ofReal x⁻¹ := by
  ext s hs
  rw [multHaar, Measure.map_apply Real.measurable_exp hs, withDensity_apply _ hs,
    Measure.restrict_restrict hs]
  have himg : Real.exp '' (Real.exp ⁻¹' s) = s ∩ Ioi 0 := by
    ext x; constructor
    · rintro ⟨u, hu, rfl⟩; exact ⟨hu, Real.exp_pos u⟩
    · rintro ⟨hx, hx0⟩; exact ⟨Real.log x, by simpa [Real.exp_log hx0] using hx,
        Real.exp_log hx0⟩
  rw [← himg, lintegral_image_eq_lintegral_abs_deriv_mul (Real.measurable_exp hs)
    (fun u _ => (Real.hasDerivAt_exp u).hasDerivWithinAt) Real.exp_injective.injOn]
  have : ∀ u : ℝ, ENNReal.ofReal |Real.exp u| * ENNReal.ofReal (Real.exp u)⁻¹ = 1 := by
    intro u
    rw [abs_of_pos (Real.exp_pos u), ← ENNReal.ofReal_mul (Real.exp_pos u).le,
      mul_inv_cancel₀ (Real.exp_pos u).ne', ENNReal.ofReal_one]
  simp_rw [this]
  simp

/-- `dx/x` is invariant under the dilation `x ↦ c x`, `c > 0`. -/
theorem measurePreserving_mul_left_multHaar (c : ℝ) (hc : 0 < c) :
    MeasurePreserving (fun x => c * x) multHaar multHaar := by
  refine ⟨measurable_const_mul c, ?_⟩
  rw [multHaar, Measure.map_map (measurable_const_mul c) Real.measurable_exp]
  have : (fun x => c * x) ∘ Real.exp = Real.exp ∘ fun u => u + Real.log c := by
    funext u; simp [Real.exp_add, Real.exp_log hc, mul_comm]
  rw [this, ← Measure.map_map Real.measurable_exp (measurable_add_const _),
    map_add_right_eq_self]

/-! ## Additive Haar measure on `ℚ_[p]` -/

/-- The closed unit ball of `ℚ_[p]` as a positive compact set. -/
noncomputable def padicUnitBall (p : ℕ) [Fact p.Prime] :
    TopologicalSpace.PositiveCompacts ℚ_[p] where
  carrier := Metric.closedBall 0 1
  isCompact' := isCompact_closedBall 0 1
  interior_nonempty' := by
    refine ⟨0, mem_interior_iff_mem_nhds.2 ?_⟩
    exact IsUltrametricDist.isOpen_closedBall 0 one_ne_zero |>.mem_nhds (by simp)

theorem padicUnitBall_eq (p : ℕ) [Fact p.Prime] :
    Metric.closedBall (0 : ℚ_[p]) 1 = Set.range ((↑) : ℤ_[p] → ℚ_[p]) := by
  ext x; simp [PadicInt.mem_subring_iff]

/-- For any Borel measurable structure on `ℚ_[p]`, there is an additive Haar measure giving
`ℤ_p` measure `1`. -/
theorem exists_padic_addHaar (p : ℕ) [Fact p.Prime] [MeasurableSpace ℚ_[p]]
    [BorelSpace ℚ_[p]] :
    ∃ μ : Measure ℚ_[p], μ.IsAddHaarMeasure ∧ μ (Metric.closedBall 0 1) = 1 :=
  ⟨Measure.addHaarMeasure (padicUnitBall p), inferInstance, Measure.addHaarMeasure_self⟩

end ATNP
