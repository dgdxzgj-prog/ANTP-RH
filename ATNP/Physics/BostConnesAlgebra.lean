module

public import ATNP.Physics.ArithmeticHamiltonian
public import Mathlib.Algebra.Star.StarAlgHom
public import Mathlib.Algebra.Star.Unitary
public import Mathlib.Analysis.InnerProductSpace.Adjoint
public import Mathlib.Analysis.InnerProductSpace.l2Space
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle

@[expose] public section

/-!
# Bost–Connes relations in the regular representation (Month 06 · Week 01)

Two layers, kept separate.

1. **Group algebra.** `ℂ[ℚ/ℤ] = AddMonoidAlgebra ℂ RatCircle` (`BCGroupAlg`) with the involution
   `(∑ a_r e(r))^* = ∑ conj(a_r) e(-r)` (`bcInstStarRing`, `star_single`); `e(r)^* e(r) = 1`
   (`star_single_mul_self`); the Month 05 Hecke idempotent is self-adjoint (`star_heckeProj`).
   Mathlib `v4.37.0` has no star structure on `AddMonoidAlgebra`. The construction follows the
   route of TauCeti `TauCeti/Algebra/MonoidAlgebra/Star.lean :: MonoidAlgebra.instStarRing`
   (multiplicative version), specialised here to `ℂ[ℚ/ℤ]` so that no global instance on
   `AddMonoidAlgebra` is added. It is not an original result of this project.
2. **Regular representation on `ℓ²(ℕ+)`** (`L2PNat`, Month 05). `bcPhase r`:
   `e(r) ε_k = e^{2πikr} ε_k` (character `ratChar : ℚ/ℤ → S¹`); `bcIso n`: `μ_n ε_k = ε_{nk}`;
   `bcIsoAdj n`: `(μ_n^* f)(k) = f(nk)`, with `adjoint_bcIso`. Proved relations:
   `μ_n^* μ_n = 1`, `μ_m μ_n = μ_{mn}`, `μ_m μ_n^* = μ_n^* μ_m` for coprime `m, n`,
   `e(r) e(s) = e(r + s)`, `e(r)^* = e(-r)`, `μ_n^* e(r) μ_n = e(nr)`, and
   `μ_n e(r) μ_n^* = (1/n) ∑_{ns=r} e(s)` (`bcIso_mul_bcPhase_mul_adjoint`, via orthogonality of
   characters on a fibre). `μ_2 μ_2^* ≠ 1`: the `μ_n` are isometries, not unitaries.
   `bcRegular : ℂ[ℚ/ℤ] →⋆ₐ[ℂ] B(ℓ²(ℕ+))` and `μ_n μ_n^* = bcRegular (heckeProj n)`.
3. **Interface.** `BCRep H` bundles operators with these relations; `BCRep.regular` shows it is
   inhabited. It is a definition, not an axiom, and no theorem assumes it.

**Boundary.** Everything in layer 2 is about **one** concrete representation. The operators
generate a `⋆`-subalgebra of `B(ℓ²(ℕ+))`; this is the image of the regular representation, **not**
the universal Bost–Connes C*-algebra, and faithfulness of the regular representation is not
stated. There is no time evolution and no KMS state here.
-/

noncomputable section
namespace ATNP
open AddMonoidAlgebra

/-- `ℂ[ℚ/ℤ]`. -/
abbrev BCGroupAlg := AddMonoidAlgebra ℂ RatCircle

/-- `(∑ a_r e(r))^* = ∑ conj(a_r) e(-r)` (TauCeti route, specialised). -/
instance bcInstStar : Star BCGroupAlg where
  star x := ofCoeff ((x.coeff.mapRange star (star_zero ℂ)).equivMapDomain (Equiv.neg RatCircle))

@[simp]
theorem coeff_star (x : BCGroupAlg) (r : RatCircle) : (star x).coeff r = star (x.coeff (-r)) :=
  (rfl)

@[simp]
theorem star_single (r : RatCircle) (a : ℂ) :
    star (single r a : BCGroupAlg) = single (-r) (star a) := by
  classical
  ext s
  rw [coeff_star, coeff_single, coeff_single, Finsupp.single_apply, Finsupp.single_apply]
  by_cases h : r = -s <;> simp [h, neg_eq_iff_eq_neg]

instance bcInstInvolutiveStar : InvolutiveStar BCGroupAlg where
  star_involutive x := by ext g; simp

instance bcInstStarAddMonoid : StarAddMonoid BCGroupAlg where
  star_add x y := by ext g; simp

instance bcInstStarRing : StarRing BCGroupAlg where
  star_add := star_add
  star_mul x y := by
    induction x using induction_linear with
    | zero => simp
    | add x x' hx hx' => simp only [add_mul, star_add, hx, hx', mul_add]
    | single g r =>
      induction y using induction_linear with
      | zero => simp
      | add y y' hy hy' => simp only [mul_add, star_add, hy, hy', add_mul]
      | single h s => simp [single_mul_single, add_comm, mul_comm]

instance bcInstStarModule : StarModule ℂ BCGroupAlg where
  star_smul a x := by ext g; simp

theorem star_single_mul_self (r : RatCircle) :
    star (single r 1 : BCGroupAlg) * single r 1 = 1 := by
  simp [single_mul_single, one_def]

theorem star_single_zero : star (single 0 1 : BCGroupAlg) = single 0 1 := by simp

theorem star_heckeSum (n : ℕ+) : star (heckeSum n) = heckeSum n := by
  rw [heckeSum, star_sum]
  refine Finset.sum_equiv (Equiv.neg RatCircle) (fun s => ?_) (fun s _ => ?_)
  · simp [mem_torsionFinset]
  · simp

theorem star_heckeProj (n : ℕ+) : star (heckeProj n) = heckeProj n := by
  rw [heckeProj, star_smul, star_heckeSum, star_inv₀, Complex.star_def, Complex.conj_natCast]

/-! ### Character -/

open Real in
theorem periodic_ratExp : Function.Periodic (fun q : ℚ => Circle.exp (2 * π * q)) 1 := by
  intro q
  simp only [Rat.cast_add, Rat.cast_one, mul_add, mul_one, Circle.exp_add, Circle.exp_two_pi,
    mul_one]

/-- `r ↦ e^{2πir}` on `ℚ/ℤ`. -/
def ratChar : RatCircle → Circle := periodic_ratExp.lift

open Real in
theorem ratChar_coe (q : ℚ) : ratChar q = Circle.exp (2 * π * q) := rfl

theorem ratChar_add (r s : RatCircle) : ratChar (r + s) = ratChar r * ratChar s := by
  induction r using QuotientAddGroup.induction_on with
  | H x =>
  induction s using QuotientAddGroup.induction_on with
  | H y =>
    rw [← AddCircle.coe_add, ratChar_coe, ratChar_coe, ratChar_coe, Rat.cast_add, mul_add,
      Circle.exp_add]

@[simp]
theorem ratChar_zero : ratChar 0 = 1 := by
  rw [← QuotientAddGroup.mk_zero, ratChar_coe]; simp

theorem ratChar_neg (r : RatCircle) : ratChar (-r) = (ratChar r)⁻¹ := by
  rw [eq_inv_iff_mul_eq_one, ← ratChar_add, neg_add_cancel, ratChar_zero]

theorem ratChar_eq_one_iff {r : RatCircle} : ratChar r = 1 ↔ r = 0 := by
  induction r using QuotientAddGroup.induction_on with
  | H x =>
    rw [ratChar_coe, Circle.exp_eq_one, AddCircle.coe_eq_zero_iff]
    constructor
    · rintro ⟨m, hm⟩
      refine ⟨m, ?_⟩
      have : (x : ℝ) = m := by
        have hπ : (2 * Real.pi) ≠ 0 := by positivity
        apply mul_left_cancel₀ hπ; rw [hm]; ring
      simp only [zsmul_eq_mul, mul_one]
      exact_mod_cast this.symm
    · rintro ⟨m, hm⟩
      refine ⟨m, ?_⟩
      simp only [zsmul_eq_mul, mul_one] at hm
      rw [← hm]; push_cast; ring

/-- The multiplier of `e(r)` on `ε_k`: `e^{2πikr}`. -/
def bcChar (r : RatCircle) (k : ℕ+) : ℂ := (ratChar ((k : ℕ) • r) : ℂ)

theorem norm_bcChar (r : RatCircle) (k : ℕ+) : ‖bcChar r k‖ = 1 := by simp [bcChar]

theorem bcChar_add (r s : RatCircle) (k : ℕ+) :
    bcChar (r + s) k = bcChar r k * bcChar s k := by
  simp [bcChar, ratChar_add]

theorem conj_bcChar (r : RatCircle) (k : ℕ+) :
    (starRingEnd ℂ) (bcChar r k) = bcChar (-r) k := by
  rw [bcChar, bcChar, smul_neg, ratChar_neg, Circle.coe_inv_eq_conj]

/-! ### Operators on `ℓ²(ℕ+)` -/

open scoped ENNReal ComplexConjugate InnerProductSpace

section Diag

variable (c : ℕ+ → ℂ) (hc : ∀ k, ‖c k‖ = 1)
include hc

theorem memℓp_unitMul (f : L2PNat) : Memℓp (fun k => c k * f k) 2 := by
  rw [memℓp_gen_iff two_toReal_pos]
  have := (memℓp_gen_iff two_toReal_pos).mp (lp.memℓp f)
  simpa [hc] using this

/-- Multiplication by a unimodular sequence. -/
def unitMul : L2PNat →L[ℂ] L2PNat :=
  LinearMap.mkContinuous
    { toFun f := ⟨fun k => c k * f k, memℓp_unitMul c hc f⟩
      map_add' f g := by ext k; simp [mul_add]
      map_smul' a f := by ext k; simp; ring }
    1 (fun f => by
      rw [one_mul]; apply le_of_eq
      change ‖(⟨fun k => c k * f k, memℓp_unitMul c hc f⟩ : L2PNat)‖ = ‖f‖
      rw [lp.norm_eq_tsum_rpow two_toReal_pos, lp.norm_eq_tsum_rpow two_toReal_pos]
      simp [hc])

theorem unitMul_apply (f : L2PNat) (k : ℕ+) : unitMul c hc f k = c k * f k := rfl

end Diag

/-- `e(r) ε_k = e^{2πikr} ε_k` in the regular representation. -/
def bcPhase (r : RatCircle) : L2PNat →L[ℂ] L2PNat := unitMul (bcChar r) (norm_bcChar r)

theorem bcPhase_apply (r : RatCircle) (f : L2PNat) (k : ℕ+) :
    bcPhase r f k = bcChar r k * f k := rfl

section Shift

variable {σ : ℕ+ → ℕ+} (hσ : Function.Injective σ)
include hσ

theorem norm_rpow_extend (f : ℕ+ → ℂ) :
    (fun j => ‖Function.extend σ f 0 j‖ ^ 2) =
      Function.extend σ (fun k => ‖f k‖ ^ 2) 0 := by
  funext j
  by_cases hj : ∃ k, σ k = j
  · obtain ⟨k, rfl⟩ := hj; simp [hσ.extend_apply]
  · simp [Function.extend_apply' _ _ _ hj]

theorem memℓp_extend (f : L2PNat) : Memℓp (Function.extend σ (fun k => f k) 0) 2 := by
  rw [memℓp_gen_iff two_toReal_pos]
  have h := (memℓp_gen_iff two_toReal_pos).mp (lp.memℓp f)
  norm_num at h ⊢
  rw [norm_rpow_extend hσ]
  exact (summable_extend_zero hσ).mpr h

theorem memℓp_comp (f : L2PNat) : Memℓp (fun k => f (σ k)) 2 := by
  rw [memℓp_gen_iff two_toReal_pos]
  exact ((memℓp_gen_iff two_toReal_pos).mp (lp.memℓp f)).comp_injective hσ

/-- Push-forward along an injection (`ε_k ↦ ε_{σ k}`). -/
def pushL2 : L2PNat →L[ℂ] L2PNat :=
  LinearMap.mkContinuous
    { toFun f := ⟨Function.extend σ (fun k => f k) 0, memℓp_extend hσ f⟩
      map_add' f g := by
        ext j
        by_cases hj : ∃ k, σ k = j
        · obtain ⟨k, rfl⟩ := hj; simp [hσ.extend_apply]
        · simp [Function.extend_apply' _ _ _ hj]
      map_smul' a f := by
        ext j
        by_cases hj : ∃ k, σ k = j
        · obtain ⟨k, rfl⟩ := hj; simp [hσ.extend_apply]
        · simp [Function.extend_apply' _ _ _ hj] }
    1 (fun f => by
      rw [one_mul]; apply le_of_eq
      change ‖(⟨_, memℓp_extend hσ f⟩ : L2PNat)‖ = ‖f‖
      rw [lp.norm_eq_tsum_rpow two_toReal_pos, lp.norm_eq_tsum_rpow two_toReal_pos]
      norm_num
      rw [norm_rpow_extend hσ, tsum_extend_zero hσ])

theorem pushL2_apply_self (f : L2PNat) (k : ℕ+) : pushL2 hσ f (σ k) = f k :=
  hσ.extend_apply _ _ _

theorem pushL2_apply_of_not_mem (f : L2PNat) {j : ℕ+} (hj : ¬∃ k, σ k = j) :
    pushL2 hσ f j = 0 :=
  Function.extend_apply' _ _ _ hj

/-- Pull-back along an injection (`f ↦ f ∘ σ`). -/
def pullL2 : L2PNat →L[ℂ] L2PNat :=
  LinearMap.mkContinuous
    { toFun f := ⟨fun k => f (σ k), memℓp_comp hσ f⟩
      map_add' f g := rfl
      map_smul' a f := rfl }
    1 (fun f => by
      rw [one_mul]
      change ‖(⟨_, memℓp_comp hσ f⟩ : L2PNat)‖ ≤ ‖f‖
      rw [lp.norm_eq_tsum_rpow two_toReal_pos, lp.norm_eq_tsum_rpow two_toReal_pos]
      have h := (memℓp_gen_iff two_toReal_pos).mp (lp.memℓp f)
      exact Real.rpow_le_rpow (tsum_nonneg fun _ => by positivity)
        ((h.comp_injective hσ).tsum_le_tsum_of_inj σ hσ (fun _ _ => by positivity)
          (fun _ => le_rfl) h) (by norm_num))

theorem pullL2_apply (f : L2PNat) (k : ℕ+) : pullL2 hσ f k = f (σ k) := rfl

theorem inner_pushL2 (f g : L2PNat) : ⟪pushL2 hσ f, g⟫_ℂ = ⟪f, pullL2 hσ g⟫_ℂ := by
  rw [lp.inner_eq_tsum, lp.inner_eq_tsum]
  have : (fun j => ⟪pushL2 hσ f j, g j⟫_ℂ) =
      Function.extend σ (fun k => ⟪f k, pullL2 hσ g k⟫_ℂ) 0 := by
    funext j
    by_cases hj : ∃ k, σ k = j
    · obtain ⟨k, rfl⟩ := hj; rw [hσ.extend_apply, pushL2_apply_self, pullL2_apply]
    · rw [Function.extend_apply' _ _ _ hj, pushL2_apply_of_not_mem hσ f hj, inner_zero_left,
        Pi.zero_apply]
  rw [this, tsum_extend_zero hσ]

theorem adjoint_pushL2 : (pushL2 hσ).adjoint = pullL2 hσ := by
  refine ((ContinuousLinearMap.eq_adjoint_iff (pullL2 hσ) (pushL2 hσ)).mpr fun f g => ?_).symm
  rw [← inner_conj_symm, ← inner_pushL2 hσ g f, inner_conj_symm]

theorem pullL2_comp_pushL2 : pullL2 hσ * pushL2 hσ = 1 := by
  ext f k; exact pushL2_apply_self hσ f k

end Shift

theorem mul_left_injective_pnat (n : ℕ+) : Function.Injective (fun k : ℕ+ => n * k) :=
  fun _ _ h => mul_left_cancel h

/-- `μ_n ε_k = ε_{nk}`. -/
def bcIso (n : ℕ+) : L2PNat →L[ℂ] L2PNat := pushL2 (mul_left_injective_pnat n)

/-- `μ_n^* ε_k = [n ∣ k] ε_{k/n}`, i.e. `(μ_n^* f)(k) = f(nk)`. -/
def bcIsoAdj (n : ℕ+) : L2PNat →L[ℂ] L2PNat := pullL2 (mul_left_injective_pnat n)

theorem bcIso_apply_mul (n : ℕ+) (f : L2PNat) (k : ℕ+) : bcIso n f (n * k) = f k :=
  pushL2_apply_self _ f k

theorem bcIso_apply_of_not_dvd (n : ℕ+) (f : L2PNat) {j : ℕ+} (hj : ¬ n ∣ j) :
    bcIso n f j = 0 :=
  pushL2_apply_of_not_mem _ f (fun ⟨k, hk⟩ => hj ⟨k, hk.symm⟩)

theorem bcIsoAdj_apply (n : ℕ+) (f : L2PNat) (k : ℕ+) : bcIsoAdj n f k = f (n * k) := rfl

theorem adjoint_bcIso (n : ℕ+) : (bcIso n).adjoint = bcIsoAdj n := adjoint_pushL2 _

/-! ### Checks and isometry relations -/

theorem pnat_dvd_cases (n j : ℕ+) : (∃ k, j = n * k) ∨ ¬ n ∣ j := by
  by_cases h : n ∣ j
  · obtain ⟨k, hk⟩ := h; exact Or.inl ⟨k, hk⟩
  · exact Or.inr h

theorem bcIso_one : bcIso 1 = 1 := by
  ext f k
  have := bcIso_apply_mul 1 f k
  rw [one_mul] at this
  exact this

theorem bcIsoAdj_mul_bcIso (n : ℕ+) : bcIsoAdj n * bcIso n = 1 := pullL2_comp_pushL2 _

theorem adjoint_bcIso_mul_bcIso (n : ℕ+) : (bcIso n).adjoint * bcIso n = 1 := by
  rw [adjoint_bcIso, bcIsoAdj_mul_bcIso]

/-- `μ₂ μ₂^* ≠ 1`: `μ₂` is an isometry, not a unitary. -/
theorem bcIso_two_mul_adjoint_ne_one : bcIso 2 * (bcIso 2).adjoint ≠ 1 := by
  intro h
  have h1 := congrArg (fun T : L2PNat →L[ℂ] L2PNat => T (lp.single 2 1 (1 : ℂ)) 1) h
  simp only [mul_apply_eq_comp, one_apply_eq_self] at h1
  rw [bcIso_apply_of_not_dvd _ _ (by rw [PNat.dvd_iff]; norm_num), lp.single_apply_self] at h1
  exact zero_ne_one h1

theorem bcIso_mul (m n : ℕ+) : bcIso m * bcIso n = bcIso (m * n) := by
  ext f j
  rw [mul_apply_eq_comp]
  rcases pnat_dvd_cases m j with ⟨j', rfl⟩ | hm
  · rw [bcIso_apply_mul]
    rcases pnat_dvd_cases n j' with ⟨k, rfl⟩ | hn
    · rw [bcIso_apply_mul, ← mul_assoc, bcIso_apply_mul]
    · rw [bcIso_apply_of_not_dvd _ _ hn, bcIso_apply_of_not_dvd]
      intro h
      rw [PNat.dvd_iff, PNat.mul_coe, PNat.mul_coe] at h
      exact hn (PNat.dvd_iff.mpr ((Nat.mul_dvd_mul_iff_left m.pos).mp h))
  · rw [bcIso_apply_of_not_dvd _ _ hm, bcIso_apply_of_not_dvd]
    exact fun h => hm (dvd_trans (dvd_mul_right m n) h)

theorem bcIso_mul_adjoint_comm {m n : ℕ+} (h : Nat.Coprime m n) :
    bcIso m * (bcIso n).adjoint = (bcIso n).adjoint * bcIso m := by
  rw [adjoint_bcIso]
  ext f j
  rw [mul_apply_eq_comp, mul_apply_eq_comp, bcIsoAdj_apply]
  rcases pnat_dvd_cases m j with ⟨k, rfl⟩ | hm
  · rw [bcIso_apply_mul, bcIsoAdj_apply, mul_left_comm, bcIso_apply_mul]
  · rw [bcIso_apply_of_not_dvd _ _ hm, bcIso_apply_of_not_dvd]
    intro hd
    rw [PNat.dvd_iff, PNat.mul_coe] at hd
    exact hm (PNat.dvd_iff.mpr (h.dvd_of_dvd_mul_left hd))

@[simp]
theorem bcPhase_zero : bcPhase 0 = 1 := by
  ext f k; simp [bcPhase_apply, bcChar]

theorem bcPhase_add (r s : RatCircle) : bcPhase (r + s) = bcPhase r * bcPhase s := by
  ext f k
  rw [mul_apply_eq_comp, bcPhase_apply, bcPhase_apply, bcPhase_apply, bcChar_add,
    mul_assoc]

theorem adjoint_bcPhase (r : RatCircle) : (bcPhase r).adjoint = bcPhase (-r) := by
  refine ((ContinuousLinearMap.eq_adjoint_iff (bcPhase (-r)) (bcPhase r)).mpr fun f g => ?_).symm
  rw [lp.inner_eq_tsum, lp.inner_eq_tsum]
  refine tsum_congr fun k => ?_
  rw [bcPhase_apply, bcPhase_apply, RCLike.inner_apply', RCLike.inner_apply', map_mul, conj_bcChar,
    neg_neg]
  ring

/-! ### Cross relations -/

theorem bcChar_nsmul (n : ℕ+) (r : RatCircle) (k : ℕ+) :
    bcChar ((n : ℕ) • r) k = bcChar r (n * k) := by
  rw [bcChar, bcChar, smul_smul, PNat.mul_coe, mul_comm]

theorem bcIsoAdj_mul_bcPhase_mul_bcIso (n : ℕ+) (r : RatCircle) :
    bcIsoAdj n * bcPhase r * bcIso n = bcPhase ((n : ℕ) • r) := by
  ext f k
  rw [mul_apply_eq_comp, mul_apply_eq_comp, bcIsoAdj_apply,
    bcPhase_apply, bcIso_apply_mul, bcPhase_apply, bcChar_nsmul]

/-- `μ_n^* e(r) μ_n = e(nr)`. -/
theorem adjoint_bcIso_mul_bcPhase_mul_bcIso (n : ℕ+) (r : RatCircle) :
    (bcIso n).adjoint * bcPhase r * bcIso n = bcPhase ((n : ℕ) • r) := by
  rw [adjoint_bcIso, bcIsoAdj_mul_bcPhase_mul_bcIso]

theorem finite_fiber (n : ℕ+) (r : RatCircle) : {s : RatCircle | (n : ℕ) • s = r}.Finite :=
  Set.finite_of_ncard_ne_zero (by rw [ncard_fiber]; exact n.ne_zero)

/-- `{s ∈ ℚ/ℤ | n • s = r}` as a `Finset`. -/
noncomputable def fiberFinset (n : ℕ+) (r : RatCircle) : Finset RatCircle :=
  (finite_fiber n r).toFinset

theorem mem_fiberFinset {n : ℕ+} {r s : RatCircle} : s ∈ fiberFinset n r ↔ (n : ℕ) • s = r :=
  Set.Finite.mem_toFinset _

theorem card_fiberFinset (n : ℕ+) (r : RatCircle) : (fiberFinset n r).card = n := by
  rw [fiberFinset, ← Set.ncard_eq_toFinset_card _ (finite_fiber n r)]
  exact ncard_fiber n r

theorem fiberFinset_zero (n : ℕ+) : fiberFinset n 0 = torsionFinset n := by
  ext s; rw [mem_fiberFinset, mem_torsionFinset, mem_torsion]

theorem bcChar_torsionGen_ne_one {n j : ℕ+} (hj : ¬ n ∣ j) : bcChar (torsionGen n) j ≠ 1 := by
  intro h
  rw [bcChar, Circle.coe_eq_one, ratChar_eq_one_iff] at h
  apply hj
  rw [PNat.dvd_iff, ← addOrderOf_torsionGen n]
  exact addOrderOf_dvd_of_nsmul_eq_zero h

/-- Orthogonality on a fibre: `∑_{ns=r} e^{2πijs} = 0` when `n ∤ j`. -/
theorem sum_fiberFinset_bcChar_of_not_dvd {n j : ℕ+} (hj : ¬ n ∣ j) (r : RatCircle) :
    ∑ s ∈ fiberFinset n r, bcChar s j = 0 := by
  set S := ∑ s ∈ fiberFinset n r, bcChar s j
  have ht : (n : ℕ) • torsionGen n = 0 := by
    rw [← addOrderOf_torsionGen n]; exact addOrderOf_nsmul_eq_zero _
  have hS : S = S * bcChar (torsionGen n) j := by
    rw [Finset.sum_mul]
    refine (Finset.sum_equiv (Equiv.addRight (torsionGen n)) (fun s => ?_) (fun s _ => ?_)).symm
    · simp [mem_fiberFinset, ht]
    · simp [bcChar_add]
  have h1 := bcChar_torsionGen_ne_one hj
  have : S * (1 - bcChar (torsionGen n) j) = 0 := by rw [mul_sub, mul_one, ← hS, sub_self]
  rcases mul_eq_zero.mp this with h | h
  · exact h
  · exact absurd (sub_eq_zero.mp h).symm h1

/-- **The relation `μ_n e(r) μ_n^* = (1/n) ∑_{ns=r} e(s)`** in the regular representation. -/
theorem bcIso_mul_bcPhase_mul_adjoint (n : ℕ+) (r : RatCircle) :
    bcIso n * bcPhase r * (bcIso n).adjoint =
      ((n : ℂ)⁻¹) • ∑ s ∈ fiberFinset n r, bcPhase s := by
  rw [adjoint_bcIso]
  ext f j
  rw [mul_apply_eq_comp, mul_apply_eq_comp,
    smul_apply, sum_apply]
  simp only [smul_apply, sum_apply, smul_eq_mul, bcPhase_apply]
  rw [← Finset.sum_mul]
  rcases pnat_dvd_cases n j with ⟨k, rfl⟩ | hn
  · rw [bcIso_apply_mul, bcPhase_apply, bcIsoAdj_apply]
    have : ∀ s ∈ fiberFinset n r, bcChar s (n * k) = bcChar r k := fun s hs => by
      rw [← bcChar_nsmul, mem_fiberFinset.mp hs]
    rw [Finset.sum_congr rfl this, Finset.sum_const, card_fiberFinset, nsmul_eq_mul,
      ← mul_assoc, ← mul_assoc, inv_mul_cancel₀ (by exact_mod_cast n.ne_zero), one_mul]
  · rw [bcIso_apply_of_not_dvd _ _ hn, sum_fiberFinset_bcChar_of_not_dvd hn, zero_mul,
      mul_zero]

theorem bcIso_mul_adjoint (n : ℕ+) :
    bcIso n * (bcIso n).adjoint = ((n : ℂ)⁻¹) • ∑ s ∈ torsionFinset n, bcPhase s := by
  have := bcIso_mul_bcPhase_mul_adjoint n 0
  rwa [bcPhase_zero, mul_one, fiberFinset_zero] at this

/-! ### The regular `⋆`-representation of the group algebra -/

/-- `r ↦ e(r)` as a monoid hom from `Multiplicative (ℚ/ℤ)`. -/
def bcPhaseHom : Multiplicative RatCircle →* (L2PNat →L[ℂ] L2PNat) where
  toFun r := bcPhase r.toAdd
  map_one' := bcPhase_zero
  map_mul' r s := bcPhase_add r.toAdd s.toAdd

/-- The algebra hom `ℂ[ℚ/ℤ] → B(ℓ²(ℕ+))`, `e(r) ↦ bcPhase r`. -/
def bcRegularAlg : BCGroupAlg →ₐ[ℂ] (L2PNat →L[ℂ] L2PNat) :=
  AddMonoidAlgebra.lift ℂ (L2PNat →L[ℂ] L2PNat) RatCircle bcPhaseHom

theorem bcRegularAlg_single (r : RatCircle) (a : ℂ) :
    bcRegularAlg (single r a) = a • bcPhase r :=
  lift_single _ _ _

theorem bcRegularAlg_star (x : BCGroupAlg) : bcRegularAlg (star x) = star (bcRegularAlg x) := by
  induction x using induction_linear with
  | zero => simp
  | add x y hx hy => rw [star_add, map_add, map_add, hx, hy, star_add]
  | single r a =>
    rw [star_single, bcRegularAlg_single, bcRegularAlg_single, star_smul,
      ContinuousLinearMap.star_eq_adjoint, adjoint_bcPhase]

/-- The regular representation `ℂ[ℚ/ℤ] → B(ℓ²(ℕ+))` as a `⋆`-algebra hom. -/
def bcRegular : BCGroupAlg →⋆ₐ[ℂ] (L2PNat →L[ℂ] L2PNat) :=
  { bcRegularAlg with map_star' := bcRegularAlg_star }

theorem bcRegular_single (r : RatCircle) (a : ℂ) : bcRegular (single r a) = a • bcPhase r :=
  bcRegularAlg_single r a

theorem bcRegular_star (x : BCGroupAlg) : bcRegular (star x) = (bcRegular x).adjoint := by
  rw [map_star, ContinuousLinearMap.star_eq_adjoint]

/-- `μ_n μ_n^* = π(π_n)`, with `π_n` the Month 5 `heckeProj`. -/
theorem bcIso_mul_adjoint_eq_heckeProj (n : ℕ+) :
    bcIso n * (bcIso n).adjoint = bcRegular (heckeProj n) := by
  rw [bcIso_mul_adjoint, heckeProj, heckeSum, map_smul, map_sum]
  simp only [bcRegular_single, one_smul]

/-! ### Representation interface -/

/-- A **Bost–Connes representation** on a Hilbert space `H`: operators `e(r)` and `μ_n` satisfying
the relations proved above for the regular representation. This is a definition (a bundle of
data and relations), not an axiom; no theorem in this file takes it as a global hypothesis. -/
structure BCRep (H : Type*) [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H] where
  /-- `e(r)`, `r ∈ ℚ/ℤ`. -/
  e : RatCircle → H →L[ℂ] H
  /-- `μ_n`, `n ∈ ℕ+`. -/
  μ : ℕ+ → H →L[ℂ] H
  e_zero : e 0 = 1
  e_add : ∀ r s, e (r + s) = e r * e s
  adjoint_e : ∀ r, (e r).adjoint = e (-r)
  adjoint_μ_mul_μ : ∀ n, (μ n).adjoint * μ n = 1
  μ_mul : ∀ m n, μ m * μ n = μ (m * n)
  μ_mul_adjoint_comm : ∀ m n : ℕ+, Nat.Coprime m n → μ m * (μ n).adjoint = (μ n).adjoint * μ m
  adjoint_μ_mul_e_mul_μ : ∀ n r, (μ n).adjoint * e r * μ n = e ((n : ℕ) • r)
  μ_mul_e_mul_adjoint : ∀ n r,
    μ n * e r * (μ n).adjoint = ((n : ℂ)⁻¹) • ∑ s ∈ fiberFinset n r, e s

/-- The regular representation on `ℓ²(ℕ+)` is a `BCRep` (so the interface is inhabited). -/
def BCRep.regular : BCRep L2PNat where
  e := bcPhase
  μ := bcIso
  e_zero := bcPhase_zero
  e_add := bcPhase_add
  adjoint_e := adjoint_bcPhase
  adjoint_μ_mul_μ := adjoint_bcIso_mul_bcIso
  μ_mul := bcIso_mul
  μ_mul_adjoint_comm _ _ h := bcIso_mul_adjoint_comm h
  adjoint_μ_mul_e_mul_μ := adjoint_bcIso_mul_bcPhase_mul_bcIso
  μ_mul_e_mul_adjoint := bcIso_mul_bcPhase_mul_adjoint

end ATNP
