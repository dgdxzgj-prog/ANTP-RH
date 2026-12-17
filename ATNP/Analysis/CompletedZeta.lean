module

public import ATNP.Basic.Definitions
public import Mathlib.Analysis.SpecialFunctions.Gamma.Deligne
public import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

@[expose] public section

/-!
# The completed functions ξ and Ξ

`xi` is the standard pointwise product

`ξ(s) = (1/2) * s * (s - 1) * Gammaℝ s * riemannZeta s`,

and `Gammaℝ s = π ^ (-s / 2) * Gamma (s / 2)`. `Xi t = xi (1/2 + I * t)`.

Mathlib already has `completedRiemannZeta` (`Λ`) and `completedRiemannZeta₀` (`Λ₀`).
This file does not define another zeta. `xi_eq_half_mul_completedRiemannZeta` is the
relation between `ξ` and `Λ`: it needs `s ≠ 0` and `Gammaℝ s ≠ 0`.
`completedRiemannZeta_eq` then rewrites `Λ` as `Λ₀` minus `1/s + 1/(1-s)`.

Mathlib's `Gamma` and `riemannZeta` are total functions. At `s = 0`, `s = 1`, and the
points `s = -2n` where `Gammaℝ` vanishes, those values are not the values of the
classical entire `ξ`. The lemmas below do not call those points nontrivial zeros.

`classicalXi` is a different function. It is built from the entire `completedRiemannZeta₀`
by the algebraic cancellation of the polar terms `1/s + 1/(1-s)`, not by renaming `xi`.
`xi_ne_classicalXi_zero` and `xi_ne_classicalXi_one` show that the two functions differ
at the poles. They agree on the open critical strip, including the critical line.
-/

namespace ATNP

open Complex

lemma re_one_sub (s : ℂ) : (1 - s).re = 1 - s.re := by
  simp [sub_re, one_re]

/-- `ξ(s) = (1/2) s (s-1) π^{-s/2} Γ(s/2) ζ(s)`, written with Mathlib's `Gammaℝ`. -/
noncomputable def xi (s : ℂ) : ℂ :=
  (1 / 2) * s * (s - 1) * Gammaℝ s * riemannZeta s

/-- `Ξ(t) = ξ(1/2 + i t)`. -/
noncomputable def Xi (t : ℝ) : ℂ :=
  xi ((1 / 2 : ℂ) + (t : ℂ) * I)

/-- Off `s = 0` and the zeros of `Gammaℝ`, Mathlib's formula `ζ = Λ / Gammaℝ` rearranges. -/
theorem completedRiemannZeta_eq_Gammaℝ_mul_zeta {s : ℂ} (hs : s ≠ 0) (hΓ : Gammaℝ s ≠ 0) :
    completedRiemannZeta s = Gammaℝ s * riemannZeta s := by
  rw [riemannZeta_def_of_ne_zero hs, mul_div_cancel₀ _ hΓ]

theorem xi_eq_half_mul_completedRiemannZeta {s : ℂ} (hs : s ≠ 0) (hΓ : Gammaℝ s ≠ 0) :
    xi s = (1 / 2) * s * (s - 1) * completedRiemannZeta s := by
  unfold xi
  rw [mul_assoc, completedRiemannZeta_eq_Gammaℝ_mul_zeta hs hΓ]

/-- The same identity with `Λ₀`, using `completedRiemannZeta_eq` at every `s`. -/
theorem xi_eq_half_mul_completedRiemannZeta₀ {s : ℂ} (hs : s ≠ 0) (hΓ : Gammaℝ s ≠ 0) :
    xi s =
      (1 / 2) * s * (s - 1) * (completedRiemannZeta₀ s - 1 / s - 1 / (1 - s)) := by
  rw [xi_eq_half_mul_completedRiemannZeta hs hΓ, completedRiemannZeta_eq]

/-- `ξ(1-s) = ξ(s)` where both sides match `(1/2) s (s-1) Λ(s)`.

`completedRiemannZeta_one_sub` has no side condition. The hypotheses here are exactly
what `xi_eq_half_mul_completedRiemannZeta` needs at `s` and at `1 - s`.
-/
theorem xi_one_sub {s : ℂ} (hs0 : s ≠ 0) (hs1 : s ≠ 1) (hΓ : Gammaℝ s ≠ 0)
    (hΓ' : Gammaℝ (1 - s) ≠ 0) : xi (1 - s) = xi s := by
  have h1s : 1 - s ≠ 0 := by
    intro h
    exact hs1 (sub_eq_zero.mp h).symm
  rw [xi_eq_half_mul_completedRiemannZeta h1s hΓ',
    xi_eq_half_mul_completedRiemannZeta hs0 hΓ, completedRiemannZeta_one_sub]
  ring

theorem xi_eq_half_mul_completed_of_strip {s : ℂ} (h0 : 0 < s.re) (_h1 : s.re < 1) :
    xi s = (1 / 2) * s * (s - 1) * completedRiemannZeta s := by
  have hs0 : s ≠ 0 := by
    rintro rfl
    simp [zero_re] at h0
  exact xi_eq_half_mul_completedRiemannZeta hs0 (Gammaℝ_ne_zero_of_re_pos h0)

/-- In the open strip both `s` and `1 - s` satisfy the hypotheses of `xi_one_sub`. -/
theorem xi_one_sub_of_strip {s : ℂ} (h0 : 0 < s.re) (h1 : s.re < 1) :
    xi (1 - s) = xi s := by
  have hs0 : s ≠ 0 := by
    rintro rfl
    simp [zero_re] at h0
  have hs1 : s ≠ 1 := by
    rintro rfl
    simp [one_re] at h1
  have h0' : 0 < (1 - s).re := by
    rw [re_one_sub]
    linarith
  exact xi_one_sub hs0 hs1 (Gammaℝ_ne_zero_of_re_pos h0) (Gammaℝ_ne_zero_of_re_pos h0')

/-- Inside the open strip the polynomial factor and `Gammaℝ` are nonzero, so `ξ` and `ζ`
vanish together. `s = 0` and `s = 1` are outside this argument. -/
theorem xi_eq_zero_iff_riemannZeta_eq_zero_of_strip {s : ℂ} (h0 : 0 < s.re) (h1 : s.re < 1) :
    xi s = 0 ↔ riemannZeta s = 0 := by
  have hs0 : s ≠ 0 := by
    rintro rfl
    simp [zero_re] at h0
  have hs1 : s ≠ 1 := by
    rintro rfl
    simp [one_re] at h1
  have hΓ : Gammaℝ s ≠ 0 := Gammaℝ_ne_zero_of_re_pos h0
  have hhalf : (1 / 2 : ℂ) ≠ 0 := by norm_num
  have hs1' : s - 1 ≠ 0 := sub_ne_zero.mpr hs1
  constructor
  · intro h
    unfold xi at h
    obtain h | hz := mul_eq_zero.mp h
    · obtain h | hΓ0 := mul_eq_zero.mp h
      · obtain h | hs10 := mul_eq_zero.mp h
        · obtain hhalf0 | hs0' := mul_eq_zero.mp h
          · exact absurd hhalf0 hhalf
          · exact absurd hs0' hs0
        · exact absurd hs10 hs1'
      · exact absurd hΓ0 hΓ
    · exact hz
  · intro hz
    unfold xi
    rw [hz, mul_zero]

theorem xi_eq_zero_of_nontrivialZero {s : ℂ} (h : NontrivialZero s) : xi s = 0 := by
  rcases h with ⟨hz, h0, h1⟩
  exact (xi_eq_zero_iff_riemannZeta_eq_zero_of_strip h0 h1).2 hz

theorem nontrivialZero_of_xi_eq_zero_of_strip {s : ℂ} (h0 : 0 < s.re) (h1 : s.re < 1)
    (hxi : xi s = 0) : NontrivialZero s :=
  ⟨(xi_eq_zero_iff_riemannZeta_eq_zero_of_strip h0 h1).1 hxi, h0, h1⟩

/-- Nontrivial zeros are symmetric under `s ↦ 1 - s`. This uses `Λ(1-s) = Λ(s)`, not the
cosine form of `riemannZeta_one_sub`. -/
theorem nontrivialZero_one_sub {s : ℂ} (h : NontrivialZero s) : NontrivialZero (1 - s) := by
  rcases h with ⟨hz, h0, h1⟩
  have hxi : xi (1 - s) = 0 := by
    rw [xi_one_sub_of_strip h0 h1]
    exact (xi_eq_zero_iff_riemannZeta_eq_zero_of_strip h0 h1).2 hz
  have h0' : 0 < (1 - s).re := by
    rw [re_one_sub]
    linarith
  have h1' : (1 - s).re < 1 := by
    rw [re_one_sub]
    linarith
  exact nontrivialZero_of_xi_eq_zero_of_strip h0' h1' hxi

theorem not_nontrivialZero_zero : ¬ NontrivialZero (0 : ℂ) := by
  intro h
  rcases h with ⟨_, hpos, _⟩
  simp [zero_re] at hpos

theorem not_nontrivialZero_one : ¬ NontrivialZero (1 : ℂ) := by
  intro h
  rcases h with ⟨_, _, hlt⟩
  simp [one_re] at hlt

/-- `Gammaℝ s = 0` only for `s = -2n` (`Gammaℝ_eq_zero_iff`), hence not in the open strip. -/
theorem not_nontrivialZero_of_Gammaℝ_eq_zero {s : ℂ} (hΓ : Gammaℝ s = 0) :
    ¬ NontrivialZero s := by
  intro h
  rcases h with ⟨_, hpos, _⟩
  exact Gammaℝ_ne_zero_of_re_pos hpos hΓ

theorem Gammaℝ_zero_re_nonpos {s : ℂ} (hΓ : Gammaℝ s = 0) : s.re ≤ 0 := by
  obtain ⟨n, hn⟩ := Gammaℝ_eq_zero_iff.1 hΓ
  have hre : s.re = -((2 * n : ℕ) : ℝ) := by
    rw [hn]
    simp [neg_re, natCast_re]
  have hnat : (0 : ℝ) ≤ ((2 * n : ℕ) : ℝ) := by positivity
  linarith

/-- At a trivial zero, Mathlib's `Gammaℝ` vanishes, so `xi_eq_half_mul_completedRiemannZeta`
does not apply. These points are already outside the open strip. -/
theorem Gammaℝ_eq_zero_at_trivialZero (n : ℕ) : Gammaℝ (-2 * ((n : ℂ) + 1)) = 0 := by
  refine Gammaℝ_eq_zero_iff.2 ⟨n + 1, ?_⟩
  push_cast
  ring

theorem re_one_half_add_it (t : ℝ) : ((1 / 2 : ℂ) + (t : ℂ) * I).re = 1 / 2 := by
  simp [add_re, mul_re, ofReal_re, ofReal_im, I_re, I_im]

theorem criticalLine_one_half_add_it (t : ℝ) :
    CriticalLine ((1 / 2 : ℂ) + (t : ℂ) * I) := by
  unfold CriticalLine
  exact re_one_half_add_it t

theorem Xi_eq_zero_iff_riemannZeta_eq_zero (t : ℝ) :
    Xi t = 0 ↔ riemannZeta ((1 / 2 : ℂ) + (t : ℂ) * I) = 0 := by
  unfold Xi
  refine xi_eq_zero_iff_riemannZeta_eq_zero_of_strip ?_ ?_
  · rw [re_one_half_add_it]
    norm_num
  · rw [re_one_half_add_it]
    norm_num

/-- The functional equation on the critical line: `Ξ(-t) = Ξ(t)`. -/
theorem Xi_neg (t : ℝ) : Xi (-t) = Xi t := by
  unfold Xi
  have h0 : 0 < ((1 / 2 : ℂ) + (t : ℂ) * I).re := by
    rw [re_one_half_add_it]
    norm_num
  have h1 : ((1 / 2 : ℂ) + (t : ℂ) * I).re < 1 := by
    rw [re_one_half_add_it]
    norm_num
  have hcast : ((-t : ℝ) : ℂ) = -(t : ℂ) := by simp
  rw [hcast]
  have harg : (1 / 2 : ℂ) + (-(t : ℂ)) * I = 1 - ((1 / 2 : ℂ) + (t : ℂ) * I) := by
    ring
  rw [harg]
  exact xi_one_sub_of_strip h0 h1

/-!
## The classical entire function

`completedRiemannZeta₀` is entire. Off `s = 0` and `s = 1`,
`(1/2) s (s-1) Λ(s) = (1/2) s (s-1) Λ₀(s) + 1/2`.
The right-hand side is `classicalXi`. It is not a renaming of `xi`.
-/

/-- Classical entire ξ, from Mathlib's entire `Λ₀`. This is not `xi`. -/
noncomputable def classicalXi (s : ℂ) : ℂ :=
  (1 / 2) * s * (s - 1) * completedRiemannZeta₀ s + 1 / 2

theorem differentiable_classicalXi : Differentiable ℂ classicalXi := by
  intro s
  unfold classicalXi
  refine DifferentiableAt.add ?_ (differentiableAt_const _)
  refine DifferentiableAt.mul ?_ (differentiable_completedZeta₀ s)
  refine DifferentiableAt.mul (DifferentiableAt.mul (differentiableAt_const _)
    differentiableAt_id) ?_
  exact differentiableAt_id.sub (differentiableAt_const _)

theorem classicalXi_one_sub (s : ℂ) : classicalXi (1 - s) = classicalXi s := by
  unfold classicalXi
  rw [completedRiemannZeta₀_one_sub]
  ring

theorem classicalXi_zero : classicalXi 0 = 1 / 2 := by
  unfold classicalXi
  ring

theorem classicalXi_one : classicalXi 1 = 1 / 2 := by
  unfold classicalXi
  ring

theorem xi_zero : xi 0 = 0 := by
  unfold xi
  simp [mul_zero, zero_mul]

theorem xi_one : xi 1 = 0 := by
  unfold xi
  simp [sub_self, mul_zero, zero_mul]

theorem xi_ne_classicalXi_zero : xi 0 ≠ classicalXi 0 := by
  rw [xi_zero, classicalXi_zero]
  norm_num

theorem xi_ne_classicalXi_one : xi 1 ≠ classicalXi 1 := by
  rw [xi_one, classicalXi_one]
  norm_num

theorem xi_eq_zero_of_Gammaℝ_eq_zero {s : ℂ} (hΓ : Gammaℝ s = 0) : xi s = 0 := by
  unfold xi
  rw [hΓ]
  simp

/-- Off the poles of `Λ` and the zeros of `Gammaℝ`, the pointwise product equals `classicalXi`. -/
theorem xi_eq_classicalXi {s : ℂ} (hs0 : s ≠ 0) (hs1 : s ≠ 1) (hΓ : Gammaℝ s ≠ 0) :
    xi s = classicalXi s := by
  rw [xi_eq_half_mul_completedRiemannZeta₀ hs0 hΓ]
  unfold classicalXi
  have h1s : 1 - s ≠ 0 := sub_ne_zero.mpr hs1.symm
  have hdiv : (s - 1) / (1 - s) = -1 := by
    have hneg : 1 - s = -(s - 1) := by ring
    rw [hneg]
    field_simp [sub_ne_zero.mpr hs1]
  have hcancel :
      (1 / 2) * s * (s - 1) * (1 / s) + (1 / 2) * s * (s - 1) * (1 / (1 - s)) = -1 / 2 := by
    have h1 : (1 / 2) * s * (s - 1) * (1 / s) = (1 / 2) * (s - 1) := by
      field_simp [hs0]
    have h2 : (1 / 2) * s * (s - 1) * (1 / (1 - s)) = (1 / 2) * s * ((s - 1) / (1 - s)) := by
      field_simp [h1s]
    rw [h1, h2, hdiv]
    ring
  calc
    (1 / 2) * s * (s - 1) * (completedRiemannZeta₀ s - 1 / s - 1 / (1 - s))
        = (1 / 2) * s * (s - 1) * completedRiemannZeta₀ s
          - ((1 / 2) * s * (s - 1) * (1 / s)
            + (1 / 2) * s * (s - 1) * (1 / (1 - s))) := by
          ring
    _ = (1 / 2) * s * (s - 1) * completedRiemannZeta₀ s - (-1 / 2) := by rw [hcancel]
    _ = (1 / 2) * s * (s - 1) * completedRiemannZeta₀ s + 1 / 2 := by ring

theorem xi_eq_classicalXi_of_strip {s : ℂ} (h0 : 0 < s.re) (h1 : s.re < 1) :
    xi s = classicalXi s := by
  have hs0 : s ≠ 0 := by
    rintro rfl
    simp [zero_re] at h0
  have hs1 : s ≠ 1 := by
    rintro rfl
    simp [one_re] at h1
  exact xi_eq_classicalXi hs0 hs1 (Gammaℝ_ne_zero_of_re_pos h0)

/-- On the critical line the pointwise product and the entire function agree. -/
theorem classicalXi_eq_xi_on_critical_line (t : ℝ) :
    classicalXi ((1 / 2 : ℂ) + (t : ℂ) * I) = xi ((1 / 2 : ℂ) + (t : ℂ) * I) := by
  symm
  refine xi_eq_classicalXi_of_strip ?_ ?_
  · rw [re_one_half_add_it]
    norm_num
  · rw [re_one_half_add_it]
    norm_num

end ATNP
