module

public import ATNP.Physics.StrongContinuity
public import Mathlib.Analysis.InnerProductSpace.LinearPMap

@[expose] public section

/-!
# The generator of a strongly continuous unitary group (Month 04 · Week 03)

Stone preparation, layer by layer.

* Layer A (proved): `translationGroup` and `dilationGroup` are strongly continuous one-parameter
  unitary groups, i.e. terms of `StronglyContinuousUnitaryGroup` built from proved theorems.
* Layer C (partial, proved): for any such group, `generator` is the `LinearPMap` with domain
  `{v | (U_t v - v)/t converges as t → 0, t ≠ 0}` and `H v = i · lim (U_t v - v)/t`, so that
  formally `U_t = e^{-itH}`. Proved: `generator_isFormalAdjoint` (`⟪H v, w⟫ = ⟪v, H w⟫` on the
  domain, i.e. `H` is symmetric) and `generator_trivial` (the trivial group has generator `0`).
* Layer B (interface only): `StoneGeneratorStatement U` is the `Prop` "the domain is dense and
  `H` is self-adjoint". It is **not proved** for any group here and is not an axiom;
  `generator_isClosed_of_stone` takes it as an explicit hypothesis.
* Not proved, not claimed: the domain is dense, `H` is closed, `H` is self-adjoint, and
  `U_t = e^{-itH}`. Mathlib `v4.37.0` has no Stone theorem.
  `StoneGeneratorStatement dilationGroup` is an open problem (`Research/OpenProblems.md`).

The formal expression `-i d/du` is **not** identified with `translationGroup.generator` here:
which functions lie in the domain (expected: the Sobolev space `H¹(ℝ)`) is not proved.
-/

namespace ATNP

open Filter Topology

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]

local notation "⟪" x ", " y "⟫" => inner ℂ x y

/-- A strongly continuous one-parameter unitary group on `E`, as a family of bounded operators
with the group law, unitarity in the form `U_t^* = U_{-t}`, and strong continuity. -/
structure StronglyContinuousUnitaryGroup (E : Type*) [NormedAddCommGroup E]
    [InnerProductSpace ℂ E] where
  /-- The operator `U_t`. -/
  op : ℝ → E →L[ℂ] E
  map_zero : ∀ v, op 0 v = v
  map_add : ∀ t s v, op (t + s) v = op t (op s v)
  inner_map : ∀ t v w, ⟪op t v, w⟫ = ⟪v, op (-t) w⟫
  continuous_apply : ∀ v, Continuous fun t => op t v

namespace StronglyContinuousUnitaryGroup

variable (U : StronglyContinuousUnitaryGroup E)

theorem norm_map (t : ℝ) (v : E) : ‖U.op t v‖ = ‖v‖ := by
  have h : ⟪U.op t v, U.op t v⟫ = ⟪v, v⟫ := by
    rw [U.inner_map, ← U.map_add, neg_add_cancel, U.map_zero]
  rw [inner_self_eq_norm_sq_to_K, inner_self_eq_norm_sq_to_K] at h
  exact_mod_cast (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).1 (by exact_mod_cast h)

/-- The difference quotient `(U_t v - v)/t`. -/
noncomputable def diffQuot (v : E) (t : ℝ) : E := t⁻¹ • (U.op t v - v)

theorem diffQuot_add (v w : E) (t : ℝ) :
    U.diffQuot (v + w) t = U.diffQuot v t + U.diffQuot w t := by
  rw [diffQuot, diffQuot, diffQuot, ← smul_add, (U.op t).map_add]
  congr 1; abel

theorem diffQuot_smul (c : ℂ) (v : E) (t : ℝ) : U.diffQuot (c • v) t = c • U.diffQuot v t := by
  rw [diffQuot, diffQuot, (U.op t).map_smul, ← smul_sub]
  exact smul_comm _ _ _

/-- The domain of the generator: vectors whose difference quotient converges. -/
def domain : Submodule ℂ E where
  carrier := {v | ∃ w, Tendsto (U.diffQuot v) (𝓝[≠] 0) (𝓝 w)}
  zero_mem' := ⟨0, by
    rw [show U.diffQuot 0 = fun _ => 0 from funext fun t => by simp [diffQuot]]
    exact tendsto_const_nhds⟩
  add_mem' := by
    rintro v w ⟨a, ha⟩ ⟨b, hb⟩
    refine ⟨a + b, ?_⟩
    rw [show U.diffQuot (v + w) = fun t => U.diffQuot v t + U.diffQuot w t from
      funext (U.diffQuot_add v w)]
    exact ha.add hb
  smul_mem' := by
    rintro c v ⟨a, ha⟩
    refine ⟨c • a, ?_⟩
    rw [show U.diffQuot (c • v) = fun t => c • U.diffQuot v t from funext (U.diffQuot_smul c v)]
    exact ha.const_smul c

theorem tendsto_diffQuot_limUnder {v : E} (hv : v ∈ U.domain) :
    Tendsto (U.diffQuot v) (𝓝[≠] 0) (𝓝 ((𝓝[≠] (0 : ℝ)).limUnder (U.diffQuot v))) :=
  tendsto_nhds_limUnder hv

/-- `v ↦ lim (U_t v - v)/t` on the domain. -/
noncomputable def derivative : U.domain →ₗ[ℂ] E where
  toFun v := (𝓝[≠] (0 : ℝ)).limUnder (U.diffQuot v)
  map_add' v w := by
    refine tendsto_nhds_unique (U.tendsto_diffQuot_limUnder (v + w).prop) ?_
    rw [Submodule.coe_add, show U.diffQuot (↑v + ↑w) = fun t => U.diffQuot v t + U.diffQuot w t
      from funext (U.diffQuot_add v w)]
    exact (U.tendsto_diffQuot_limUnder v.prop).add (U.tendsto_diffQuot_limUnder w.prop)
  map_smul' c v := by
    refine tendsto_nhds_unique (U.tendsto_diffQuot_limUnder (c • v).prop) ?_
    rw [Submodule.coe_smul, show U.diffQuot (c • ↑v) = fun t => c • U.diffQuot v t
      from funext (U.diffQuot_smul c v)]
    exact (U.tendsto_diffQuot_limUnder v.prop).const_smul c

/-- The generator `H`, with `H v = i · lim (U_t v - v)/t`, so that formally `U_t = e^{-itH}`. -/
noncomputable def generator : E →ₗ.[ℂ] E where
  domain := U.domain
  toFun := Complex.I • U.derivative

theorem generator_apply (v : U.generator.domain) :
    U.generator v = Complex.I • U.derivative v := rfl

/-- `(U_t v - v)/t → -i H v` on the domain. -/
theorem tendsto_diffQuot_generator (v : U.generator.domain) :
    Tendsto (U.diffQuot v) (𝓝[≠] 0) (𝓝 (-Complex.I • U.generator v)) := by
  rw [generator_apply, smul_smul, neg_mul, Complex.I_mul_I, neg_neg, one_smul]
  exact U.tendsto_diffQuot_limUnder v.prop

/-- If `(U_t v - v)/t → w`, then `v` is in the domain and `H v = i w`. -/
theorem generator_eq_of_tendsto {v w : E} (h : Tendsto (U.diffQuot v) (𝓝[≠] 0) (𝓝 w)) :
    ∃ hv : v ∈ U.generator.domain, U.generator ⟨v, hv⟩ = Complex.I • w := by
  refine ⟨⟨w, h⟩, ?_⟩
  rw [generator_apply]
  congr 1
  exact tendsto_nhds_unique (U.tendsto_diffQuot_limUnder ⟨w, h⟩) h

theorem tendsto_neg_nhdsNE_zero : Tendsto (fun t : ℝ => -t) (𝓝[≠] 0) (𝓝[≠] 0) :=
  tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
    ((continuous_neg.tendsto' 0 0 neg_zero).mono_left nhdsWithin_le_nhds)
    (eventually_nhdsWithin_of_forall fun _ ht => neg_ne_zero.2 ht)

theorem inner_diffQuot (v w : E) (t : ℝ) :
    ⟪U.diffQuot v t, w⟫ = -⟪v, U.diffQuot w (-t)⟫ := by
  simp only [diffQuot, ← Complex.coe_smul, inner_smul_left, inner_smul_right, inner_sub_left,
    inner_sub_right, U.inner_map, Complex.conj_ofReal]
  push_cast
  ring

/-- **Symmetry.** `⟪H v, w⟫ = ⟪v, H w⟫` for `v, w` in the domain. -/
theorem generator_isFormalAdjoint : U.generator.IsFormalAdjoint U.generator := by
  intro v w
  have h1 : Tendsto (fun t => ⟪U.diffQuot v t, (w : E)⟫) (𝓝[≠] 0)
      (𝓝 ⟪-Complex.I • U.generator v, (w : E)⟫) :=
    (U.tendsto_diffQuot_generator v).inner tendsto_const_nhds
  have h2 : Tendsto (fun t => -⟪(v : E), U.diffQuot w (-t)⟫) (𝓝[≠] 0)
      (𝓝 (-⟪(v : E), -Complex.I • U.generator w⟫)) :=
    (tendsto_const_nhds.inner
      ((U.tendsto_diffQuot_generator w).comp tendsto_neg_nhdsNE_zero)).neg
  simp_rw [← U.inner_diffQuot] at h2
  have h := tendsto_nhds_unique h1 h2
  rw [inner_smul_left, inner_smul_right] at h
  simp only [map_neg, Complex.conj_I, neg_neg, neg_mul] at h
  exact mul_left_cancel₀ Complex.I_ne_zero h

/-! ## Stone layer B: an explicit, unproved interface -/

/-- **Open (not proved, not an axiom).** The conclusion of Stone's theorem that is expressible
with Mathlib `v4.37.0`: the generator is densely defined and self-adjoint. The other half,
`U_t = e^{-itH}`, needs a functional calculus for unbounded self-adjoint operators that Mathlib
does not have, so it is not stated. -/
def StoneGeneratorStatement [CompleteSpace E] : Prop :=
  Dense (U.generator.domain : Set E) ∧ IsSelfAdjoint U.generator

/-- Conditional: **if** `StoneGeneratorStatement U` holds, the generator is closed. -/
theorem generator_isClosed_of_stone [CompleteSpace E] (h : U.StoneGeneratorStatement) :
    U.generator.IsClosed :=
  h.2.isClosed

/-! ## Checks -/

/-- Check: the trivial group `U_t = 1` has generator `0` on the whole space. -/
noncomputable def trivial : StronglyContinuousUnitaryGroup E where
  op _ := ContinuousLinearMap.id ℂ E
  map_zero _ := rfl
  map_add _ _ _ := rfl
  inner_map _ _ _ := rfl
  continuous_apply _ := continuous_const

theorem generator_trivial (v : E) :
    ∃ hv : v ∈ (trivial : StronglyContinuousUnitaryGroup E).generator.domain,
      (trivial : StronglyContinuousUnitaryGroup E).generator ⟨v, hv⟩ = 0 := by
  obtain ⟨hv, h⟩ := (trivial : StronglyContinuousUnitaryGroup E).generator_eq_of_tendsto
    (v := v) (w := 0) (by
      rw [show (trivial : StronglyContinuousUnitaryGroup E).diffQuot v = fun _ => 0 from
        funext fun t => by simp [diffQuot, trivial]]
      exact tendsto_const_nhds)
  exact ⟨hv, by rw [h, smul_zero]⟩

end StronglyContinuousUnitaryGroup

/-! ## The translation and dilation groups -/

theorem inner_translation (t : ℝ) (φ ψ : L2line) :
    ⟪translation t φ, ψ⟫ = ⟪φ, translation (-t) ψ⟫ := by
  conv_lhs => rw [← translation_zero ψ, ← add_neg_cancel t, translation_add]
  exact (translation t).inner_map_map φ _

theorem inner_dilation_neg (t : ℝ) (f g : L2mult) :
    ⟪dilation t f, g⟫ = ⟪f, dilation (-t) g⟫ := by
  conv_lhs => rw [← dilation_dilation_neg t g]
  exact (dilation t).inner_map_map f _

/-- `T_t` on `L²(ℝ, du)` as a strongly continuous unitary group. -/
noncomputable def translationGroup : StronglyContinuousUnitaryGroup L2line where
  op t := (translation t).toContinuousLinearMap
  map_zero := translation_zero
  map_add := translation_add
  inner_map := inner_translation
  continuous_apply := continuous_translation_apply

/-- `U_t` on `L²((0, ∞), dx/x)` as a strongly continuous unitary group. -/
noncomputable def dilationGroup : StronglyContinuousUnitaryGroup L2mult where
  op t := (dilation t).toContinuousLinearMap
  map_zero := dilation_zero
  map_add := dilation_add
  inner_map := inner_dilation_neg
  continuous_apply := continuous_dilation_apply

theorem dilationGroup_op_apply (t : ℝ) (f : L2mult) : dilationGroup.op t f = dilation t f := rfl

theorem translationGroup_op_apply (t : ℝ) (φ : L2line) :
    translationGroup.op t φ = translation t φ := rfl

/-- The generator of the dilation group is symmetric on its domain. -/
theorem dilationGroup_generator_isFormalAdjoint :
    dilationGroup.generator.IsFormalAdjoint dilationGroup.generator :=
  dilationGroup.generator_isFormalAdjoint

theorem translationGroup_generator_isFormalAdjoint :
    translationGroup.generator.IsFormalAdjoint translationGroup.generator :=
  translationGroup.generator_isFormalAdjoint

end ATNP
