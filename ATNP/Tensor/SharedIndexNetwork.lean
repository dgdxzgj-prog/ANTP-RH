module

public import ATNP.Tensor.ArithmeticDivisibility

@[expose] public section

/-!
# The divisibility graph and shared indices (Month 07 · Week 02)

Everything is finite-dimensional.

1. **Divisibility graph `G_N`.** Vertices `1, …, N`; cover edges `a → b` with `b / a` prime
   (`coverEdge`). For `1 ≤ a` and `1 ≤ b ≤ N`, `a ∣ b` iff `b` is reachable from `a`
   (`dvd_iff_reflTransGen`, via `reflTransGen_mul` and `dvd_of_reflTransGen`).
2. **Instance `N = 12`.** The 14 cover edges (`coverEdges_twelve`, `card_coverEdges_twelve`, by
   `decide`); the three maximal chains `12 → 4 → 2 → 1`, `12 → 6 → 2 → 1`, `12 → 6 → 3 → 1` give the
   same map (`quotMap_twelve_chains`); path independence `12 → 4 → 2 = 12 → 6 → 2`
   (`quotMap_twelve_four_two_eq_six_two`); a hand-table check (`fiber_twelve_four_one`,
   `quotMap_twelve_four_one`).
3. **Shared indices.** For `a, b ∣ L` the square through `ℤ/gcd(a, b)` commutes
   (`quotMap_gcd_comm`), every common quotient factors through it (`quotMap_factor_gcd`), and the
   factorisation is unique because `r_{gcd ← a}` is surjective (`factor_gcd_unique`);
   `gcd(4, 6) = 2`, `gcd(4, 9) = 1` (`gcd_four_six`, `gcd_four_nine`); `r_{1 ← L}` is the total sum
   (`quotMap_one_apply`).

These are statements about the vector-level maps of Proposition A only; no partial trace and no
density matrix is involved. Everything is new this week (on top of `ArithmeticDivisibility`).

**Boundary.** No infinite tensor product, no limit, no `ζ`, no Euler factors, no `n^{-s}` weights,
no statement about the zeros of `ζ`.
-/

noncomputable section
namespace ATNP

open Finset Relation

/-! ### The divisibility graph `G_N` -/

/-- Cover edges of `G_N`: `a → b` when `1 ≤ a`, `b ≤ N`, `a ∣ b` and `b / a` is prime. -/
def coverEdge (N a b : ℕ) : Prop := 1 ≤ a ∧ b ≤ N ∧ a ∣ b ∧ (b / a).Prime

instance (N : ℕ) : DecidableRel (coverEdge N) := fun a b => by
  unfold coverEdge
  infer_instance

theorem dvd_of_reflTransGen {N a b : ℕ} (h : ReflTransGen (coverEdge N) a b) : a ∣ b := by
  induction h with
  | refl => exact dvd_refl a
  | tail _ e ih => exact ih.trans e.2.2.1

theorem reflTransGen_mul {N a : ℕ} (ha : 1 ≤ a) :
    ∀ k, 1 ≤ k → a * k ≤ N → ReflTransGen (coverEdge N) a (a * k) := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro hk1 hkN
    rcases Nat.lt_or_ge k 2 with hk | hk
    · rw [show k = 1 by omega, mul_one]
    · have hp := Nat.minFac_prime (by omega : k ≠ 1)
      have hpk := Nat.minFac_dvd k
      set p := k.minFac
      have hk' : k / p * p = k := Nat.div_mul_cancel hpk
      have hlt : k / p < k := Nat.div_lt_self (by omega) hp.one_lt
      have hpos : 0 < k / p := Nat.div_pos (Nat.le_of_dvd (by omega) hpk) hp.pos
      have hle : a * (k / p) ≤ N := le_trans (Nat.mul_le_mul_left a hlt.le) hkN
      refine ReflTransGen.tail (ih (k / p) hlt hpos hle) ⟨by nlinarith, hkN, ?_, ?_⟩
      · exact mul_dvd_mul_left a (Nat.div_dvd_of_dvd hpk)
      · have : a * k = a * (k / p) * p := by rw [mul_assoc, hk']
        rw [this, Nat.mul_div_cancel_left _ (by nlinarith)]
        exact hp

/-- **`G_N` generates divisibility**: for `1 ≤ a` and `1 ≤ b ≤ N`, `a ∣ b` iff `b` is reachable
from `a` along cover edges. -/
theorem dvd_iff_reflTransGen {N a b : ℕ} (ha : 1 ≤ a) (hb : 1 ≤ b) (hbN : b ≤ N) :
    a ∣ b ↔ ReflTransGen (coverEdge N) a b := by
  refine ⟨?_, dvd_of_reflTransGen⟩
  rintro ⟨k, rfl⟩
  refine reflTransGen_mul ha k ?_ hbN
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · omega
  · exact hk

/-! ### The instance `N = 12` -/

/-- **The 14 cover edges of `G_12`.** -/
theorem coverEdges_twelve :
    ((Finset.Icc 1 12 ×ˢ Finset.Icc 1 12).filter fun e => coverEdge 12 e.1 e.2) =
      {(1, 2), (1, 3), (1, 5), (1, 7), (1, 11), (2, 4), (2, 6), (2, 10), (3, 6), (3, 9),
        (4, 8), (4, 12), (5, 10), (6, 12)} := by
  decide

theorem card_coverEdges_twelve :
    ((Finset.Icc 1 12 ×ˢ Finset.Icc 1 12).filter fun e => coverEdge 12 e.1 e.2).card = 14 := by
  rw [coverEdges_twelve]
  rfl

/-- The three maximal chains from `12` to `1` give the same map `r_{1 ← 12}`. -/
theorem quotMap_twelve_chains (ψ : ZMod 12 → ℂ) :
    quotMap (by norm_num : 1 ∣ 2) (quotMap (by norm_num : 2 ∣ 4)
        (quotMap (by norm_num : 4 ∣ 12) ψ)) =
      quotMap (by norm_num : 1 ∣ 2) (quotMap (by norm_num : 2 ∣ 6)
        (quotMap (by norm_num : 6 ∣ 12) ψ)) ∧
    quotMap (by norm_num : 1 ∣ 2) (quotMap (by norm_num : 2 ∣ 6)
        (quotMap (by norm_num : 6 ∣ 12) ψ)) =
      quotMap (by norm_num : 1 ∣ 3) (quotMap (by norm_num : 3 ∣ 6)
        (quotMap (by norm_num : 6 ∣ 12) ψ)) := by
  simp only [quotMap_comp, and_self]

/-- **Path independence in `G_12`**: `12 → 4 → 2` and `12 → 6 → 2` give the same `r_{2 ← 12}`. -/
theorem quotMap_twelve_four_two_eq_six_two (ψ : ZMod 12 → ℂ) :
    quotMap (by norm_num : 2 ∣ 4) (quotMap (by norm_num : 4 ∣ 12) ψ) =
      quotMap (by norm_num : 2 ∣ 6) (quotMap (by norm_num : 6 ∣ 12) ψ) := by
  rw [quotMap_comp, quotMap_comp]

/-- **Hand table check**: the fibre of `r_{4 ← 12}` over `1` is `{1, 5, 9}`. -/
theorem fiber_twelve_four_one :
    (Finset.univ.filter fun x : ZMod 12 => ZMod.castHom (by norm_num : 4 ∣ 12) (ZMod 4) x = 1) =
      {1, 5, 9} := by
  decide

/-- Hand computation: `(r_{4 ← 12} ψ)(1) = ψ(1) + ψ(5) + ψ(9)`. -/
theorem quotMap_twelve_four_one (ψ : ZMod 12 → ℂ) :
    quotMap (by norm_num : 4 ∣ 12) ψ 1 = ψ 1 + ψ 5 + ψ 9 := by
  rw [quotMap_apply, ← Finset.sum_filter, fiber_twelve_four_one]
  rw [Finset.sum_insert (by decide), Finset.sum_pair (by decide), add_assoc]

/-! ### Shared indices: `gcd` -/

instance neZero_gcd {a b : ℕ} [NeZero a] : NeZero (Nat.gcd a b) :=
  ⟨(Nat.gcd_pos_of_pos_left b (Nat.pos_of_ne_zero (NeZero.ne a))).ne'⟩

section Gcd

variable {a b L : ℕ} [NeZero a] [NeZero b] [NeZero L]

/-- **Shared index**: for `a, b ∣ L` the square
`r_{g ← a} ∘ r_{a ← L} = r_{g ← b} ∘ r_{b ← L}`, `g = gcd(a, b)`, commutes. -/
theorem quotMap_gcd_comm (ha : a ∣ L) (hb : b ∣ L) (ψ : ZMod L → ℂ) :
    quotMap (Nat.gcd_dvd_left a b) (quotMap ha ψ) =
      quotMap (Nat.gcd_dvd_right a b) (quotMap hb ψ) := by
  rw [quotMap_comp, quotMap_comp]

omit [NeZero b] in
/-- **Universality of `gcd`**: every common quotient `ℤ/d` of `ℤ/a` and `ℤ/b` factors through
`ℤ/gcd(a, b)`. -/
theorem quotMap_factor_gcd {d : ℕ} (hda : d ∣ a) (hdb : d ∣ b) (ψ : ZMod a → ℂ) :
    quotMap hda ψ = quotMap (Nat.dvd_gcd hda hdb) (quotMap (Nat.gcd_dvd_left a b) ψ) := by
  rw [quotMap_comp]

omit [NeZero b] in
/-- **Uniqueness of the factorisation**: `r_{gcd ← a}` is surjective, so two maps that agree after
it agree. -/
theorem factor_gcd_unique {X : Type*} {F F' : (ZMod (Nat.gcd a b) → ℂ) → X}
    (hF : F ∘ quotMap (Nat.gcd_dvd_left a b) = F' ∘ quotMap (Nat.gcd_dvd_left a b)) : F = F' :=
  (quotMap_surjective (Nat.gcd_dvd_left a b)).injective_comp_right hF

end Gcd

/-- `4` and `6` share `ℤ/2`. -/
theorem gcd_four_six : Nat.gcd 4 6 = 2 := by decide

/-- `4` and `9` share only `ℤ/1`. -/
theorem gcd_four_nine : Nat.gcd 4 9 = 1 := by decide

/-- On `ℤ/1` the shared map is the total sum: `(r_{1 ← L} ψ)(0) = ∑_x ψ(x)`. -/
theorem quotMap_one_apply {L : ℕ} [NeZero L] (ψ : ZMod L → ℂ) :
    quotMap (one_dvd L) ψ 0 = ∑ x, ψ x := by
  rw [quotMap_apply]
  refine Finset.sum_congr rfl fun x _ => ?_
  simp only [Subsingleton.elim (ZMod.castHom (one_dvd L) (ZMod 1) x) 0, ite_true]

end ATNP
