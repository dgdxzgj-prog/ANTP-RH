module

public import ATNP.Weil.ZeroSum
public import Mathlib.Analysis.PSeries
public import Mathlib.Algebra.Order.Floor.Semiring

@[expose] public section

/-!
# Absolute convergence of weighted zero sums (Month 03 · Week 02)

## Abstract layer (no zeta, no RH)

Let `Z ⊆ ℂ` carry natural weights `w` (e.g. multiplicities) and let `F : ℂ → ℂ`.

* `WeightedCountingBound Z w C d`: every finite piece of `Z` inside
  `|Im ρ| ≤ n` has total weight `≤ C (n+1)^d`.
* `RapidDecayOn Z F K m`: `‖F ρ‖ (1+|Im ρ|)^m ≤ K` on `Z`.

`weightedSummable_of_countingBound_of_decay`: if `m = d + 2`, then
`∑_{ρ∈Z} w(ρ) ‖F ρ‖ < ∞`. Proof: split by unit shells `n ≤ |Im ρ| < n+1`; each shell
contributes `≤ C K 2^d / (n+1)^2`.

## Zeta layer (conditional)

`NontrivialZeroCountingBound C d` is the counting estimate for nontrivial zeros with
multiplicity. It is **not proved** here; the classical `N(T) = O(T log T)` (Riemann–
von Mangoldt, unconditional) implies it with `d = 2`, but that implication is not
formalised. `nontrivialZeroSum_weightedAbsConv_of_countingBound` combines it with the
Month-02 uniform vertical decay of `testMellin` on `Re ∈ [0,1]`: **both** factors of
the pairing term are controlled at the same height because `ρ` and `1 - conj ρ` share
their imaginary part and both have real part in `[0,1]`.

Nothing here assumes RH, Weil positivity, or proves the explicit formula.
-/

namespace ATNP

open Complex Set Finset

/-! ## Abstract hypotheses -/

/-- Weighted polynomial counting bound, stated on finite pieces so that it makes sense
without first proving the height slices finite. -/
def WeightedCountingBound (Z : Set ℂ) (w : ℂ → ℕ) (C : ℝ) (d : ℕ) : Prop :=
  ∀ (n : ℕ) (u : Finset ℂ), (∀ ρ ∈ u, ρ ∈ Z ∧ |ρ.im| ≤ n) →
    ∑ ρ ∈ u, (w ρ : ℝ) ≤ C * ((n : ℝ) + 1) ^ d

/-- Polynomial vertical decay of order `m` on `Z`. -/
def RapidDecayOn (Z : Set ℂ) (F : ℂ → ℂ) (K : ℝ) (m : ℕ) : Prop :=
  ∀ ρ ∈ Z, ‖F ρ‖ * (1 + |ρ.im|) ^ m ≤ K

/-! ## Elementary estimates -/

lemma one_div_nat_add_one_sq_summable :
    Summable fun n : ℕ => 1 / ((n : ℝ) + 1) ^ 2 := by
  have h := (summable_nat_add_iff 1).mpr
    (Real.summable_one_div_nat_pow.mpr (by norm_num : 1 < 2))
  simpa [Nat.cast_add, Nat.cast_one] using h

lemma nat_add_two_pow_le (n d : ℕ) :
    ((n : ℝ) + 2) ^ d ≤ 2 ^ d * ((n : ℝ) + 1) ^ d := by
  rw [← mul_pow]
  gcongr
  have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  linarith

/-- Shell estimate: on `n ≤ |Im ρ|`, decay of order `d+2` against the count
`C (n+2)^d` leaves `C K 2^d / (n+1)^2`. -/
lemma shell_bound {C K W x : ℝ} {n d : ℕ} (hC : 0 ≤ C) (hW : W ≤ C * ((n : ℝ) + 2) ^ d)
    (hx : x * ((n : ℝ) + 1) ^ (d + 2) ≤ K * W) (hK : 0 ≤ K) :
    x ≤ C * K * 2 ^ d * (1 / ((n : ℝ) + 1) ^ 2) := by
  have hpos : (0 : ℝ) < ((n : ℝ) + 1) := by positivity
  have hpow : (0 : ℝ) < ((n : ℝ) + 1) ^ (d + 2) := by positivity
  have hW' : K * W ≤ K * (C * (2 ^ d * ((n : ℝ) + 1) ^ d)) :=
    mul_le_mul_of_nonneg_left (hW.trans
      (mul_le_mul_of_nonneg_left (nat_add_two_pow_le n d) hC)) hK
  have hx' : x ≤ K * (C * (2 ^ d * ((n : ℝ) + 1) ^ d)) / ((n : ℝ) + 1) ^ (d + 2) := by
    rw [le_div_iff₀ hpow]
    exact hx.trans hW'
  refine hx'.trans (le_of_eq ?_)
  field_simp
  ring

/-! ## Abstract absolute convergence -/

/-- **Abstract theorem (RH-free).** Polynomial weighted counting of degree `d` plus
decay of order `d + 2` gives absolute summability of the weighted family. -/
theorem weightedSummable_of_countingBound_of_decay {Z : Set ℂ} {w : ℂ → ℕ} {F : ℂ → ℂ}
    {C K : ℝ} {d : ℕ} (hC : 0 ≤ C) (hK : 0 ≤ K)
    (hcount : WeightedCountingBound Z w C d) (hdecay : RapidDecayOn Z F K (d + 2)) :
    Summable fun ρ : Z => (w ρ.val : ℝ) * ‖F ρ.val‖ := by
  classical
  set f : Z → ℝ := fun ρ => (w ρ.val : ℝ) * ‖F ρ.val‖ with hf
  set shell : Z → ℕ := fun ρ => ⌊|ρ.val.im|⌋₊ with hshell
  set A : ℝ := C * K * 2 ^ d
  have hf0 : 0 ≤ f := fun ρ => by positivity
  have hg : Summable fun n : ℕ => A * (1 / ((n : ℝ) + 1) ^ 2) :=
    one_div_nat_add_one_sq_summable.mul_left A
  refine summable_of_sum_le hf0 (c := ∑' n : ℕ, A * (1 / ((n : ℝ) + 1) ^ 2)) ?_
  intro u
  rw [← Finset.sum_fiberwise_of_maps_to (g := shell) (t := u.image shell)
    (fun ρ hρ => Finset.mem_image_of_mem shell hρ)]
  refine le_trans ?_ (hg.sum_le_tsum (u.image shell) (fun n _ => by positivity))
  refine Finset.sum_le_sum fun n _ => ?_
  -- one shell
  set v : Finset Z := u.filter fun ρ => shell ρ = n
  have hlo : ∀ ρ ∈ v, (n : ℝ) ≤ |ρ.val.im| := by
    intro ρ hρ
    have h := (Finset.mem_filter.mp hρ).2
    rw [← h]
    exact Nat.floor_le (abs_nonneg _)
  have hhi : ∀ ρ ∈ v, |ρ.val.im| ≤ ((n + 1 : ℕ) : ℝ) := by
    intro ρ hρ
    have h := (Finset.mem_filter.mp hρ).2
    have := Nat.lt_floor_add_one |ρ.val.im|
    rw [show (⌊|ρ.val.im|⌋₊ : ℝ) = n by rw [← h]] at this
    push_cast
    exact this.le
  -- total weight of the shell
  set W : ℝ := ∑ ρ ∈ v, (w ρ.val : ℝ)
  have hW : W ≤ C * ((n : ℝ) + 2) ^ d := by
    have h := hcount (n + 1) (v.map (Function.Embedding.subtype _)) (by
      intro ρ hρ
      obtain ⟨ρ', hρ', rfl⟩ := Finset.mem_map.mp hρ
      exact ⟨ρ'.property, hhi ρ' hρ'⟩)
    rw [Finset.sum_map] at h
    have h' : W ≤ C * ((n : ℝ) + 1 + 1) ^ d := by simpa [W] using h
    rwa [show (n : ℝ) + 1 + 1 = (n : ℝ) + 2 by ring] at h'
  -- termwise decay
  have hterm : ∀ ρ ∈ v, f ρ * ((n : ℝ) + 1) ^ (d + 2) ≤ K * (w ρ.val : ℝ) := by
    intro ρ hρ
    have hd := hdecay ρ.val ρ.property
    have hmono : ((n : ℝ) + 1) ^ (d + 2) ≤ (1 + |ρ.val.im|) ^ (d + 2) :=
      pow_le_pow_left₀ (by positivity) (by linarith [hlo ρ hρ]) _
    calc f ρ * ((n : ℝ) + 1) ^ (d + 2)
        = (w ρ.val : ℝ) * (‖F ρ.val‖ * ((n : ℝ) + 1) ^ (d + 2)) := by
          simp only [hf]; ring
      _ ≤ (w ρ.val : ℝ) * (‖F ρ.val‖ * (1 + |ρ.val.im|) ^ (d + 2)) := by
          gcongr
      _ ≤ (w ρ.val : ℝ) * K := by gcongr
      _ = K * (w ρ.val : ℝ) := by ring
  have hsum : (∑ ρ ∈ v, f ρ) * ((n : ℝ) + 1) ^ (d + 2) ≤ K * W := by
    rw [Finset.sum_mul, Finset.mul_sum]
    exact Finset.sum_le_sum hterm
  exact shell_bound hC hW hsum hK

/-- Abstract theorem phrased with the zero-sum vocabulary. -/
theorem ZeroSumWeightedAbsConv.of_countingBound_of_decay {Z : Set ℂ} {w : ℂ → ℕ}
    {G : ℂ → ℂ} {C K : ℝ} {d : ℕ} (hC : 0 ≤ C) (hK : 0 ≤ K)
    (hcount : WeightedCountingBound Z w C d)
    (hdecay : RapidDecayOn Z (zeroPairTerm G) K (d + 2)) :
    ZeroSumWeightedAbsConv G Z w :=
  weightedSummable_of_countingBound_of_decay hC hK hcount hdecay

/-- Finite weighted sets satisfy a counting bound of degree `0`. Sanity check that the
hypothesis is not vacuous in the wrong direction. -/
theorem WeightedCountingBound.of_finite {Z : Set ℂ} (w : ℂ → ℕ) (hZ : Z.Finite) :
    WeightedCountingBound Z w (∑ ρ ∈ hZ.toFinset, (w ρ : ℝ)) 0 := by
  classical
  intro n u hu
  simp only [pow_zero, mul_one]
  refine Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun _ _ _ => by positivity)
  intro ρ hρ
  exact hZ.mem_toFinset.mpr (hu ρ hρ).1

/-! ## Mellin decay on the pairing term -/

lemma one_add_pow_le_two_pow_mul (x : ℝ) (hx : 0 ≤ x) (m : ℕ) :
    (1 + x) ^ m ≤ 2 ^ m * (1 + x ^ m) := by
  rcases m with _ | m
  · norm_num
  have h := add_pow_le (zero_le_one' ℝ) hx (m + 1)
  simp only [one_pow, Nat.add_sub_cancel] at h
  have h2 : (2 : ℝ) ^ m ≤ 2 ^ (m + 1) := pow_le_pow_right₀ (by norm_num) (Nat.le_succ m)
  have hnn : (0 : ℝ) ≤ 1 + x ^ (m + 1) := by positivity
  exact h.trans (mul_le_mul_of_nonneg_right h2 hnn)

/-- Rescale the Month-02 bound from `|t/(2π)|^m` to `(1+|t|)^m`. -/
lemma mellin_bound_rescale {C t y : ℝ} (m : ℕ) (hy : 0 ≤ y)
    (hb : y ≤ C * (1 + |t / (2 * Real.pi)| ^ m)⁻¹) :
    y * (1 + |t|) ^ m ≤ C * (2 ^ m * (2 * Real.pi) ^ m) := by
  have hπ : (1 : ℝ) ≤ 2 * Real.pi := by linarith [Real.two_le_pi]
  have hπ0 : (0 : ℝ) < 2 * Real.pi := by positivity
  set s : ℝ := |t / (2 * Real.pi)|
  have hs0 : 0 ≤ s := abs_nonneg _
  have hts : |t| = 2 * Real.pi * s := by
    simp only [s, abs_div, abs_of_pos hπ0]
    field_simp
  have hden : (0 : ℝ) < 1 + s ^ m := by positivity
  have h1 : (1 + |t|) ^ m ≤ 2 ^ m * (1 + |t| ^ m) :=
    one_add_pow_le_two_pow_mul _ (abs_nonneg t) m
  have h2 : 1 + |t| ^ m ≤ (2 * Real.pi) ^ m * (1 + s ^ m) := by
    rw [hts, mul_pow, mul_add, mul_one]
    have : (1 : ℝ) ≤ (2 * Real.pi) ^ m := one_le_pow₀ hπ
    linarith
  have hy' : y * (1 + s ^ m) ≤ C := by
    have := mul_le_mul_of_nonneg_right hb hden.le
    rwa [mul_assoc, inv_mul_cancel₀ hden.ne', mul_one] at this
  calc y * (1 + |t|) ^ m
      ≤ y * (2 ^ m * ((2 * Real.pi) ^ m * (1 + s ^ m))) := by
        gcongr; exact h1.trans (mul_le_mul_of_nonneg_left h2 (by positivity))
    _ = y * (1 + s ^ m) * (2 ^ m * (2 * Real.pi) ^ m) := by ring
    _ ≤ C * (2 ^ m * (2 * Real.pi) ^ m) := by gcongr

/-- Pairing-term decay on any set whose points have real part in `[0,1]`. Both
factors `G(ρ)` and `G(1 - conj ρ)` are evaluated at real part in `[0,1]` and at the
same imaginary part, so the uniform strip bound applies to each. -/
theorem rapidDecayOn_zeroPairTerm_testMellin (g : WeilTestFunction) (Z : Set ℂ)
    (hZ : ∀ ρ ∈ Z, ρ.re ∈ Icc (0 : ℝ) 1) (m : ℕ) :
    ∃ K : ℝ, 0 ≤ K ∧ RapidDecayOn Z (zeroPairTerm (testMellin g)) K m := by
  obtain ⟨C, hC, hb⟩ := exists_uniform_vertical_decay_bound g 0 1 m
  refine ⟨C * (2 ^ m * (2 * Real.pi) ^ m) * C, by positivity, ?_⟩
  intro ρ hρ
  have hre := hZ ρ hρ
  have hre' : (1 - ρ.re) ∈ Icc (0 : ℝ) 1 := ⟨by linarith [hre.2], by linarith [hre.1]⟩
  have hρeq : ρ = (ρ.re : ℂ) + (ρ.im : ℂ) * I := (re_add_im ρ).symm
  have h1eq : 1 - star ρ = ((1 - ρ.re : ℝ) : ℂ) + (ρ.im : ℂ) * I := by
    apply Complex.ext <;> simp
  have hb1 := hb ρ.re hre ρ.im
  have hb2 := hb (1 - ρ.re) hre' ρ.im
  rw [← hρeq] at hb1
  rw [← h1eq] at hb2
  have hfirst := mellin_bound_rescale m (norm_nonneg _) hb1
  have hsecond : ‖testMellin g (1 - star ρ)‖ ≤ C := by
    refine hb2.trans ?_
    have hge : (1 : ℝ) ≤ 1 + |ρ.im / (2 * Real.pi)| ^ m := by
      have : (0 : ℝ) ≤ |ρ.im / (2 * Real.pi)| ^ m := by positivity
      linarith
    calc C * (1 + |ρ.im / (2 * Real.pi)| ^ m)⁻¹ ≤ C * 1 := by
          gcongr; exact inv_le_one_of_one_le₀ hge
      _ = C := mul_one C
  have hnorm : ‖zeroPairTerm (testMellin g) ρ‖ =
      ‖testMellin g ρ‖ * ‖testMellin g (1 - star ρ)‖ := by
    simp [zeroPairTerm]
  rw [hnorm]
  calc ‖testMellin g ρ‖ * ‖testMellin g (1 - star ρ)‖ * (1 + |ρ.im|) ^ m
      = (‖testMellin g ρ‖ * (1 + |ρ.im|) ^ m) * ‖testMellin g (1 - star ρ)‖ := by ring
    _ ≤ C * (2 ^ m * (2 * Real.pi) ^ m) * C := by
        gcongr

/-! ## Conditional zeta bridge -/

/-- The set of nontrivial zeros (open critical strip). -/
def nontrivialZeroSet : Set ℂ := {ρ | NontrivialZero ρ}

lemma nontrivialZeroSet_re_mem_Icc : ∀ ρ ∈ nontrivialZeroSet, ρ.re ∈ Icc (0 : ℝ) 1 :=
  fun _ hρ => ⟨hρ.2.1.le, hρ.2.2.le⟩

/-- **Hypothesis (not proved here).** Multiplicity-weighted polynomial counting of
nontrivial zeros by `|Im ρ|`. Classical Riemann–von Mangoldt
(`N(T) = (T/2π) log(T/2π) − T/2π + O(log T)`, unconditional) implies this with `d = 2`;
that implication is not formalised in this repository or in Mathlib `v4.37.0`. -/
def NontrivialZeroCountingBound (C : ℝ) (d : ℕ) : Prop :=
  WeightedCountingBound nontrivialZeroSet zeroMultiplicity C d

/-- **Conditional theorem.** Under a polynomial counting bound (no RH), the
multiplicity-weighted pairing sum over all nontrivial zeros converges absolutely for
every Weil test function. -/
theorem nontrivialZeroSum_weightedAbsConv_of_countingBound (g : WeilTestFunction)
    {C : ℝ} {d : ℕ} (hC : 0 ≤ C) (hcount : NontrivialZeroCountingBound C d) :
    ZeroSumWeightedAbsConv (testMellin g) nontrivialZeroSet zeroMultiplicity := by
  obtain ⟨K, hK, hdecay⟩ :=
    rapidDecayOn_zeroPairTerm_testMellin g nontrivialZeroSet nontrivialZeroSet_re_mem_Icc (d + 2)
  exact ZeroSumWeightedAbsConv.of_countingBound_of_decay hC hK hcount hdecay

/-- The multiplicity-aware zero sum over all nontrivial zeros, **given** a counting
bound. The counting bound is an explicit argument, not a proved fact. -/
noncomputable def nontrivialMultiplicityZeroSum (g : WeilTestFunction) {C : ℝ} {d : ℕ}
    (hC : 0 ≤ C) (hcount : NontrivialZeroCountingBound C d) : MultiplicityZeroSum where
  g := g
  G := testMellin g
  zeros := nontrivialZeroSet
  weight := zeroMultiplicity
  weightedAbsConv := nontrivialZeroSum_weightedAbsConv_of_countingBound g hC hcount

end ATNP
