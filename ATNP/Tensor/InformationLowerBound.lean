module

public import ATNP.Tensor.InformationGain
public import Mathlib.FieldTheory.Finite.Basic

@[expose] public section

/-!
# Dimension bounds for ΔI and the obstruction (Month 07 · Week 03)

Everything is finite-dimensional. No infinite tensor product, no limit, no `ζ`, no Euler factors.
`ΔI` and `e` are the fixed definitions `multiInfo` and `gainRate` of
`ATNP.Tensor.InformationGain` (entropies only; no relative entropy).

Results (new this week):

1. `entropy_le_log_card`: `S(ρ) ≤ log d`.
2. `multiInfo_le_sum_log_card`: **`ΔI ≤ ∑_o log d_o`**.
3. `gainRate_le_log`, `gainRate_le_log_max`: **`e ≤ log D`** whenever every local dimension is at
   most `D`. For any `O`, `e ≤ log (sup_o d_o)` with the natural-number `Finset.sup` (the supremum
   over the empty set is `0`); for `O ≠ ∅` this is `e ≤ max_{o ∈ O} log d_o`. For `|O| = 0`
   Lean's `x / 0 = 0` gives `e = 0`, so the statements need no hypothesis `N_out > 0`.
4. `not_sqrt_log_lower_bound`, `not_sqrt_log_lower_bound_gainRate`: **Obstruction (kept)**. For a
   family of networks with uniformly bounded local dimension there is no `c > 0` with
   `e ≥ c √(log m)` for all sufficiently large `m` (a fortiori not for all `m`). Any such lower
   bound needs unbounded local dimension.
5. `frobenius_comp_eq`: on a prime site `ℤ/p` the Frobenius `x ↦ x^{p^r}` is the identity, so the
   induced relabelling of `ℂ[ℤ/p]` is the identity and cannot amplify `ΔI`. No qualified
   amplification channel is constructed; `m` enters no theorem except through the bound in 4.
-/

namespace ATNP

open Matrix Finset Real
open scoped ComplexOrder

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- **Entropy upper bound** `S(ρ) ≤ log d`. -/
theorem entropy_le_log_card {ρ : Matrix n n ℂ} (h : IsDensityMatrix ρ) :
    entropy h.isHermitian ≤ log (Fintype.card n) := by
  rcases isEmpty_or_nonempty n with hn | hn
  · have := h.sum_eigenvalues
    simp at this
  have hN : (0 : ℝ) < Fintype.card n := by exact_mod_cast Fintype.card_pos
  have := sum_negMulLog_le_of_gibbs (h.isHermitian.eigenvalues) (fun _ => (Fintype.card n : ℝ)⁻¹)
    (fun i => h.posSemidef.eigenvalues_nonneg i) (fun _ => inv_nonneg.2 hN.le) h.sum_eigenvalues
    (by simp [hN.ne']) (fun _ _ => inv_pos.2 hN)
  unfold entropy
  refine this.trans (le_of_eq ?_)
  simp only [log_inv, mul_neg, neg_neg, ← Finset.sum_mul, h.sum_eigenvalues, one_mul]

/-! ### Dimension bounds and the obstruction -/

section Bounds

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {σ : ι → Type*} [∀ i, Fintype (σ i)]
  [∀ i, DecidableEq (σ i)]

/-- **Upper bound** `ΔI ≤ ∑_o log d_o`. -/
theorem multiInfo_le_sum_log_card {ρ : Matrix (∀ i, σ i) (∀ i, σ i) ℂ} (h : IsDensityMatrix ρ) :
    multiInfo h ≤ ∑ o, Real.log (Fintype.card (σ o)) := by
  have := Finset.sum_le_sum fun o (_ : o ∈ Finset.univ) => entropy_le_log_card (h.siteMarg o)
  have := entropy_nonneg h
  unfold multiInfo
  linarith

/-- **Gain-rate bound** `e ≤ log D` whenever every local dimension is at most `D`. -/
theorem gainRate_le_log {ρ : Matrix (∀ i, σ i) (∀ i, σ i) ℂ} (h : IsDensityMatrix ρ) (D : ℕ)
    (hD : ∀ o, Fintype.card (σ o) ≤ D) : gainRate h ≤ Real.log D := by
  have hlogD : 0 ≤ Real.log D := Real.log_natCast_nonneg D
  rcases Nat.eq_zero_or_pos (Fintype.card ι) with h0 | hpos
  · simp [gainRate, h0, hlogD]
  have hle : ∀ o, Real.log (Fintype.card (σ o)) ≤ Real.log D := by
    intro o
    rcases Nat.eq_zero_or_pos (Fintype.card (σ o)) with hc | hc
    · simp [hc, hlogD]
    · exact Real.log_le_log (by exact_mod_cast hc) (by exact_mod_cast hD o)
  have hsum : multiInfo h ≤ Fintype.card ι * Real.log D := by
    refine (multiInfo_le_sum_log_card h).trans ?_
    calc ∑ o, Real.log (Fintype.card (σ o)) ≤ ∑ _o : ι, Real.log D :=
          Finset.sum_le_sum fun o _ => hle o
      _ = Fintype.card ι * Real.log D := by simp
  rw [gainRate, div_le_iff₀ (by exact_mod_cast hpos)]
  linarith

/-- **Gain-rate bound** `e ≤ max_o log d_o`. -/
theorem gainRate_le_log_max {ρ : Matrix (∀ i, σ i) (∀ i, σ i) ℂ} (h : IsDensityMatrix ρ) :
    gainRate h ≤ Real.log ((Finset.univ.sup fun o => Fintype.card (σ o) : ℕ) : ℝ) :=
  gainRate_le_log h _ fun o => Finset.le_sup (f := fun o => Fintype.card (σ o)) (Finset.mem_univ o)

end Bounds

/-- **Obstruction**: a function bounded by `log D` admits no eventual lower bound `c √(log m)`,
`c > 0`. -/
theorem not_sqrt_log_lower_bound (E : ℕ → ℝ) (D : ℕ) (hE : ∀ m, E m ≤ Real.log D) :
    ¬ ∃ c > 0, ∃ M₀ : ℕ, ∀ m ≥ M₀, c * √(Real.log m) ≤ E m := by
  rintro ⟨c, hc, M₀, hlow⟩
  set K := Real.log D / c
  obtain ⟨m', hm'⟩ := exists_nat_ge (Real.exp ((K + 1) ^ 2))
  set m := max M₀ m'
  have hm : Real.exp ((K + 1) ^ 2) ≤ m := hm'.trans (by exact_mod_cast le_max_right M₀ m')
  have hmpos : (0 : ℝ) < m := (Real.exp_pos _).trans_le hm
  have hlog : (K + 1) ^ 2 ≤ Real.log m := by
    rw [← Real.log_exp ((K + 1) ^ 2)]
    exact Real.log_le_log (Real.exp_pos _) hm
  have hsqrt : K + 1 ≤ √(Real.log m) := Real.le_sqrt_of_sq_le hlog
  have h1 := hlow m (le_max_left M₀ m')
  have h2 := hE m
  have h3 : c * (K + 1) ≤ c * √(Real.log m) := mul_le_mul_of_nonneg_left hsqrt hc.le
  have h4 : c * K = Real.log D := by simp only [K]; field_simp
  nlinarith

/-- **Obstruction for network families** with uniformly bounded local dimension. -/
theorem not_sqrt_log_lower_bound_gainRate {ι : ℕ → Type*} [∀ m, Fintype (ι m)]
    [∀ m, DecidableEq (ι m)] {σ : ∀ m, ι m → Type*} [∀ m i, Fintype (σ m i)]
    [∀ m i, DecidableEq (σ m i)] {ρ : ∀ m, Matrix (∀ i, σ m i) (∀ i, σ m i) ℂ}
    (h : ∀ m, IsDensityMatrix (ρ m)) (D : ℕ) (hD : ∀ m o, Fintype.card (σ m o) ≤ D) :
    ¬ ∃ c > 0, ∃ M₀ : ℕ, ∀ m ≥ M₀, c * √(Real.log m) ≤ gainRate (h m) :=
  not_sqrt_log_lower_bound _ D fun m => gainRate_le_log (h m) D (hD m)

/-- **Frobenius is trivial on prime sites**: `x ↦ x^{p^r}` is the identity of `ℤ/p`, so the induced
relabelling of `ℂ[ℤ/p]` is the identity. -/
theorem frobenius_comp_eq (p r : ℕ) [Fact p.Prime] (ψ : ZMod p → ℂ) :
    (fun x => ψ (x ^ p ^ r)) = ψ :=
  funext fun x => by rw [ZMod.pow_card_pow]

end ATNP
