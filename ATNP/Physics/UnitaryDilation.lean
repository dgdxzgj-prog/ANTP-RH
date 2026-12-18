module

public import ATNP.Physics.AdelicMeasure
public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.MeasureTheory.Function.L2Space

@[expose] public section

/-!
# The unitary dilation group on `L²((0, ∞), dx/x)` (Month 04 · Week 02)

Sign convention (fixed for Month 04): `(U_t f)(x) = f(e^{-t} x)`, so that `U_t = e^{-itH}` with
`H = -i d/du` in logarithmic coordinates `x = e^u`. The Month 03 preparatory report used
`f(e^t x)`; that convention is not used here.

Every operator below is built from Mathlib's `Lp.compMeasurePreservingₗᵢ` and acts on actual
elements of `L²`, not on a dense subspace.

* `dilation t`: `U_t` as a `ℂ`-linear isometry; `coeFn_dilation` gives `U_t f = f(e^{-t} ·)` a.e.
* `dilation_zero`, `dilation_add`: `U_0 = I`, `U_{t+s} = U_t U_s`.
* `norm_dilation`, `inner_dilation`: `‖U_t f‖ = ‖f‖`, `⟪U_t f, U_t g⟫ = ⟪f, g⟫`.
* `dilationEquiv t`: `U_t` as a linear isometric equivalence with inverse `U_{-t}`.
* `dilationUnitary t` and `dilationHom`: `U_t` in `unitary (L² →L[ℂ] L²)`; a group
  homomorphism `ℝ → U(L²)`; `dilationUnitary_neg`: `U_{-t} = U_t^*`.
* `translation t`, `translation_zero`, `translation_add`: `(T_t φ)(u) = φ(u - t)` on `L²(ℝ, du)`.
* `logCoordEquiv`: the unitary isomorphism `L²((0, ∞), dx/x) ≃ L²(ℝ, du)`, `f ↦ f ∘ exp`.
* `logCoord_dilation`: in logarithmic coordinates `U_t` is `T_t`.

Strong continuity (`t ↦ U_t f` continuous) is Week 03 and is not claimed here.
-/

namespace ATNP

open MeasureTheory

/-- `L²((0, ∞), dx/x)`. -/
noncomputable abbrev L2mult := Lp ℂ 2 multHaar

/-- `L²(ℝ, du)`. -/
noncomputable abbrev L2line := Lp ℂ 2 (volume : Measure ℝ)

theorem compMeasurePreserving_congr_fun {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure α} {ν : Measure β} {f g : α → β} (hf : MeasurePreserving f μ ν)
    (hg : MeasurePreserving g μ ν) (h : f = g) (F : Lp ℂ 2 ν) :
    Lp.compMeasurePreserving f hf F = Lp.compMeasurePreserving g hg F := by
  subst h; rfl

/-! ## The dilation group -/

theorem measurePreserving_dilation (t : ℝ) :
    MeasurePreserving (fun x => Real.exp (-t) * x) multHaar multHaar :=
  measurePreserving_mul_left_multHaar _ (Real.exp_pos _)

/-- `(U_t f)(x) = f(e^{-t} x)` on `L²((0, ∞), dx/x)`. -/
noncomputable def dilation (t : ℝ) : L2mult →ₗᵢ[ℂ] L2mult :=
  Lp.compMeasurePreservingₗᵢ ℂ _ (measurePreserving_dilation t)

theorem dilation_apply (t : ℝ) (f : L2mult) :
    dilation t f = Lp.compMeasurePreserving _ (measurePreserving_dilation t) f := rfl

theorem coeFn_dilation (t : ℝ) (f : L2mult) :
    dilation t f =ᵐ[multHaar] fun x => f (Real.exp (-t) * x) :=
  Lp.coeFn_compMeasurePreserving f _

theorem dilation_zero (f : L2mult) : dilation 0 f = f := by
  rw [dilation_apply, compMeasurePreserving_congr_fun _ (MeasurePreserving.id multHaar)
    (by funext x; simp)]
  exact Lp.compMeasurePreserving_id_apply f

theorem dilation_add (t s : ℝ) (f : L2mult) :
    dilation (t + s) f = dilation t (dilation s f) := by
  rw [dilation_apply, dilation_apply, dilation_apply, ← Lp.compMeasurePreserving_comp_apply]
  exact compMeasurePreserving_congr_fun _ _
    (by funext x; simp [Function.comp, Real.exp_add, mul_assoc, mul_comm]) f

theorem norm_dilation (t : ℝ) (f : L2mult) : ‖dilation t f‖ = ‖f‖ :=
  (dilation t).norm_map f

theorem inner_dilation (t : ℝ) (f g : L2mult) :
    inner ℂ (dilation t f) (dilation t g) = inner ℂ f g :=
  (dilation t).inner_map_map f g

theorem dilation_neg_dilation (t : ℝ) (f : L2mult) : dilation (-t) (dilation t f) = f := by
  rw [← dilation_add, neg_add_cancel, dilation_zero]

theorem dilation_dilation_neg (t : ℝ) (f : L2mult) : dilation t (dilation (-t) f) = f := by
  rw [← dilation_add, add_neg_cancel, dilation_zero]

/-- `U_t` as a linear isometric equivalence, with inverse `U_{-t}`. -/
noncomputable def dilationEquiv (t : ℝ) : L2mult ≃ₗᵢ[ℂ] L2mult :=
  { (dilation t).toLinearMap with
    invFun := dilation (-t)
    left_inv := dilation_neg_dilation t
    right_inv := dilation_dilation_neg t
    norm_map' := norm_dilation t }

theorem dilationEquiv_symm (t : ℝ) (f : L2mult) : (dilationEquiv t).symm f = dilation (-t) f :=
  rfl

/-- `U_t` as a unitary element of `B(L²((0, ∞), dx/x))`. -/
noncomputable def dilationUnitary (t : ℝ) : unitary (L2mult →L[ℂ] L2mult) :=
  Unitary.linearIsometryEquiv.symm (dilationEquiv t)

theorem dilationUnitary_apply (t : ℝ) (f : L2mult) :
    (dilationUnitary t : L2mult →L[ℂ] L2mult) f = dilation t f := rfl

theorem dilationUnitary_zero : dilationUnitary 0 = 1 := by
  ext1; ext1 f; exact dilation_zero f

theorem dilationUnitary_add (t s : ℝ) :
    dilationUnitary (t + s) = dilationUnitary t * dilationUnitary s := by
  ext1; ext1 f; exact dilation_add t s f

/-- `U_{-t} = U_t^*`. -/
theorem dilationUnitary_neg (t : ℝ) : dilationUnitary (-t) = star (dilationUnitary t) := by
  have h : dilationUnitary (-t) * dilationUnitary t = 1 := by
    rw [← dilationUnitary_add, neg_add_cancel, dilationUnitary_zero]
  rw [Unitary.star_eq_inv]
  exact eq_inv_of_mul_eq_one_left h

/-- The dilation group as a homomorphism `ℝ → U(L²((0, ∞), dx/x))`. -/
noncomputable def dilationHom : Multiplicative ℝ →* unitary (L2mult →L[ℂ] L2mult) where
  toFun t := dilationUnitary t.toAdd
  map_one' := dilationUnitary_zero
  map_mul' t s := dilationUnitary_add t.toAdd s.toAdd

/-! ## The translation group on `L²(ℝ, du)` -/

/-- `(T_t φ)(u) = φ(u - t)` on `L²(ℝ, du)`. -/
noncomputable def translation (t : ℝ) : L2line →ₗᵢ[ℂ] L2line :=
  Lp.compMeasurePreservingₗᵢ ℂ _ (measurePreserving_sub_right volume t)

theorem coeFn_translation (t : ℝ) (φ : L2line) :
    translation t φ =ᵐ[volume] fun u => φ (u - t) :=
  Lp.coeFn_compMeasurePreserving φ _

theorem translation_zero (φ : L2line) : translation 0 φ = φ := by
  change Lp.compMeasurePreserving _ _ φ = φ
  rw [compMeasurePreserving_congr_fun _ (MeasurePreserving.id volume) (by funext u; simp)]
  exact Lp.compMeasurePreserving_id_apply φ

theorem translation_add (t s : ℝ) (φ : L2line) :
    translation (t + s) φ = translation t (translation s φ) := by
  change Lp.compMeasurePreserving _ _ φ =
    Lp.compMeasurePreserving _ _ (Lp.compMeasurePreserving _ _ φ)
  rw [← Lp.compMeasurePreserving_comp_apply]
  exact compMeasurePreserving_congr_fun _ _ (by funext u; simp [Function.comp]; ring) φ

/-! ## Logarithmic coordinates -/

/-- `f ↦ f ∘ exp : L²((0, ∞), dx/x) → L²(ℝ, du)`. -/
noncomputable def logCoord : L2mult →ₗᵢ[ℂ] L2line :=
  Lp.compMeasurePreservingₗᵢ ℂ _ measurePreserving_exp_multHaar

/-- `φ ↦ φ ∘ log : L²(ℝ, du) → L²((0, ∞), dx/x)`. -/
noncomputable def expCoord : L2line →ₗᵢ[ℂ] L2mult :=
  Lp.compMeasurePreservingₗᵢ ℂ _ measurePreserving_log_multHaar

theorem logCoord_expCoord (φ : L2line) : logCoord (expCoord φ) = φ := by
  change Lp.compMeasurePreserving _ _ (Lp.compMeasurePreserving _ _ φ) = φ
  rw [← Lp.compMeasurePreserving_comp_apply,
    compMeasurePreserving_congr_fun _ (MeasurePreserving.id volume)
      (show Real.log ∘ Real.exp = id from funext Real.log_exp)]
  exact Lp.compMeasurePreserving_id_apply φ

/-- `exp ∘ log = id` only on `(0, ∞)`; this uses `ae_multHaar_pos`. -/
theorem expCoord_logCoord (f : L2mult) : expCoord (logCoord f) = f := by
  change Lp.compMeasurePreserving _ _ (Lp.compMeasurePreserving _ _ f) = f
  rw [← Lp.compMeasurePreserving_comp_apply]
  refine Lp.ext ?_
  filter_upwards [Lp.coeFn_compMeasurePreserving f
    (measurePreserving_exp_multHaar.comp measurePreserving_log_multHaar), ae_multHaar_pos]
    with x hx hpos
  rw [hx, Function.comp_apply, Function.comp_apply, Real.exp_log hpos]

/-- The unitary isomorphism `L²((0, ∞), dx/x) ≃ L²(ℝ, du)`, `f ↦ f ∘ exp`. -/
noncomputable def logCoordEquiv : L2mult ≃ₗᵢ[ℂ] L2line :=
  { logCoord.toLinearMap with
    invFun := expCoord
    left_inv := expCoord_logCoord
    right_inv := logCoord_expCoord
    norm_map' := logCoord.norm_map }

/-- In logarithmic coordinates the dilation `U_t` is the translation `T_t`. -/
theorem logCoord_dilation (t : ℝ) (f : L2mult) :
    logCoord (dilation t f) = translation t (logCoord f) := by
  change Lp.compMeasurePreserving _ _ (Lp.compMeasurePreserving _ _ f) =
    Lp.compMeasurePreserving _ _ (Lp.compMeasurePreserving _ _ f)
  rw [← Lp.compMeasurePreserving_comp_apply, ← Lp.compMeasurePreserving_comp_apply]
  exact compMeasurePreserving_congr_fun _ _
    (by funext u; simp [Function.comp, sub_eq_add_neg, Real.exp_add, mul_comm]) f

/-- `U_t = V⁻¹ T_t V` with `V = logCoordEquiv`. -/
theorem dilation_eq_conj (t : ℝ) (f : L2mult) :
    dilation t f = logCoordEquiv.symm (translation t (logCoordEquiv f)) := by
  rw [LinearIsometryEquiv.eq_symm_apply]
  exact logCoord_dilation t f

end ATNP
