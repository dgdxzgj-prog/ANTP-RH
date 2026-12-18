module

public import Mathlib.NumberTheory.Padics.PadicNumbers
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Algebra.BigOperators.Finprod

@[expose] public section

/-!
# Local `p`-adic structure over `ℚ` (Month 04 · Week 01)

`ℚ_[p]`, `ℤ_[p]` and `padicNorm` are Mathlib's; nothing is redefined here. Reused facts
(cited, not restated): `Padic.norm_p` (`‖p‖ = p⁻¹`), `Padic.nonarchimedean`,
`Padic.add_eq_max_of_ne`, `PadicInt.isUnit_iff` (`‖z‖ = 1`), `CompleteSpace ℤ_[p]`.

Primes are indexed by `Nat.Primes`, matching `Rat.HeightOneSpectrum.primesEquiv`.

## Results

* `padicNorm_eq_one_of_not_dvd`: `|q|_p = 1` when `p` divides neither numerator nor denominator.
* `finite_setOf_padicNorm_ne_one`: for `q ≠ 0`, `|q|_p ≠ 1` for only finitely many primes.
  The hypothesis is needed: `|0|_p = 0` for every `p`.
* `eventually_padicNorm_le_one`: every rational lies in `ℤ_p` for all but finitely many `p`
  (the condition that makes the diagonal embedding land in the restricted product).
* `finprod_padicNorm_natCast`: `∏_p |n|_p = n⁻¹` for `n ≠ 0`.
* `rat_product_formula`: `|q| · ∏_p |q|_p = 1` for `q ≠ 0` (proved by prime factorisation).
-/

namespace ATNP

instance instFactPrimeNatPrimes (p : Nat.Primes) : Fact (p : ℕ).Prime := ⟨p.property⟩

theorem padicNorm_eq_one_of_not_dvd {p : ℕ} [Fact p.Prime] {q : ℚ}
    (hnum : ¬(p : ℤ) ∣ q.num) (hden : ¬p ∣ q.den) : padicNorm p q = 1 := by
  rw [← Rat.num_div_den q, padicNorm.div, (padicNorm.int_eq_one_iff _).2 hnum,
    (padicNorm.nat_eq_one_iff _).2 hden, div_one]

theorem finite_setOf_padicNorm_ne_one {q : ℚ} (hq : q ≠ 0) :
    {p : Nat.Primes | padicNorm p q ≠ 1}.Finite := by
  have hn : q.num.natAbs * q.den ≠ 0 :=
    mul_ne_zero (Int.natAbs_ne_zero.2 (Rat.num_ne_zero.2 hq)) q.den_ne_zero
  refine ((q.num.natAbs * q.den).primeFactors.finite_toSet.preimage
    Nat.Primes.coe_nat_injective.injOn).subset ?_
  intro p hp
  simp only [Set.mem_preimage, Finset.mem_coe, Nat.mem_primeFactors]
  refine ⟨p.property, ?_, hn⟩
  by_contra h
  have : Fact (p : ℕ).Prime := ⟨p.property⟩
  refine hp (padicNorm_eq_one_of_not_dvd ?_ ?_)
  · rw [Int.natCast_dvd]
    exact fun hd => h (dvd_mul_of_dvd_left hd _)
  · exact fun hd => h (dvd_mul_of_dvd_right hd _)

theorem eventually_padicNorm_eq_one {q : ℚ} (hq : q ≠ 0) :
    ∀ᶠ p : Nat.Primes in Filter.cofinite, padicNorm p q = 1 :=
  Filter.eventually_cofinite.2 (finite_setOf_padicNorm_ne_one hq)

theorem eventually_padicNorm_le_one (q : ℚ) :
    ∀ᶠ p : Nat.Primes in Filter.cofinite, padicNorm p q ≤ 1 := by
  rcases eq_or_ne q 0 with rfl | hq
  · exact Filter.Eventually.of_forall fun p => by simp
  · exact (eventually_padicNorm_eq_one hq).mono fun p hp => hp.le

theorem padicNorm_natCast_eq_inv_pow {n : ℕ} (hn : n ≠ 0) (p : Nat.Primes) :
    padicNorm p (n : ℚ) = (((p : ℕ) : ℚ)⁻¹) ^ n.factorization p := by
  rw [padicNorm.eq_zpow_of_ne_zero (by exact_mod_cast hn), padicValRat.of_nat,
    Nat.factorization_def n p.property, inv_pow, zpow_neg, zpow_natCast]

theorem finprod_padicNorm_natCast {n : ℕ} (hn : n ≠ 0) :
    ∏ᶠ p : Nat.Primes, padicNorm p (n : ℚ) = (n : ℚ)⁻¹ := by
  classical
  set s : Finset Nat.Primes := n.primeFactors.subtype Nat.Prime with hs
  have hsupp : Function.mulSupport (fun p : Nat.Primes => padicNorm p (n : ℚ)) ⊆ s := by
    intro p hp
    rw [Function.mem_mulSupport] at hp
    have hdvd : (p : ℕ) ∣ n := by
      by_contra h
      exact hp ((padicNorm.nat_eq_one_iff _).2 h)
    exact Finset.mem_subtype.2 (Nat.mem_primeFactors.2 ⟨p.property, hdvd, hn⟩)
  rw [finprod_eq_prod_of_mulSupport_subset _ hsupp]
  simp_rw [padicNorm_natCast_eq_inv_pow hn, inv_pow]
  rw [Finset.prod_inv_distrib]
  congr 1
  have hmap : s.map (Function.Embedding.subtype Nat.Prime) = n.primeFactors := by
    rw [hs, Finset.subtype_map,
      Finset.filter_true_of_mem fun p hp => Nat.prime_of_mem_primeFactors hp]
  calc ∏ p ∈ s, (((p : ℕ) : ℚ) ^ n.factorization p)
      = ∏ p ∈ s.map (Function.Embedding.subtype Nat.Prime),
          ((p : ℚ) ^ n.factorization p) := by
        rw [Finset.prod_map]; rfl
    _ = ∏ p ∈ n.primeFactors, ((p : ℚ) ^ n.factorization p) := by rw [hmap]
    _ = (n : ℚ) := by
        exact_mod_cast (Nat.prod_primeFactors_pow_factorization hn).symm

theorem padicNorm_abs (p : ℕ) [Fact p.Prime] (x : ℚ) : padicNorm p |x| = padicNorm p x := by
  rcases abs_choice x with h | h <;> rw [h]
  exact padicNorm.neg x

theorem rat_product_formula {q : ℚ} (hq : q ≠ 0) :
    |q| * ∏ᶠ p : Nat.Primes, padicNorm p q = 1 := by
  have hnum : q.num.natAbs ≠ 0 := Int.natAbs_ne_zero.2 (Rat.num_ne_zero.2 hq)
  have hnumq : ((q.num.natAbs : ℕ) : ℚ) ≠ 0 := by exact_mod_cast hnum
  have hdenq : ((q.den : ℕ) : ℚ) ≠ 0 := by exact_mod_cast q.den_ne_zero
  have hden_pos : (0 : ℚ) < q.den := Nat.cast_pos.2 q.den_pos
  have habs : |q| = (q.num.natAbs : ℚ) / q.den := by
    conv_lhs => rw [← Rat.num_div_den q]
    rw [abs_div, abs_of_pos hden_pos, Nat.cast_natAbs, Int.cast_abs]
  have hsplit : ∀ p : Nat.Primes,
      padicNorm p q = padicNorm p (q.num.natAbs : ℚ) / padicNorm p (q.den : ℚ) := by
    intro p
    rw [← padicNorm.div, ← habs, padicNorm_abs]
  have hfin : ∀ {n : ℕ}, n ≠ 0 →
      (Function.mulSupport fun p : Nat.Primes => padicNorm p (n : ℚ)).Finite := by
    intro n hn
    refine (finite_setOf_padicNorm_ne_one (q := (n : ℚ)) (by exact_mod_cast hn)).subset ?_
    intro p hp
    exact hp
  simp_rw [hsplit]
  rw [finprod_div_distrib (hfin hnum) (hfin q.den_ne_zero), finprod_padicNorm_natCast hnum,
    finprod_padicNorm_natCast q.den_ne_zero, habs]
  field_simp

/-- The hypothesis `q ≠ 0` in `finite_setOf_padicNorm_ne_one` cannot be dropped. -/
theorem setOf_padicNorm_zero_ne_one_infinite :
    {p : Nat.Primes | padicNorm p (0 : ℚ) ≠ 1}.Infinite := by
  simp only [padicNorm.zero, ne_eq, zero_ne_one, not_false_eq_true, Set.ofPred_true]
  exact Set.infinite_univ

/-! ## Checks -/

example : padicNorm 3 (3 : ℚ) = 1 / 3 := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  simpa using padicNorm.padicNorm_p_of_prime (p := 3)

example : padicNorm 3 (2 : ℚ) = 1 := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  exact_mod_cast (padicNorm.nat_eq_one_iff (p := 3) 2).2 (by norm_num)

example : padicNorm 5 (12 / 35 : ℚ) = 5 := by
  have : Fact (Nat.Prime 5) := ⟨Nat.prime_five⟩
  have h12 : padicNorm 5 ((12 : ℕ) : ℚ) = 1 := (padicNorm.nat_eq_one_iff 12).2 (by norm_num)
  have h7 : padicNorm 5 ((7 : ℕ) : ℚ) = 1 := (padicNorm.nat_eq_one_iff 7).2 (by norm_num)
  have h5 : padicNorm 5 ((5 : ℕ) : ℚ) = 5⁻¹ := by
    simpa using padicNorm.padicNorm_p_of_prime (p := 5)
  have : (12 / 35 : ℚ) = ((12 : ℕ) : ℚ) / (((5 : ℕ) : ℚ) * ((7 : ℕ) : ℚ)) := by
    norm_num
  rw [this, padicNorm.div, padicNorm.mul, h12, h7, h5]
  norm_num

example : |(12 / 35 : ℚ)| * ∏ᶠ p : Nat.Primes, padicNorm p (12 / 35 : ℚ) = 1 :=
  rat_product_formula (by norm_num)

/-! Local–global regression table for `q = 12/35`: `|q|_2 = 1/4`, `|q|_3 = 1/3`,
`|q|_5 = 5`, `|q|_7 = 7`, `|q|_11 = 1`; the finite product is `35/12`. -/

example : padicNorm 2 (12 / 35 : ℚ) = 1 / 4 := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have h : (12 / 35 : ℚ) =
      ((2 : ℕ) : ℚ) * ((2 : ℕ) : ℚ) * ((3 : ℕ) : ℚ) / ((35 : ℕ) : ℚ) := by norm_num
  rw [h, padicNorm.div, padicNorm.mul, padicNorm.mul, padicNorm.padicNorm_p_of_prime,
    (padicNorm.nat_eq_one_iff 3).2 (by norm_num), (padicNorm.nat_eq_one_iff 35).2 (by norm_num)]
  norm_num

example : padicNorm 3 (12 / 35 : ℚ) = 1 / 3 := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have h : (12 / 35 : ℚ) = ((3 : ℕ) : ℚ) * ((4 : ℕ) : ℚ) / ((35 : ℕ) : ℚ) := by norm_num
  rw [h, padicNorm.div, padicNorm.mul, padicNorm.padicNorm_p_of_prime,
    (padicNorm.nat_eq_one_iff 4).2 (by norm_num), (padicNorm.nat_eq_one_iff 35).2 (by norm_num)]
  norm_num

example : padicNorm 7 (12 / 35 : ℚ) = 7 := by
  have : Fact (Nat.Prime 7) := ⟨by decide⟩
  have h : (12 / 35 : ℚ) = ((12 : ℕ) : ℚ) / (((5 : ℕ) : ℚ) * ((7 : ℕ) : ℚ)) := by norm_num
  rw [h, padicNorm.div, padicNorm.mul, padicNorm.padicNorm_p_of_prime,
    (padicNorm.nat_eq_one_iff 12).2 (by norm_num), (padicNorm.nat_eq_one_iff 5).2 (by norm_num)]
  norm_num

example : padicNorm 11 (12 / 35 : ℚ) = 1 := by
  have : Fact (Nat.Prime 11) := ⟨by decide⟩
  have h : (12 / 35 : ℚ) = ((12 : ℕ) : ℚ) / ((35 : ℕ) : ℚ) := by norm_num
  rw [h, padicNorm.div, (padicNorm.nat_eq_one_iff 12).2 (by norm_num),
    (padicNorm.nat_eq_one_iff 35).2 (by norm_num)]
  norm_num

example : ∏ᶠ p : Nat.Primes, padicNorm p (12 / 35 : ℚ) = 35 / 12 := by
  have h := rat_product_formula (q := 12 / 35) (by norm_num)
  rw [abs_of_pos (by norm_num)] at h
  linarith [h]

example : padicNorm 3 (1 / 3 : ℚ) = 3 := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  rw [padicNorm.div, padicNorm.one]
  simpa using padicNorm.padicNorm_p_of_prime (p := 3)

example (p : ℕ) [Fact p.Prime] {x y : ℚ_[p]} (h : ‖x‖ ≠ ‖y‖) :
    ‖x + y‖ = max ‖x‖ ‖y‖ :=
  Padic.add_eq_max_of_ne h

end ATNP
