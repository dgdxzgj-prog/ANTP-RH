module

public import Mathlib.NumberTheory.Wilson
public import Mathlib.RingTheory.PowerSeries.Exp
public import Mathlib.Data.Rat.Lemmas
public import Mathlib.Data.Nat.Prime.Factorial
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.Data.Matrix.Mul

@[expose] public section

/-!
# Artin–Hasse coefficients and `p`-adic divisibility weights (Month 09 · Week 02)

Number-theory layer. Imports Mathlib only; no `ζ`, no L-series, no `ATNP.NumberTheory.PrimeExcess`,
no external code. Mathlib has neither the Artin–Hasse exponential nor Dwork's lemma; everything
below about them is proved here from a recurrence.

* **Artin–Hasse coefficients.** `ahCoeff p n = aₙ`, defined by `a₀ = 1` and
  `n aₙ = ∑_{pᵏ ≤ n} a_{n - pᵏ}` (`ahCoeff_rec`), the coefficient recurrence of
  `E_p(x) = exp(∑ₖ x^{pᵏ}/pᵏ)` obtained from `x E_p' = (∑ₖ x^{pᵏ}) E_p`. The identification
  with `exp(∑ₖ x^{pᵏ}/pᵏ)` as a power series is not formalised here. For `n < p`,
  `aₙ = 1/n!` is the exponential coefficient (`ahCoeff_eq_coeff_exp`);
  `aₚ = (1 + (p-1)!)/p!` (`ahCoeff_self`) differs from `1/p!` by exactly `1/p`
  (`ahCoeff_self_sub_coeff_exp`).
* **`p`-integrality.** `IsPIntegral p q`: `p` does not divide the reduced denominator (this
  includes `q = 0`); for `q ≠ 0` it is `0 ≤ padicValRat p q` (`isPIntegral_iff_padicValRat`;
  Mathlib sets `padicValRat p 0 = 0`, not `+∞`). Closed under `+`, `*`, `-`, finite sums and
  division by integers prime to `p`.
* **Integrality results.** Wilson's theorem gives `aₚ ∈ ℤ_(p)` (`ahCoeff_self_isPIntegral`),
  while `1/p! ∉ ℤ_(p)` (`not_isPIntegral_coeff_exp`). Integrality reduces to multiples of `p`
  (`ahCoeff_isPIntegral_of_not_dvd`); hence `aₙ ∈ ℤ_(p)` for all `n < 2p`
  (`ahCoeff_isPIntegral_of_lt`). Beyond that range: `p = 2`, `n ≤ 8` and `p = 3`, `n ≤ 9`
  (`ahCoeff_two_isPIntegral`, `ahCoeff_three_isPIntegral`). The coefficients of `exp(px) - 1`
  lie in `p ℤ_(p)` (`isPIntegral_pow_pred_div_factorial`), the input of Dwork's argument.
  Integrality of all `aₙ` (Dwork's lemma) is **not** proved here.
* **Divisibility weights.** `DivWeightGE p k T`: every entry of the integer array `T` is
  divisible by `p ^ k`. Integer linear maps add the matrix weight (`DivWeightGE.mulVec`; in
  particular weights never decrease, `DivWeightGE.mulVec_of_int`); outer products add weights,
  exactly (`DivWeightGE.outerInt`, `not_divWeightGE_outerInt`). These follow from the
  multiplicativity of `v_p` and are elementary.
* **Iterated `p`-th powers.** Congruence precision grows linearly in any commutative ring:
  `p ^ j ∣ a - b`, `j ≥ 1` ⇒ `p ^ (j + r) ∣ a ^ pʳ - b ^ pʳ` (`pow_dvd_pow_pow_sub_pow_pow`,
  entrywise `DivWeightGE.pow_pow_sub`); exactly so for odd `p` and `p ∤ a`
  (`not_pow_dvd_pow_pow_sub_pow_pow`, via Mathlib's lifting-the-exponent lemma), but not for
  `p = 2` (`two_counterexample`).

None of these statements says anything about the rank of a tensor.
-/

namespace ATNP

open Finset

def ahCoeff (p : ℕ) : ℕ → ℚ
  | 0 => 1
  | n + 1 => (∑ k ∈ range (n + 2),
      if h : 0 < p ^ k ∧ p ^ k ≤ n + 1 then ahCoeff p (n + 1 - p ^ k) else 0) / (n + 1)
decreasing_by omega

theorem ahCoeff_zero (p : ℕ) : ahCoeff p 0 = 1 := by
  rw [ahCoeff]

theorem ahCoeff_rec {p : ℕ} (hp : 0 < p) {n : ℕ} (hn : 0 < n) :
    (n : ℚ) * ahCoeff p n =
      ∑ k ∈ range (n + 1), if p ^ k ≤ n then ahCoeff p (n - p ^ k) else 0 := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_lt hn
  simp only [zero_add]
  rw [ahCoeff]
  have h0 : ((m + 1 : ℕ) : ℚ) ≠ 0 := by positivity
  push_cast at h0 ⊢
  rw [mul_div_cancel₀ _ h0]
  refine sum_congr rfl fun k _ => ?_
  have : 0 < p ^ k := pow_pos hp k
  by_cases hk : p ^ k ≤ m + 1 <;> simp [hk, this]

/-- Below `p²` only `k = 0, 1` contribute: `n aₙ = aₙ₋₁ + aₙ₋ₚ`
(the second term only for `p ≤ n`). -/
theorem ahCoeff_rec_lt_sq {p : ℕ} (hp : 1 < p) {n : ℕ} (hn : 0 < n) (hnp : n < p ^ 2) :
    (n : ℚ) * ahCoeff p n =
      ahCoeff p (n - 1) + if p ≤ n then ahCoeff p (n - p) else 0 := by
  rw [ahCoeff_rec (by omega) hn]
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_lt hn
  rw [zero_add] at hnp ⊢
  rw [sum_range_succ', sum_range_succ']
  have hz : ∀ k ∈ range m,
      (if p ^ (k + 1 + 1) ≤ m + 1 then ahCoeff p (m + 1 - p ^ (k + 1 + 1)) else 0) = 0 := by
    intro k _
    have : p ^ 2 ≤ p ^ (k + 1 + 1) := Nat.pow_le_pow_right (by omega) (by omega)
    simp only [ite_eq_right_iff]
    intro h
    omega
  have h1 : 1 ≤ m + 1 := by omega
  rw [sum_eq_zero hz, zero_add, pow_zero, pow_one, Nat.add_sub_cancel]
  simp only [h1, ↓reduceIte]
  ring

theorem ahCoeff_eq_inv_factorial {p : ℕ} (hp : 1 < p) {n : ℕ} (hn : n < p) :
    ahCoeff p n = 1 / n.factorial := by
  induction n with
  | zero => simp [ahCoeff_zero]
  | succ m ih =>
    have hsq : m + 1 < p ^ 2 := by nlinarith
    have h := ahCoeff_rec_lt_sq hp (n := m + 1) (by omega) hsq
    have hc : ¬ p ≤ m + 1 := by omega
    simp only [hc, ↓reduceIte, add_zero, Nat.add_sub_cancel] at h
    rw [ih (by omega)] at h
    have h0 : ((m + 1 : ℕ) : ℚ) ≠ 0 := by positivity
    have h2 : (m.factorial : ℚ) ≠ 0 := by positivity
    have : ahCoeff p (m + 1) = 1 / m.factorial / ((m + 1 : ℕ) : ℚ) := by
      rw [← h, mul_div_cancel_left₀ _ h0]
    rw [this, Nat.factorial_succ]
    push_cast
    field_simp

theorem ahCoeff_eq_coeff_exp {p : ℕ} (hp : 1 < p) {n : ℕ} (hn : n < p) :
    ahCoeff p n = PowerSeries.coeff n (PowerSeries.exp ℚ) := by
  rw [ahCoeff_eq_inv_factorial hp hn, PowerSeries.coeff_exp]
  simp

/-- `aₚ = (1 + (p-1)!) / p!`. -/
theorem ahCoeff_self {p : ℕ} (hp : 1 < p) :
    ahCoeff p p = (1 + (p - 1).factorial) / p.factorial := by
  have h := ahCoeff_rec_lt_sq hp (by omega) (by nlinarith : p < p ^ 2)
  have hpred := ahCoeff_eq_inv_factorial hp (n := p - 1) (by omega)
  simp only [le_refl, ↓reduceIte, Nat.sub_self, ahCoeff_zero, hpred] at h
  have hf : p.factorial = p * (p - 1).factorial := (Nat.mul_factorial_pred (by omega)).symm
  have h0 : (p : ℚ) ≠ 0 := by positivity
  have h1 : ((p - 1).factorial : ℚ) ≠ 0 := by positivity
  have : ahCoeff p p = (1 / (p - 1).factorial + 1) / p := by
    rw [← h, mul_div_cancel_left₀ _ h0]
  rw [this, hf]
  push_cast
  field_simp

/-- `aₚ` differs from the exponential coefficient `1/p!` exactly by `1/p`. -/
theorem ahCoeff_self_sub_coeff_exp {p : ℕ} (hp : 1 < p) :
    ahCoeff p p - PowerSeries.coeff p (PowerSeries.exp ℚ) = 1 / p := by
  rw [ahCoeff_self hp, PowerSeries.coeff_exp]
  have hf : p.factorial = p * (p - 1).factorial := (Nat.mul_factorial_pred (by omega)).symm
  have h0 : (p : ℚ) ≠ 0 := by positivity
  have h1 : ((p - 1).factorial : ℚ) ≠ 0 := by positivity
  simp only [hf, Algebra.algebraMap_self, RingHom.id_apply]
  push_cast
  field_simp
  ring


/-- `q ∈ ℤ_(p)`: the reduced denominator of `q` is prime to `p`. Includes `q = 0`. -/
def IsPIntegral (p : ℕ) (q : ℚ) : Prop := ¬ p ∣ q.den

namespace IsPIntegral

variable {p : ℕ}

theorem natCast (hp : p.Prime) (n : ℕ) : IsPIntegral p n := by
  simp [IsPIntegral, hp.ne_one]

theorem intCast (hp : p.Prime) (z : ℤ) : IsPIntegral p z := by
  simp [IsPIntegral, hp.ne_one]

theorem add (hp : p.Prime) {a b : ℚ} (ha : IsPIntegral p a) (hb : IsPIntegral p b) :
    IsPIntegral p (a + b) := fun h =>
  (hp.dvd_mul.1 (h.trans (Rat.add_den_dvd a b))).elim ha hb

theorem mul (hp : p.Prime) {a b : ℚ} (ha : IsPIntegral p a) (hb : IsPIntegral p b) :
    IsPIntegral p (a * b) := fun h =>
  (hp.dvd_mul.1 (h.trans (Rat.mul_den_dvd a b))).elim ha hb

theorem neg {a : ℚ} (ha : IsPIntegral p a) : IsPIntegral p (-a) := by
  simpa [IsPIntegral] using ha

theorem sub (hp : p.Prime) {a b : ℚ} (ha : IsPIntegral p a) (hb : IsPIntegral p b) :
    IsPIntegral p (a - b) := by
  simpa [sub_eq_add_neg] using ha.add hp hb.neg

theorem sum (hp : p.Prime) {ι : Type*} (s : Finset ι) {f : ι → ℚ}
    (hf : ∀ i ∈ s, IsPIntegral p (f i)) : IsPIntegral p (∑ i ∈ s, f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using natCast hp 0
  | insert a s ha ih =>
    rw [Finset.sum_insert ha]
    exact (hf a (Finset.mem_insert_self a s)).add hp
      (ih fun i hi => hf i (Finset.mem_insert_of_mem hi))

theorem inv_natCast {n : ℕ} (hn : ¬ p ∣ n) : IsPIntegral p (n : ℚ)⁻¹ := by
  rcases eq_or_ne n 0 with rfl | h0
  · exact absurd (dvd_zero p) hn
  · simpa [IsPIntegral, Rat.inv_natCast_den, h0] using hn

theorem div_natCast (hp : p.Prime) {a : ℚ} (ha : IsPIntegral p a) {n : ℕ} (hn : ¬ p ∣ n) :
    IsPIntegral p (a / n) := by
  rw [div_eq_mul_inv]
  exact ha.mul hp (inv_natCast hn)

end IsPIntegral

theorem not_isPIntegral_inv_self {p : ℕ} (hp : p.Prime) : ¬ IsPIntegral p (p : ℚ)⁻¹ := by
  simp [IsPIntegral, hp.ne_zero]

/-- The exponential coefficient `1/p!` is not `p`-integral. -/
theorem not_isPIntegral_coeff_exp {p : ℕ} (hp : p.Prime) :
    ¬ IsPIntegral p (PowerSeries.coeff p (PowerSeries.exp ℚ)) := by
  rw [PowerSeries.coeff_exp]
  simp [IsPIntegral, Nat.factorial_ne_zero, (Nat.Prime.dvd_factorial hp).2 le_rfl]

/-- Wilson: `aₚ = c / (p-1)!` with `p c = 1 + (p-1)!`, hence `aₚ ∈ ℤ_(p)`. -/
theorem ahCoeff_self_isPIntegral {p : ℕ} (hp : p.Prime) : IsPIntegral p (ahCoeff p p) := by
  have := Fact.mk hp
  have hw : p ∣ 1 + (p - 1).factorial := by
    rw [← ZMod.natCast_eq_zero_iff]
    push_cast
    rw [ZMod.wilsons_lemma]
    ring
  obtain ⟨c, hc⟩ := hw
  have hf : p.factorial = p * (p - 1).factorial :=
    (Nat.mul_factorial_pred hp.ne_zero).symm
  have h0 : (p : ℚ) ≠ 0 := by exact_mod_cast hp.ne_zero
  have : ahCoeff p p = (c : ℚ) / (p - 1).factorial := by
    rw [ahCoeff_self hp.one_lt, hf]
    have : ((1 + (p - 1).factorial : ℕ) : ℚ) = p * c := by exact_mod_cast hc
    push_cast at this
    rw [this]
    push_cast
    field_simp
  rw [this]
  refine (IsPIntegral.natCast hp c).div_natCast hp ?_
  rw [Nat.Prime.dvd_factorial hp]
  have := hp.pos
  omega

/-- Reduction to multiples of `p`: if `p ∤ n` and all earlier coefficients are `p`-integral,
so is `aₙ`. -/
theorem ahCoeff_isPIntegral_of_not_dvd {p : ℕ} (hp : p.Prime) {n : ℕ} (hn : ¬ p ∣ n)
    (h : ∀ m < n, IsPIntegral p (ahCoeff p m)) : IsPIntegral p (ahCoeff p n) := by
  have hn0 : 0 < n := Nat.pos_of_ne_zero fun h0 => hn (h0 ▸ dvd_zero p)
  have hrec := ahCoeff_rec hp.pos hn0
  have h0 : (n : ℚ) ≠ 0 := by positivity
  have : ahCoeff p n = (∑ k ∈ Finset.range (n + 1),
      if p ^ k ≤ n then ahCoeff p (n - p ^ k) else 0) / n := by
    rw [← hrec, mul_div_cancel_left₀ _ h0]
  rw [this]
  refine IsPIntegral.div_natCast hp (IsPIntegral.sum hp _ fun k _ => ?_) hn
  split_ifs with hk
  · exact h _ (Nat.sub_lt hn0 (pow_pos hp.pos k))
  · exact IsPIntegral.natCast hp 0

/-- All Artin–Hasse coefficients `aₙ`, `n < 2p`, lie in `ℤ_(p)`. -/
theorem ahCoeff_isPIntegral_of_lt {p : ℕ} (hp : p.Prime) {n : ℕ} (hn : n < 2 * p) :
    IsPIntegral p (ahCoeff p n) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    by_cases hdvd : p ∣ n
    · obtain ⟨c, rfl⟩ := hdvd
      have hc : c < 2 := by
        by_contra hc
        have : p * 2 ≤ p * c := Nat.mul_le_mul_left p (by omega)
        omega
      interval_cases c
      · simpa [ahCoeff_zero] using IsPIntegral.natCast hp 1
      · simpa using ahCoeff_self_isPIntegral hp
    · exact ahCoeff_isPIntegral_of_not_dvd hp hdvd fun m hm => ih m hm (by omega)

theorem isPIntegral_iff_padicValRat {p : ℕ} [Fact p.Prime] {q : ℚ} (hq : q ≠ 0) :
    IsPIntegral p q ↔ 0 ≤ padicValRat p q := by
  have hp := (Fact.out : p.Prime)
  rw [IsPIntegral, padicValRat]
  have hnum : q.num ≠ 0 := Rat.num_ne_zero.2 hq
  constructor
  · intro h
    have : multiplicity p q.den = 0 := Nat.multiplicity_eq_zero_iff.2 (Or.inr (Or.inr h))
    rw [this]
    simp
  · intro h hd
    have hcop : ¬ p ∣ q.num.natAbs := fun hn => by
      have := Nat.dvd_gcd hn hd
      rw [q.reduced] at this
      exact hp.ne_one (Nat.dvd_one.1 this)
    have h1 : padicValInt p q.num = 0 := by
      simp [padicValInt, Nat.multiplicity_eq_zero_iff, hcop]
    have h2 : 1 ≤ multiplicity p q.den := by
      rw [← Nat.pow_dvd_iff_le_multiplicity hp.ne_one q.den_nz]
      simpa using hd
    rw [h1] at h
    omega

theorem isPIntegral_natCast_div {p : ℕ} (hp : p.Prime) (a : ℕ) {b : ℕ} (hb : ¬ p ∣ b) :
    IsPIntegral p ((a : ℚ) / b) :=
  (IsPIntegral.natCast hp a).div_natCast hp hb

/-- `p = 2`, beyond the range `n < 2p`: `a₀, …, a₈` are `2`-integral
(`a₈ = 88/315`; includes the multiples `4, 6, 8` of `2` and `n = p² = 4`). -/
theorem ahCoeff_two_isPIntegral {n : ℕ} (hn : n ≤ 8) : IsPIntegral 2 (ahCoeff 2 n) := by
  have r := fun n (hn : 0 < n) => ahCoeff_rec (p := 2) (by norm_num) hn
  have h1 := r 1 (by norm_num)
  have h2 := r 2 (by norm_num)
  have h3 := r 3 (by norm_num)
  have h4 := r 4 (by norm_num)
  have h5 := r 5 (by norm_num)
  have h6 := r 6 (by norm_num)
  have h7 := r 7 (by norm_num)
  have h8 := r 8 (by norm_num)
  simp [Finset.sum_range_succ, ahCoeff_zero] at h1 h2 h3 h4 h5 h6 h7 h8
  have H := isPIntegral_natCast_div Nat.prime_two
  have e1 : ahCoeff 2 1 = 1 := by linarith
  have e2 : ahCoeff 2 2 = 1 := by linarith
  have e3 : ahCoeff 2 3 = 2 / 3 := by linarith
  have e4 : ahCoeff 2 4 = 2 / 3 := by linarith
  have e5 : ahCoeff 2 5 = 7 / 15 := by linarith
  have e6 : ahCoeff 2 6 = 16 / 45 := by linarith
  have e7 : ahCoeff 2 7 = 67 / 315 := by linarith
  have e8 : ahCoeff 2 8 = 88 / 315 := by linarith
  interval_cases n
  · simpa [ahCoeff_zero] using H 1 (b := 1) (by decide)
  · simpa [e1] using H 1 (b := 1) (by decide)
  · simpa [e2] using H 1 (b := 1) (by decide)
  · simpa [e3] using H 2 (b := 3) (by decide)
  · simpa [e4] using H 2 (b := 3) (by decide)
  · simpa [e5] using H 7 (b := 15) (by decide)
  · simpa [e6] using H 16 (b := 45) (by decide)
  · simpa [e7] using H 67 (b := 315) (by decide)
  · simpa [e8] using H 88 (b := 315) (by decide)

/-- `p = 3`, beyond the range `n < 2p`: `a₀, …, a₉` are `3`-integral
(`a₉ = 569/4480`; includes `n = 2p = 6` and `n = p² = 9`). -/
theorem ahCoeff_three_isPIntegral {n : ℕ} (hn : n ≤ 9) : IsPIntegral 3 (ahCoeff 3 n) := by
  have r := fun n (hn : 0 < n) => ahCoeff_rec (p := 3) (by norm_num) hn
  have h1 := r 1 (by norm_num)
  have h2 := r 2 (by norm_num)
  have h3 := r 3 (by norm_num)
  have h4 := r 4 (by norm_num)
  have h5 := r 5 (by norm_num)
  have h6 := r 6 (by norm_num)
  have h7 := r 7 (by norm_num)
  have h8 := r 8 (by norm_num)
  have h9 := r 9 (by norm_num)
  simp [Finset.sum_range_succ, ahCoeff_zero] at h1 h2 h3 h4 h5 h6 h7 h8 h9
  have H := isPIntegral_natCast_div Nat.prime_three
  have e1 : ahCoeff 3 1 = 1 := by linarith
  have e2 : ahCoeff 3 2 = 1 / 2 := by linarith
  have e3 : ahCoeff 3 3 = 1 / 2 := by linarith
  have e4 : ahCoeff 3 4 = 3 / 8 := by linarith
  have e5 : ahCoeff 3 5 = 7 / 40 := by linarith
  have e6 : ahCoeff 3 6 = 9 / 80 := by linarith
  have e7 : ahCoeff 3 7 = 39 / 560 := by linarith
  have e8 : ahCoeff 3 8 = 137 / 4480 := by linarith
  have e9 : ahCoeff 3 9 = 569 / 4480 := by linarith
  interval_cases n
  · simpa [ahCoeff_zero] using H 1 (b := 1) (by decide)
  · simpa [e1] using H 1 (b := 1) (by decide)
  · simpa [e2] using H 1 (b := 2) (by decide)
  · simpa [e3] using H 1 (b := 2) (by decide)
  · simpa [e4] using H 3 (b := 8) (by decide)
  · simpa [e5] using H 7 (b := 40) (by decide)
  · simpa [e6] using H 9 (b := 80) (by decide)
  · simpa [e7] using H 39 (b := 560) (by decide)
  · simpa [e8] using H 137 (b := 4480) (by decide)
  · simpa [e9] using H 569 (b := 4480) (by decide)

/-- Coefficients of `exp(p x) - 1` lie in `p ℤ_(p)`: `p ^ (n - 1) / n! ∈ ℤ_(p)` for `n ≥ 1`
(from `v_p(n!) < n`). This is the integrality input of Dwork's argument. -/
theorem isPIntegral_pow_pred_div_factorial {p : ℕ} (hp : p.Prime) {n : ℕ} (hn : 1 ≤ n) :
    IsPIntegral p ((p : ℚ) ^ (n - 1) / n.factorial) := by
  have := Fact.mk hp
  obtain ⟨v, m, hm, hfac⟩ := Nat.exists_eq_pow_mul_and_not_dvd n.factorial_ne_zero p hp.ne_one
  have hv : v < n := by
    have hle : v ≤ multiplicity p n.factorial := by
      rw [← Nat.pow_dvd_iff_le_multiplicity hp.ne_one n.factorial_ne_zero, hfac]
      exact dvd_mul_right _ _
    exact hle.trans_lt (multiplicity_factorial_lt_of_ne_zero p (by omega))
  have hp0 : (p : ℚ) ≠ 0 := by exact_mod_cast hp.ne_zero
  have : (p : ℚ) ^ (n - 1) / n.factorial = ((p ^ (n - 1 - v) : ℕ) : ℚ) / m := by
    rw [hfac]
    have hm0 : (m : ℚ) ≠ 0 := by
      have : m ≠ 0 := fun h => hm (h ▸ dvd_zero p)
      exact_mod_cast this
    push_cast
    rw [show n - 1 = (n - 1 - v) + v by omega, pow_add, Nat.add_sub_cancel]
    field_simp
  rw [this]
  exact isPIntegral_natCast_div hp _ hm


section Weight

variable {ι κ : Type*}

/-- `w_p(T) ≥ k` for an integer array `T`: every entry is divisible by `p ^ k`. -/
def DivWeightGE (p k : ℕ) (T : ι → ℤ) : Prop := ∀ i, (p : ℤ) ^ k ∣ T i

theorem divWeightGE_zero (p : ℕ) (T : ι → ℤ) : DivWeightGE p 0 T := fun i => by simp

theorem DivWeightGE.mono {p j k : ℕ} (hjk : j ≤ k) {T : ι → ℤ} (h : DivWeightGE p k T) :
    DivWeightGE p j T :=
  fun i => (pow_dvd_pow _ hjk).trans (h i)

/-- Integer linear maps (in particular the mode products of a restriction) add the weight of the
matrix to that of the array. -/
theorem DivWeightGE.mulVec [Fintype ι] {p a k : ℕ} {T : ι → ℤ} (h : DivWeightGE p k T)
    {A : Matrix κ ι ℤ} (hA : ∀ j i, (p : ℤ) ^ a ∣ A j i) : DivWeightGE p (a + k) (A.mulVec T) :=
  fun j => by
    simp only [Matrix.mulVec, dotProduct, pow_add]
    exact dvd_sum fun i _ => mul_dvd_mul (hA j i) (h i)

/-- Monotonicity under every integer linear map. -/
theorem DivWeightGE.mulVec_of_int [Fintype ι] {p k : ℕ} {T : ι → ℤ} (h : DivWeightGE p k T)
    (A : Matrix κ ι ℤ) : DivWeightGE p k (A.mulVec T) := by
  simpa using h.mulVec (a := 0) (A := A) fun _ _ => by simp

/-- Outer product of integer arrays. -/
def outerInt (T : ι → ℤ) (S : κ → ℤ) : ι × κ → ℤ := fun x => T x.1 * S x.2

theorem DivWeightGE.outerInt {p j k : ℕ} {T : ι → ℤ} {S : κ → ℤ} (hT : DivWeightGE p j T)
    (hS : DivWeightGE p k S) : DivWeightGE p (j + k) (outerInt T S) :=
  fun x => by
    rw [pow_add]
    exact mul_dvd_mul (hT x.1) (hS x.2)

/-- Exactness: weights add under outer products. -/
theorem not_divWeightGE_outerInt {p j k : ℕ} (hp : p.Prime) {T : ι → ℤ} {S : κ → ℤ}
    (hT : DivWeightGE p j T) (hT' : ¬ DivWeightGE p (j + 1) T)
    (hS : DivWeightGE p k S) (hS' : ¬ DivWeightGE p (k + 1) S) :
    ¬ DivWeightGE p (j + k + 1) (outerInt T S) := by
  have hpz : Prime (p : ℤ) := Nat.prime_iff_prime_int.1 hp
  simp only [DivWeightGE, not_forall] at hT' hS'
  obtain ⟨i, hi⟩ := hT'
  obtain ⟨l, hl⟩ := hS'
  obtain ⟨a, ha⟩ := hT i
  obtain ⟨b, hb⟩ := hS l
  have hpa : ¬ (p : ℤ) ∣ a := fun h => hi (by rw [ha, pow_succ]; exact mul_dvd_mul_left _ h)
  have hpb : ¬ (p : ℤ) ∣ b := fun h => hl (by rw [hb, pow_succ]; exact mul_dvd_mul_left _ h)
  intro h
  have h' := h (i, l)
  simp only [outerInt, ha, hb] at h'
  have hne : ((p : ℤ) ^ (j + k)) ≠ 0 := pow_ne_zero _ (by exact_mod_cast hp.ne_zero)
  have : (p : ℤ) ^ (j + k) * p ∣ (p : ℤ) ^ (j + k) * (a * b) := by
    rw [← pow_succ]
    convert h' using 1
    ring
  exact (hpz.dvd_or_dvd ((mul_dvd_mul_iff_left hne).1 this)).elim hpa hpb

/-- Congruence precision grows linearly under iterated `p`-th powers, in any commutative ring:
`p ^ j ∣ a - b` with `j ≥ 1` gives `p ^ (j + r) ∣ a ^ p ^ r - b ^ p ^ r`. -/
theorem pow_dvd_pow_pow_sub_pow_pow {R : Type*} [CommRing R] {p j : ℕ} (hj : 1 ≤ j) {a b : R}
    (h : (p : R) ^ j ∣ a - b) (r : ℕ) : (p : R) ^ (j + r) ∣ a ^ p ^ r - b ^ p ^ r := by
  induction r with
  | zero => simpa using h
  | succ r ih =>
    have hp1 : (p : R) ∣ a ^ p ^ r - b ^ p ^ r :=
      (dvd_pow_self (p : R) (by omega)).trans ih
    rw [pow_succ, pow_mul, pow_mul, ← Nat.add_assoc, pow_succ,
      ← (Commute.all (a ^ p ^ r) (b ^ p ^ r)).geom_sum₂_mul, mul_comm (_ ^ (j + r))]
    exact mul_dvd_mul (dvd_geom_sum₂_self hp1) ih

theorem DivWeightGE.pow_pow_sub {p j : ℕ} (hj : 1 ≤ j) {T S : ι → ℤ}
    (h : DivWeightGE p j (T - S)) (r : ℕ) :
    DivWeightGE p (j + r) (fun i => T i ^ p ^ r - S i ^ p ^ r) :=
  fun i => pow_dvd_pow_pow_sub_pow_pow hj (h i) r

/-- Exact growth (lifting the exponent, `p` odd, `p ∤ a`): if `p ^ j ‖ a - b` then
`p ^ (j + r) ‖ a ^ p ^ r - b ^ p ^ r`. -/
theorem not_pow_dvd_pow_pow_sub_pow_pow {p j : ℕ} (hp : p.Prime) (hodd : Odd p) (hj : 1 ≤ j)
    {a b : ℤ} (h : (p : ℤ) ^ j ∣ a - b) (h' : ¬ (p : ℤ) ^ (j + 1) ∣ a - b) (ha : ¬ (p : ℤ) ∣ a)
    (r : ℕ) : ¬ (p : ℤ) ^ (j + r + 1) ∣ a ^ p ^ r - b ^ p ^ r := by
  have hdvd : (p : ℤ) ∣ a - b := (dvd_pow_self (p : ℤ) (by omega)).trans h
  have e1 : emultiplicity (p : ℤ) (a - b) = j := emultiplicity_eq_coe.2 ⟨h, h'⟩
  have e2 : emultiplicity p (p ^ r) = r := emultiplicity_pow_self_of_prime hp.prime r
  have e := Int.emultiplicity_pow_sub_pow hp hodd hdvd ha (p ^ r)
  rw [e1, e2] at e
  exact (emultiplicity_eq_coe.1 (by rw [e]; norm_cast)).2

/-- The exactness fails for `p = 2`: `2 ‖ 3 - 1` but `2 ^ 3 ∣ 3 ^ 2 - 1 ^ 2`. -/
theorem two_counterexample :
    (2 : ℤ) ^ 1 ∣ 3 - 1 ∧ ¬ (2 : ℤ) ^ 2 ∣ 3 - 1 ∧
      (2 : ℤ) ^ (1 + 1 + 1) ∣ 3 ^ 2 ^ 1 - 1 ^ 2 ^ 1 := by
  decide

end Weight

end ATNP
