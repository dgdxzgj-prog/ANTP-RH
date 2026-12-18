module

public import ATNP.Physics.UnitaryDilation
public import Mathlib.MeasureTheory.Function.LpSpace.ContinuousCompMeasurePreserving
public import Mathlib.Topology.CompactOpen

@[expose] public section

/-!
# Strong continuity of the dilation group (Month 04 · Week 03)

* `continuous_translation_apply`: for every `φ ∈ L²(ℝ, du)`, `t ↦ T_t φ` is continuous.
* `continuous_dilation_apply`: for every `f ∈ L²((0, ∞), dx/x)`, `t ↦ U_t f` is continuous.
* `tendsto_dilation_sub_zero`: `‖U_t f - f‖ → 0` as `t → 0`.

## Source of the density argument

The only analytic input is Mathlib's
`MeasureTheory.Lp.compMeasurePreserving_continuous` (via `Continuous.compMeasurePreservingLp`):
for `X, Y` R₁ spaces with Borel σ-algebras, `μ` with `InnerRegularCompactLTTop`, `ν` locally
finite, and `1 ≤ p < ∞`, the map `(g, f) ↦ g ∘ f` on
`Lp E p ν × {f : C(X, Y) // MeasurePreserving f μ ν}` is continuous. Its proof is
"simple functions are dense in `Lp` (`Lp.simpleFunc.dense`) + each `g ↦ g ∘ f` is an isometry".

It is applied with `X = Y = ℝ`, `μ = ν = volume`, `p = 2`. All hypotheses hold by instances:
`ℝ` is R₁ and Borel; Lebesgue measure is inner regular (hence `InnerRegularCompactLTTop`) and
locally finite.

It is **not** applied to `dx/x` directly: `multHaar` is not locally finite on `ℝ`
(`not_isLocallyFiniteMeasure_multHaar`: every neighbourhood of `0` has infinite `dx/x` mass), so
the hypothesis fails. Strong continuity of `U_t` is transported from `T_t` through the unitary
`logCoordEquiv` instead.
-/

namespace ATNP

open MeasureTheory Filter Topology Set

/-- The shifts `u ↦ u - t`, continuous in `t` for the compact-open topology on `C(ℝ, ℝ)`. -/
noncomputable def shiftMap : C(ℝ, C(ℝ, ℝ)) :=
  ContinuousMap.curry ⟨fun p : ℝ × ℝ => p.2 - p.1, by fun_prop⟩

theorem shiftMap_apply (t u : ℝ) : shiftMap t u = u - t := rfl

theorem measurePreserving_shiftMap (t : ℝ) :
    MeasurePreserving (shiftMap t) (volume : Measure ℝ) volume :=
  measurePreserving_sub_right volume t

theorem translation_eq_shiftMap (t : ℝ) (φ : L2line) :
    translation t φ = Lp.compMeasurePreserving (shiftMap t) (measurePreserving_shiftMap t) φ :=
  rfl

/-- Strong continuity of the translation group on `L²(ℝ, du)`. -/
theorem continuous_translation_apply (φ : L2line) : Continuous fun t : ℝ => translation t φ := by
  simp_rw [translation_eq_shiftMap]
  exact continuous_const.compMeasurePreservingLp shiftMap.continuous measurePreserving_shiftMap
    ENNReal.ofNat_ne_top

theorem expCoord_logCoord_dilation (t : ℝ) (f : L2mult) :
    dilation t f = expCoord (translation t (logCoord f)) := by
  rw [← logCoord_dilation, expCoord_logCoord]

/-- Strong continuity of the dilation group on `L²((0, ∞), dx/x)`. -/
theorem continuous_dilation_apply (f : L2mult) : Continuous fun t : ℝ => dilation t f := by
  simp_rw [expCoord_logCoord_dilation]
  exact expCoord.continuous.comp (continuous_translation_apply _)

/-- `‖U_t f - f‖ → 0` as `t → 0`. -/
theorem tendsto_dilation_sub_zero (f : L2mult) :
    Tendsto (fun t : ℝ => ‖dilation t f - f‖) (𝓝 0) (𝓝 0) := by
  have h := (continuous_dilation_apply f).tendsto 0
  rw [dilation_zero] at h
  simpa using (tendsto_iff_norm_sub_tendsto_zero.1 h)

theorem tendsto_translation_sub_zero (φ : L2line) :
    Tendsto (fun t : ℝ => ‖translation t φ - φ‖) (𝓝 0) (𝓝 0) := by
  have h := (continuous_translation_apply φ).tendsto 0
  rw [translation_zero] at h
  simpa using (tendsto_iff_norm_sub_tendsto_zero.1 h)

/-- Strong continuity in the unitary group: `t ↦ U_t f` for the packaged unitaries. -/
theorem continuous_dilationUnitary_apply (f : L2mult) :
    Continuous fun t : ℝ => (dilationUnitary t : L2mult →L[ℂ] L2mult) f :=
  continuous_dilation_apply f

/-! ## Why the Mathlib theorem is not applied to `dx/x` directly -/

theorem multHaar_Ioo_zero_eq_top {ε : ℝ} (hε : 0 < ε) : multHaar (Ioo 0 ε) = ⊤ := by
  rw [multHaar, Measure.map_apply Real.measurable_exp measurableSet_Ioo]
  have : Real.exp ⁻¹' Ioo 0 ε = Iio (Real.log ε) := by
    ext u; simp [Real.exp_pos, Real.lt_log_iff_exp_lt hε]
  rw [this, Real.volume_Iio]

theorem not_isLocallyFiniteMeasure_multHaar : ¬ IsLocallyFiniteMeasure multHaar := by
  intro h
  obtain ⟨s, hs, hfin⟩ := multHaar.finiteAt_nhds (0 : ℝ)
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hs
  have hsub : Ioo 0 ε ⊆ s := fun x hx => hball (by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos hx.1]; exact hx.2)
  have := measure_mono (μ := multHaar) hsub
  rw [multHaar_Ioo_zero_eq_top hε, top_le_iff] at this
  exact hfin.ne this

end ATNP
