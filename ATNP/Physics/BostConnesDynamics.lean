module

public import ATNP.Physics.BostConnesAlgebra
public import Mathlib.Algebra.Star.UnitaryStarAlgAut

@[expose] public section

/-!
# Bost–Connes time evolution and a KMS state (Month 06 · Week 02)

Strict extension of Week 01 (`ATNP/Physics/BostConnesAlgebra.lean`): no Week 01 operator is
redefined.

1. **`BCRep` interface.** `BCRep.μ_one` (from the fields), `BCRep.e_mem_unitary`,
   `BCRep.μ_mul_adjoint_idem`, `BCRep.star_μ_mul_adjoint`.
2. **Time evolution.** `bcU t` is the Month 05 diagonal unitary `diagUnitary t`
   (`U_t ε_n = n^{it} ε_n`) as an element of `unitary B(ℓ²(ℕ+))`; `bcEvol t = Ad U_t` is a
   `⋆`-algebra automorphism of `B(ℓ²(ℕ+))` (`Unitary.conjStarAlgAut`), a group action in `t`
   (`bcEvol_zero`, `bcEvol_add`) and isometric (`norm_bcEvol`). On generators:
   `σ_t(e(r)) = e(r)` (`bcEvol_bcPhase`), `σ_t(μ_n) = n^{it} μ_n` (`bcEvol_bcIso`),
   `σ_t(μ_n^*) = n^{-it} μ_n^*` (`bcEvol_bcIsoAdj`).
3. **Abstract twist.** `BCRep.twist t ρ` replaces `μ_n` by `n^{it} μ_n`; all `BCRep` fields are
   preserved, `twist 0 = id`, `twist s ∘ twist t = twist (s + t)` on `μ`, and on the regular
   representation `twist t` agrees with `σ_t` (`regular_twist_μ`).
4. **Generated subalgebra.** `bcAlg = StarAlgebra.adjoin ℂ (range e ∪ range μ)`; `σ_t` maps
   `bcAlg` and its norm closure into themselves. `t ↦ σ_t(a)` is norm-continuous for every `a` in
   the norm closure of `bcAlg` (`continuous_bcEvol_of_mem_closure`); this is **not** claimed on
   all of `B(ℓ²(ℕ+))`.
5. **One KMS state.** For `β > 1`, `Z(β) = ∑_{n ≥ 1} n^{-β}` is *defined* as this series
   (`bcPartition`; no `ζ` is used or identified), and
   `ω_β(a) = Z(β)^{-1} ∑_n n^{-β} ⟨ε_n, a ε_n⟩` (`kmsState`) is a continuous linear functional
   with `ω_β(1) = 1`, `ω_β(a^* a) ≥ 0` and `ω_β ∘ σ_t = ω_β`. The KMS condition is proved in the
   form `ω_β(x B) = c_x ω_β(B x)` for `x` a generator `e(r)`, `μ_m`, `μ_m^*` or a monomial
   `μ_n e(r) μ_m^*` and arbitrary `B` (`kms_bcPhase`, `kms_bcIso`, `kms_bcIsoAdj`,
   `kms_monomial`).

**Boundary.** All statements concern the regular representation on `ℓ²(ℕ+)` and the
`⋆`-subalgebra it generates, **not** the universal Bost–Connes C*-algebra. Only one KMS state
per `β > 1` is constructed: there is no uniqueness, no classification of KMS states and no phase
transition. The KMS condition is stated on generators and monomials, not via analytic
continuation on a dense subalgebra. Norm continuity of `σ_t` is proved only on the closure of
`bcAlg`. That `Ad U_t` preserves the abstract relations in an arbitrary representation is not
claimed; `BCRep.twist` is the abstract statement.
-/

noncomputable section
namespace ATNP

open scoped ComplexConjugate InnerProductSpace

/-! ### `BCRep`: basic consequences of the fields -/

namespace BCRep

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
  (ρ : BCRep H)

/-- `μ_1 = 1` follows from the fields (`μ_1^* μ_1 = 1` and `μ_1 μ_1 = μ_1`). -/
theorem μ_one : ρ.μ 1 = 1 := by
  have h1 : ρ.μ 1 * ρ.μ 1 = ρ.μ 1 := by simpa using ρ.μ_mul 1 1
  calc ρ.μ 1 = ((ρ.μ 1).adjoint * ρ.μ 1) * ρ.μ 1 := by rw [ρ.adjoint_μ_mul_μ, one_mul]
    _ = (ρ.μ 1).adjoint * (ρ.μ 1 * ρ.μ 1) := mul_assoc _ _ _
    _ = 1 := by rw [h1, ρ.adjoint_μ_mul_μ]

theorem e_mem_unitary (r : RatCircle) : ρ.e r ∈ unitary (H →L[ℂ] H) := by
  rw [Unitary.mem_iff, ContinuousLinearMap.star_eq_adjoint, ρ.adjoint_e, ← ρ.e_add, ← ρ.e_add,
    neg_add_cancel, add_neg_cancel, ρ.e_zero]
  exact ⟨rfl, rfl⟩

/-- `μ_n μ_n^*` is idempotent. -/
theorem μ_mul_adjoint_idem (n : ℕ+) :
    (ρ.μ n * (ρ.μ n).adjoint) * (ρ.μ n * (ρ.μ n).adjoint) = ρ.μ n * (ρ.μ n).adjoint := by
  rw [mul_assoc, ← mul_assoc (ρ.μ n).adjoint, ρ.adjoint_μ_mul_μ, one_mul]

/-- `μ_n μ_n^*` is self-adjoint. -/
theorem star_μ_mul_adjoint (n : ℕ+) :
    star (ρ.μ n * (ρ.μ n).adjoint) = ρ.μ n * (ρ.μ n).adjoint := by
  rw [star_mul, ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.star_eq_adjoint,
    ContinuousLinearMap.adjoint_adjoint]

end BCRep

/-! ### Time evolution `σ_t = Ad U_t` -/

/-- `U_t ε_k = k^{it} ε_k` (Month 05 `diagUnitary`) as a unitary of `B(ℓ²(ℕ+))`. -/
def bcU (t : ℝ) : unitary (L2PNat →L[ℂ] L2PNat) :=
  Unitary.linearIsometryEquiv.symm (diagUnitary t)

theorem bcU_apply (t : ℝ) (f : L2PNat) (k : ℕ+) :
    (bcU t : L2PNat →L[ℂ] L2PNat) f k = phase arithEnergy t k * f k := rfl

theorem star_bcU_apply (t : ℝ) (f : L2PNat) (k : ℕ+) :
    (star (bcU t) : L2PNat →L[ℂ] L2PNat) f k = phase arithEnergy (-t) k * f k := by
  rw [ContinuousLinearMap.star_eq_adjoint]
  change ((diagUnitary t : L2PNat →L[ℂ] L2PNat)).adjoint f k = _
  rw [LinearIsometryEquiv.adjoint_eq_symm]
  rfl

theorem bcU_add (t s : ℝ) : bcU (t + s) = bcU t * bcU s := by
  ext f k
  change (bcU (t + s) : L2PNat →L[ℂ] L2PNat) f k = (bcU t : L2PNat →L[ℂ] L2PNat)
    ((bcU s : L2PNat →L[ℂ] L2PNat) f) k
  rw [bcU_apply, bcU_apply, bcU_apply, phase_add, mul_assoc]

theorem bcU_zero : bcU 0 = 1 := by
  ext f k
  change (bcU 0 : L2PNat →L[ℂ] L2PNat) f k = f k
  rw [bcU_apply, phase_zero, one_mul]

/-- `σ_t(a) = U_t a U_t^*`, a `⋆`-algebra automorphism of `B(ℓ²(ℕ+))`. -/
def bcEvol (t : ℝ) : (L2PNat →L[ℂ] L2PNat) ≃⋆ₐ[ℂ] (L2PNat →L[ℂ] L2PNat) :=
  Unitary.conjStarAlgAut ℂ _ (bcU t)

theorem bcEvol_apply (t : ℝ) (a : L2PNat →L[ℂ] L2PNat) :
    bcEvol t a = (bcU t : L2PNat →L[ℂ] L2PNat) * a * (star (bcU t) : L2PNat →L[ℂ] L2PNat) :=
  rfl

theorem bcEvol_zero (a : L2PNat →L[ℂ] L2PNat) : bcEvol 0 a = a := by
  rw [bcEvol, bcU_zero, map_one]; rfl

theorem bcEvol_add (t s : ℝ) (a : L2PNat →L[ℂ] L2PNat) :
    bcEvol (t + s) a = bcEvol t (bcEvol s a) := by
  rw [bcEvol, bcU_add, map_mul]; rfl

theorem norm_bcEvol (t : ℝ) (a : L2PNat →L[ℂ] L2PNat) : ‖bcEvol t a‖ = ‖a‖ := by
  rw [bcEvol_apply, mul_assoc, CStarRing.norm_mem_unitary_mul _ (bcU t).property,
    CStarRing.norm_mul_mem_unitary _ (Unitary.star_mem (bcU t).property)]

theorem phase_arithEnergy_mul (t : ℝ) (m n : ℕ+) :
    phase arithEnergy t (m * n) = phase arithEnergy t m * phase arithEnergy t n := by
  rw [phase, phase, phase, arithEnergy_mul, ← Complex.exp_add]
  congr 1; push_cast; ring

theorem phase_mul_phase_neg (t : ℝ) (k : ℕ+) :
    phase arithEnergy t k * phase arithEnergy (-t) k = 1 := by
  rw [← phase_add, add_neg_cancel, phase_zero]

theorem conj_phase (t : ℝ) (k : ℕ+) :
    conj (phase arithEnergy t k) = phase arithEnergy (-t) k := by
  rw [phase, phase, ← Complex.exp_conj, map_mul, Complex.conj_ofReal, Complex.conj_I]
  congr 1; push_cast; ring

/-- `σ_t(e(r)) = e(r)`. -/
theorem bcEvol_bcPhase (t : ℝ) (r : RatCircle) : bcEvol t (bcPhase r) = bcPhase r := by
  ext f k
  rw [bcEvol_apply, mul_apply_eq_comp, mul_apply_eq_comp, bcU_apply, bcPhase_apply,
    star_bcU_apply, bcPhase_apply]
  linear_combination (bcChar r k * f k) * phase_mul_phase_neg t k

/-- `σ_t(μ_n) = n^{it} μ_n`. -/
theorem bcEvol_bcIso (t : ℝ) (n : ℕ+) :
    bcEvol t (bcIso n) = phase arithEnergy t n • bcIso n := by
  ext f j
  rw [bcEvol_apply, mul_apply_eq_comp, mul_apply_eq_comp, bcU_apply,
    smul_apply, smul_apply, smul_eq_mul]
  rcases pnat_dvd_cases n j with ⟨k, rfl⟩ | hn
  · rw [bcIso_apply_mul, bcIso_apply_mul, star_bcU_apply, phase_arithEnergy_mul]
    linear_combination (phase arithEnergy t n * f k) * phase_mul_phase_neg t k
  · rw [bcIso_apply_of_not_dvd _ _ hn, bcIso_apply_of_not_dvd _ _ hn, mul_zero, mul_zero]

/-- `σ_t(μ_n^*) = n^{-it} μ_n^*`. -/
theorem bcEvol_bcIsoAdj (t : ℝ) (n : ℕ+) :
    bcEvol t (bcIso n).adjoint = phase arithEnergy (-t) n • (bcIso n).adjoint := by
  rw [← ContinuousLinearMap.star_eq_adjoint, map_star, bcEvol_bcIso, star_smul,
    ContinuousLinearMap.star_eq_adjoint, Complex.star_def, conj_phase]

theorem bcEvol_bcIso_one (t : ℝ) : bcEvol t (bcIso 1) = bcIso 1 := by
  rw [bcIso_one, map_one]

/-! ### Abstract layer: `BCRep` is closed under `μ_n ↦ n^{it} μ_n` -/

theorem star_phase_mul_phase (t : ℝ) (n : ℕ+) :
    star (phase arithEnergy t n) * phase arithEnergy t n = 1 := by
  rw [Complex.star_def, conj_phase, mul_comm, phase_mul_phase_neg]

theorem phase_mul_star_phase (t : ℝ) (n : ℕ+) :
    phase arithEnergy t n * star (phase arithEnergy t n) = 1 := by
  rw [mul_comm, star_phase_mul_phase]

namespace BCRep

variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
  (ρ : BCRep H)

theorem adjoint_smul (c : ℂ) (A : H →L[ℂ] H) : (c • A).adjoint = star c • A.adjoint := by
  rw [← ContinuousLinearMap.star_eq_adjoint, star_smul, ContinuousLinearMap.star_eq_adjoint]

omit [CompleteSpace H] in
theorem smul_mul_mul_smul (a b : ℂ) (X Y Z : H →L[ℂ] H) :
    (a • X) * Y * (b • Z) = (a * b) • (X * Y * Z) := by
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul, mul_comm b a]

/-- **Twisting a Bost–Connes representation**: `(e, n ↦ n^{it} μ_n)` satisfies all `BCRep`
relations again. This is the abstract content of "the time evolution respects the relations". -/
def twist (t : ℝ) : BCRep H where
  e := ρ.e
  μ n := phase arithEnergy t n • ρ.μ n
  e_zero := ρ.e_zero
  e_add := ρ.e_add
  adjoint_e := ρ.adjoint_e
  adjoint_μ_mul_μ n := by
    rw [adjoint_smul, smul_mul_smul_comm, star_phase_mul_phase, one_smul, ρ.adjoint_μ_mul_μ]
  μ_mul m n := by
    rw [smul_mul_smul_comm, ρ.μ_mul, phase_arithEnergy_mul]
  μ_mul_adjoint_comm m n h := by
    rw [adjoint_smul, smul_mul_smul_comm, smul_mul_smul_comm, ρ.μ_mul_adjoint_comm m n h,
      mul_comm]
  adjoint_μ_mul_e_mul_μ n r := by
    rw [adjoint_smul, smul_mul_mul_smul, star_phase_mul_phase, one_smul, ρ.adjoint_μ_mul_e_mul_μ]
  μ_mul_e_mul_adjoint n r := by
    rw [adjoint_smul, smul_mul_mul_smul, phase_mul_star_phase, one_smul, ρ.μ_mul_e_mul_adjoint]

theorem twist_e (t : ℝ) : (ρ.twist t).e = ρ.e := rfl

theorem twist_μ (t : ℝ) (n : ℕ+) : (ρ.twist t).μ n = phase arithEnergy t n • ρ.μ n := rfl

theorem twist_zero_μ (n : ℕ+) : (ρ.twist 0).μ n = ρ.μ n := by
  rw [twist_μ, phase_zero, one_smul]

theorem twist_twist_μ (t s : ℝ) (n : ℕ+) :
    ((ρ.twist s).twist t).μ n = (ρ.twist (t + s)).μ n := by
  rw [twist_μ, twist_μ, twist_μ, smul_smul, phase_add]

end BCRep

/-- On the regular representation the twist is the time evolution: `n^{it} μ_n = σ_t(μ_n)`. -/
theorem regular_twist_μ (t : ℝ) (n : ℕ+) :
    (BCRep.regular.twist t).μ n = bcEvol t (BCRep.regular.μ n) :=
  (bcEvol_bcIso t n).symm

/-! ### The generated `⋆`-subalgebra and its closure -/

/-- The generators `e(r)`, `μ_n` in `B(ℓ²(ℕ+))`. -/
def bcGen : Set (L2PNat →L[ℂ] L2PNat) := Set.range bcPhase ∪ Set.range bcIso

/-- The `⋆`-subalgebra of `B(ℓ²(ℕ+))` generated by `e(r)`, `μ_n`: the image of the regular
representation, **not** the universal Bost–Connes algebra. -/
def bcAlg : StarSubalgebra ℂ (L2PNat →L[ℂ] L2PNat) := StarAlgebra.adjoin ℂ bcGen

theorem bcPhase_mem_bcAlg (r : RatCircle) : bcPhase r ∈ bcAlg :=
  StarAlgebra.subset_adjoin ℂ _ (Or.inl ⟨r, rfl⟩)

theorem bcIso_mem_bcAlg (n : ℕ+) : bcIso n ∈ bcAlg :=
  StarAlgebra.subset_adjoin ℂ _ (Or.inr ⟨n, rfl⟩)

theorem bcEvol_mem_bcAlg (t : ℝ) {a : L2PNat →L[ℂ] L2PNat} (ha : a ∈ bcAlg) :
    bcEvol t a ∈ bcAlg := by
  have hle : bcAlg.map (bcEvol t).toStarAlgHom ≤ bcAlg := by
    rw [bcAlg, StarAlgHom.map_adjoin]
    refine StarAlgebra.adjoin_le ?_
    rintro _ ⟨b, hb, rfl⟩
    rcases hb with ⟨r, rfl⟩ | ⟨n, rfl⟩
    · change bcEvol t (bcPhase r) ∈ _
      rw [bcEvol_bcPhase]; exact bcPhase_mem_bcAlg r
    · change bcEvol t (bcIso n) ∈ _
      rw [bcEvol_bcIso]; exact bcAlg.smul_mem (bcIso_mem_bcAlg n) _
  exact hle ⟨a, ha, rfl⟩

theorem isometry_bcEvol (t : ℝ) : Isometry (bcEvol t) :=
  AddMonoidHomClass.isometry_of_norm _ (norm_bcEvol t)

theorem bcEvol_mem_bcAlg_closure (t : ℝ) {a : L2PNat →L[ℂ] L2PNat}
    (ha : a ∈ bcAlg.topologicalClosure) : bcEvol t a ∈ bcAlg.topologicalClosure := by
  rw [← SetLike.mem_coe, StarSubalgebra.topologicalClosure_coe] at ha ⊢
  exact map_mem_closure (isometry_bcEvol t).continuous ha fun b hb => bcEvol_mem_bcAlg t hb

/-! ### Norm continuity on the closure -/

theorem continuous_bcEvol_bcPhase (r : RatCircle) : Continuous fun t => bcEvol t (bcPhase r) := by
  simp only [bcEvol_bcPhase]; exact continuous_const

/-- `‖σ_t(μ_n) - μ_n‖ → 0`: `t ↦ n^{it} μ_n` is norm continuous. -/
theorem continuous_bcEvol_bcIso (n : ℕ+) : Continuous fun t => bcEvol t (bcIso n) := by
  simp only [bcEvol_bcIso]; exact (continuous_phase arithEnergy n).smul continuous_const

/-- The elements on which `t ↦ σ_t(a)` is norm continuous form a `⋆`-subalgebra. -/
def bcContSub : StarSubalgebra ℂ (L2PNat →L[ℂ] L2PNat) where
  carrier := {a | Continuous fun t => bcEvol t a}
  mul_mem' {a b} ha hb := by
    simp only [Set.mem_ofPred_eq, map_mul] at ha hb ⊢; exact ha.mul hb
  add_mem' {a b} ha hb := by
    simp only [Set.mem_ofPred_eq, map_add] at ha hb ⊢; exact ha.add hb
  algebraMap_mem' c := by
    simp only [Set.mem_ofPred_eq, AlgHomClass.commutes]
    exact (continuous_const : Continuous fun _ : ℝ => algebraMap ℂ (L2PNat →L[ℂ] L2PNat) c)
  star_mem' {a} ha := by
    simp only [Set.mem_ofPred_eq, map_star] at ha ⊢; exact ha.star

theorem isClosed_bcContSub : IsClosed (bcContSub : Set (L2PNat →L[ℂ] L2PNat)) := by
  refine isClosed_of_closure_subset fun a ha => ?_
  refine continuous_of_uniform_approx_of_continuous fun u hu => ?_
  obtain ⟨ε, hε, hεu⟩ := Metric.mem_uniformity_dist.mp hu
  obtain ⟨b, hb, hab⟩ := Metric.mem_closure_iff.mp ha ε hε
  refine ⟨_, hb, fun t => hεu ?_⟩
  rw [(isometry_bcEvol t).dist_eq]; exact hab

/-- On the norm closure of the generated `⋆`-subalgebra, `t ↦ σ_t(a)` is norm continuous. -/
theorem continuous_bcEvol_of_mem_closure {a : L2PNat →L[ℂ] L2PNat}
    (ha : a ∈ bcAlg.topologicalClosure) : Continuous fun t => bcEvol t a := by
  have hle : bcAlg ≤ bcContSub := by
    refine StarAlgebra.adjoin_le ?_
    rintro _ (⟨r, rfl⟩ | ⟨n, rfl⟩)
    · exact continuous_bcEvol_bcPhase r
    · exact continuous_bcEvol_bcIso n
  exact StarSubalgebra.topologicalClosure_minimal hle isClosed_bcContSub ha

/-! ### The KMS state at `β > 1` -/

open scoped ComplexOrder

/-- `ε_k`. -/
def bcBasis (k : ℕ+) : L2PNat := lp.single 2 k 1

theorem bcBasis_apply_self (k : ℕ+) : bcBasis k k = 1 := lp.single_apply_self _ _ _

theorem bcBasis_apply_ne {k j : ℕ+} (h : j ≠ k) : bcBasis k j = 0 := lp.single_apply_ne _ _ _ h

theorem norm_bcBasis (k : ℕ+) : ‖bcBasis k‖ = 1 := by
  rw [bcBasis, lp.norm_single (by norm_num), norm_one]

theorem bcBasis_ext {f : L2PNat} {c : ℂ} {k : ℕ+} (h : ∀ j, f j = if j = k then c else 0) :
    f = c • bcBasis k := by
  ext j
  rw [h, smul_apply, smul_eq_mul]
  by_cases hj : j = k
  · rw [ite_eq_left hj, hj, bcBasis_apply_self, mul_one]
  · rw [ite_eq_right hj, bcBasis_apply_ne hj, mul_zero]

theorem bcPhase_basis (r : RatCircle) (k : ℕ+) : bcPhase r (bcBasis k) = bcChar r k • bcBasis k :=
  bcBasis_ext fun j => by
    rw [bcPhase_apply]
    by_cases hj : j = k
    · rw [ite_eq_left hj, hj, bcBasis_apply_self, mul_one]
    · rw [ite_eq_right hj, bcBasis_apply_ne hj, mul_zero]

theorem bcIso_basis (n k : ℕ+) : bcIso n (bcBasis k) = bcBasis (n * k) := by
  have := bcBasis_ext (f := bcIso n (bcBasis k)) (c := 1) (k := n * k) fun j => by
    rcases pnat_dvd_cases n j with ⟨k', rfl⟩ | hn
    · rw [bcIso_apply_mul]
      by_cases h : k' = k
      · rw [h, bcBasis_apply_self, ite_eq_left rfl]
      · rw [bcBasis_apply_ne h, ite_eq_right fun h' => h (mul_left_cancel h')]
    · rw [bcIso_apply_of_not_dvd _ _ hn, ite_eq_right]
      rintro rfl; exact hn ⟨k, rfl⟩
  rw [this, one_smul]

theorem bcIsoAdj_basis_mul (n k : ℕ+) : (bcIso n).adjoint (bcBasis (n * k)) = bcBasis k := by
  rw [adjoint_bcIso]
  have := bcBasis_ext (f := bcIsoAdj n (bcBasis (n * k))) (c := 1) (k := k) fun j => by
    rw [bcIsoAdj_apply]
    by_cases h : j = k
    · rw [h, bcBasis_apply_self, ite_eq_left rfl]
    · rw [bcBasis_apply_ne fun h' => h (mul_left_cancel h'), ite_eq_right h]
  rw [this, one_smul]

theorem bcIsoAdj_basis_of_not_dvd {n j : ℕ+} (hn : ¬ n ∣ j) :
    (bcIso n).adjoint (bcBasis j) = 0 := by
  rw [adjoint_bcIso]
  ext k
  rw [bcIsoAdj_apply, bcBasis_apply_ne fun h => hn ⟨k, h.symm⟩]
  rfl

theorem star_bcU_basis (t : ℝ) (k : ℕ+) :
    (star (bcU t) : L2PNat →L[ℂ] L2PNat) (bcBasis k) = phase arithEnergy (-t) k • bcBasis k :=
  bcBasis_ext fun j => by
    rw [star_bcU_apply]
    by_cases hj : j = k
    · rw [ite_eq_left hj, hj, bcBasis_apply_self, mul_one]
    · rw [ite_eq_right hj, bcBasis_apply_ne hj, mul_zero]

/-- `Z(β) = ∑_{n ≥ 1} n^{-β}`, defined as the sum of the series (no `ζ` is used). -/
def bcPartition (β : ℝ) : ℝ := ∑' n : ℕ+, ((n : ℕ) : ℝ) ^ (-β)

theorem summable_rpow_neg {β : ℝ} (hβ : 1 < β) :
    Summable fun n : ℕ+ => ((n : ℕ) : ℝ) ^ (-β) :=
  summable_pnat_iff_summable_nat.mpr (Real.summable_nat_rpow.mpr (by linarith))

theorem bcPartition_pos {β : ℝ} (hβ : 1 < β) : 0 < bcPartition β :=
  (summable_rpow_neg hβ).tsum_pos (fun _ => by positivity) 1 (by simp)

/-- The weight `n^{-β} / Z(β)`. -/
def bcWeight (β : ℝ) (n : ℕ+) : ℝ := ((n : ℕ) : ℝ) ^ (-β) / bcPartition β

theorem bcWeight_nonneg (β : ℝ) (n : ℕ+) : 0 ≤ bcWeight β n := by
  unfold bcWeight bcPartition
  exact div_nonneg (by positivity) (tsum_nonneg fun _ => by positivity)

theorem summable_bcWeight {β : ℝ} (hβ : 1 < β) : Summable (bcWeight β) :=
  (summable_rpow_neg hβ).div_const _

theorem tsum_bcWeight {β : ℝ} (hβ : 1 < β) : ∑' n, bcWeight β n = 1 := by
  rw [show bcWeight β = fun n : ℕ+ => ((n : ℕ) : ℝ) ^ (-β) / bcPartition β from rfl, tsum_div_const,
    ← bcPartition, div_self (bcPartition_pos hβ).ne']

theorem bcWeight_mul (β : ℝ) (m n : ℕ+) :
    bcWeight β (m * n) = ((m : ℕ) : ℝ) ^ (-β) * bcWeight β n := by
  rw [bcWeight, bcWeight, PNat.mul_coe, Nat.cast_mul, Real.mul_rpow (by positivity)
    (by positivity), mul_div_assoc]

theorem norm_diag_le (a : L2PNat →L[ℂ] L2PNat) (n : ℕ+) : ‖a (bcBasis n) n‖ ≤ ‖a‖ :=
  (lp.norm_apply_le_norm (by norm_num) _ n).trans
    ((a.le_opNorm _).trans (by rw [norm_bcBasis, mul_one]))

theorem summable_kms {β : ℝ} (hβ : 1 < β) (a : L2PNat →L[ℂ] L2PNat) :
    Summable fun n => (bcWeight β n : ℂ) * a (bcBasis n) n :=
  Summable.of_norm_bounded ((summable_bcWeight hβ).mul_right ‖a‖) fun n => by
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (bcWeight_nonneg β n)]
    exact mul_le_mul_of_nonneg_left (norm_diag_le a n) (bcWeight_nonneg β n)

/-- **The KMS state** `ω_β(a) = Z(β)^{-1} ∑_n n^{-β} ⟨ε_n, a ε_n⟩` for `β > 1`. -/
def kmsState {β : ℝ} (hβ : 1 < β) : (L2PNat →L[ℂ] L2PNat) →L[ℂ] ℂ :=
  LinearMap.mkContinuous
    { toFun a := ∑' n, (bcWeight β n : ℂ) * a (bcBasis n) n
      map_add' a b := by
        rw [← (summable_kms hβ a).tsum_add (summable_kms hβ b)]
        refine tsum_congr fun n => ?_
        rw [add_apply, add_apply, mul_add]
      map_smul' c a := by
        rw [RingHom.id_apply, smul_eq_mul, ← tsum_mul_left]
        refine tsum_congr fun n => ?_
        rw [smul_apply, smul_apply, smul_eq_mul]; ring }
    1 (fun a => by
      change ‖∑' n, (bcWeight β n : ℂ) * a (bcBasis n) n‖ ≤ 1 * ‖a‖
      refine tsum_of_norm_bounded ((summable_bcWeight hβ).hasSum.mul_right ‖a‖) (fun n => ?_)
        |>.trans (by rw [tsum_bcWeight hβ])
      rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (bcWeight_nonneg β n)]
      exact mul_le_mul_of_nonneg_left (norm_diag_le a n) (bcWeight_nonneg β n))

theorem kmsState_apply {β : ℝ} (hβ : 1 < β) (a : L2PNat →L[ℂ] L2PNat) :
    kmsState hβ a = ∑' n, (bcWeight β n : ℂ) * a (bcBasis n) n := rfl

theorem kmsState_one {β : ℝ} (hβ : 1 < β) : kmsState hβ 1 = 1 := by
  rw [kmsState_apply]
  simp only [one_apply_eq_self, bcBasis_apply_self, mul_one]
  rw [← Complex.ofReal_tsum, tsum_bcWeight hβ, Complex.ofReal_one]

theorem diag_eq_inner (a : L2PNat →L[ℂ] L2PNat) (n : ℕ+) :
    a (bcBasis n) n = ⟪bcBasis n, a (bcBasis n)⟫_ℂ := by
  rw [bcBasis, lp.inner_single_left]
  simp

/-- Positivity: `ω_β(a^* a) ≥ 0`. -/
theorem kmsState_star_mul_self_nonneg {β : ℝ} (hβ : 1 < β) (a : L2PNat →L[ℂ] L2PNat) :
    0 ≤ kmsState hβ (star a * a) := by
  have h : ∀ n, (bcWeight β n : ℂ) * (star a * a) (bcBasis n) n =
      ((bcWeight β n * ‖a (bcBasis n)‖ ^ 2 : ℝ) : ℂ) := fun n => by
    rw [diag_eq_inner, mul_apply_eq_comp, ContinuousLinearMap.star_eq_adjoint,
      ContinuousLinearMap.adjoint_inner_right, inner_self_eq_norm_sq_to_K]
    push_cast; rfl
  rw [kmsState_apply, tsum_congr h, ← Complex.ofReal_tsum]
  exact Complex.zero_le_real.mpr
    (tsum_nonneg fun n => mul_nonneg (bcWeight_nonneg β n) (by positivity))

/-- `ω_β` is `σ_t`-invariant. -/
theorem kmsState_bcEvol {β : ℝ} (hβ : 1 < β) (t : ℝ) (a : L2PNat →L[ℂ] L2PNat) :
    kmsState hβ (bcEvol t a) = kmsState hβ a := by
  rw [kmsState_apply, kmsState_apply]
  refine tsum_congr fun n => ?_
  rw [bcEvol_apply, mul_apply_eq_comp, mul_apply_eq_comp, star_bcU_basis, map_smul, bcU_apply,
    smul_apply, smul_eq_mul]
  linear_combination ((bcWeight β n : ℂ) * a (bcBasis n) n) * phase_mul_phase_neg t n

/-- KMS condition on `e(r)` (`σ_{iβ}(e(r)) = e(r)`): `ω(e(r) B) = ω(B e(r))`. -/
theorem kms_bcPhase {β : ℝ} (hβ : 1 < β) (r : RatCircle) (B : L2PNat →L[ℂ] L2PNat) :
    kmsState hβ (bcPhase r * B) = kmsState hβ (B * bcPhase r) := by
  rw [kmsState_apply, kmsState_apply]
  refine tsum_congr fun n => ?_
  rw [mul_apply_eq_comp, mul_apply_eq_comp, bcPhase_apply, bcPhase_basis, map_smul, smul_apply,
    smul_eq_mul]

/-- KMS condition on `μ_m` (`σ_{iβ}(μ_m) = m^{-β} μ_m`): `ω(μ_m B) = m^{-β} ω(B μ_m)`. -/
theorem kms_bcIso {β : ℝ} (hβ : 1 < β) (m : ℕ+) (B : L2PNat →L[ℂ] L2PNat) :
    kmsState hβ (bcIso m * B) =
      ((((m : ℕ) : ℝ) ^ (-β) : ℝ) : ℂ) * kmsState hβ (B * bcIso m) := by
  rw [kmsState_apply, kmsState_apply, ← tsum_mul_left]
  have hσ := mul_left_injective_pnat m
  have : (fun n => (bcWeight β n : ℂ) * (bcIso m * B) (bcBasis n) n) =
      Function.extend (fun k => m * k)
        (fun k => ((((m : ℕ) : ℝ) ^ (-β) : ℝ) : ℂ) *
          ((bcWeight β k : ℂ) * (B * bcIso m) (bcBasis k) k)) 0 := by
    funext j
    rcases pnat_dvd_cases m j with ⟨k, rfl⟩ | hn
    · rw [hσ.extend_apply, mul_apply_eq_comp, mul_apply_eq_comp, bcIso_apply_mul, bcIso_basis,
        bcWeight_mul]
      push_cast; ring
    · rw [Function.extend_apply' _ _ _ (fun ⟨k, hk⟩ => hn ⟨k, hk.symm⟩), mul_apply_eq_comp,
        bcIso_apply_of_not_dvd _ _ hn, mul_zero]
      rfl
  rw [this, tsum_extend_zero hσ]

/-- KMS condition on `μ_m^*` (`σ_{iβ}(μ_m^*) = m^{β} μ_m^*`): `ω(μ_m^* B) = m^{β} ω(B μ_m^*)`. -/
theorem kms_bcIsoAdj {β : ℝ} (hβ : 1 < β) (m : ℕ+) (B : L2PNat →L[ℂ] L2PNat) :
    kmsState hβ ((bcIso m).adjoint * B) =
      ((((m : ℕ) : ℝ) ^ β : ℝ) : ℂ) * kmsState hβ (B * (bcIso m).adjoint) := by
  have hσ := mul_left_injective_pnat m
  have hm : (((m : ℕ) : ℝ) ^ β : ℝ) * ((m : ℕ) : ℝ) ^ (-β) = 1 := by
    rw [← Real.rpow_add (by positivity), add_neg_cancel, Real.rpow_zero]
  have : (fun n => (bcWeight β n : ℂ) * (B * (bcIso m).adjoint) (bcBasis n) n) =
      Function.extend (fun k => m * k)
        (fun k => ((((m : ℕ) : ℝ) ^ (-β) : ℝ) : ℂ) *
          ((bcWeight β k : ℂ) * ((bcIso m).adjoint * B) (bcBasis k) k)) 0 := by
    funext j
    rcases pnat_dvd_cases m j with ⟨k, rfl⟩ | hn
    · rw [hσ.extend_apply, mul_apply_eq_comp, mul_apply_eq_comp, bcIsoAdj_basis_mul, adjoint_bcIso,
        bcIsoAdj_apply, bcWeight_mul]
      push_cast; ring
    · rw [Function.extend_apply' _ _ _ (fun ⟨k, hk⟩ => hn ⟨k, hk.symm⟩), mul_apply_eq_comp,
        bcIsoAdj_basis_of_not_dvd hn, map_zero]
      simp
  rw [kmsState_apply hβ (B * _), this, tsum_extend_zero hσ, tsum_mul_left, ← mul_assoc,
    ← Complex.ofReal_mul, hm, Complex.ofReal_one, one_mul, kmsState_apply]

/-- KMS condition on monomials `μ_n e(r) μ_m^*`
(`σ_{iβ}(μ_n e(r) μ_m^*) = n^{-β} m^{β} μ_n e(r) μ_m^*`). -/
theorem kms_monomial {β : ℝ} (hβ : 1 < β) (n m : ℕ+) (r : RatCircle) (B : L2PNat →L[ℂ] L2PNat) :
    kmsState hβ (bcIso n * bcPhase r * (bcIso m).adjoint * B) =
      ((((n : ℕ) : ℝ) ^ (-β) * ((m : ℕ) : ℝ) ^ β : ℝ) : ℂ) *
        kmsState hβ (B * (bcIso n * bcPhase r * (bcIso m).adjoint)) := by
  rw [mul_assoc, mul_assoc, kms_bcIso, mul_assoc, kms_bcPhase, mul_assoc,
    mul_assoc (bcIso m).adjoint, kms_bcIsoAdj]
  simp only [mul_assoc]
  push_cast; ring

/-- Check: `ω_β(μ_n μ_n^*) = n^{-β}`, i.e. `ω_β(π(π_n)) = n^{-β}`. -/
theorem kmsState_bcIso_mul_adjoint {β : ℝ} (hβ : 1 < β) (n : ℕ+) :
    kmsState hβ (bcIso n * (bcIso n).adjoint) = ((((n : ℕ) : ℝ) ^ (-β) : ℝ) : ℂ) := by
  rw [kms_bcIso, adjoint_bcIso_mul_bcIso, kmsState_one, mul_one]

end ATNP
