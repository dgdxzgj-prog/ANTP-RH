module

public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.LSeries.RiemannZeta
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

@[expose] public section

/-!
# Prime excess from an off-line zero: elementary steps (Month 08 · Week 03)

Number-theory layer, `K = ℚ` only. This module **does not prove any prime excess
unconditionally**. It contains only steps that do not use the explicit formula, and states the
Landau-type oscillation theorem as an **unproven `Prop`**. No tensor, no Weil, no Bost–Connes,
no external code. All definitions are new this week.

* `mertensWeight p = (p - 1) / p² · log p`, the weight of the external tensor estimate for
  `K = ℚ`; `0 ≤ mertensWeight p ≤ log p / p` (`mertensWeight_nonneg`, `mertensWeight_le`).
* `PsiExcess c β` / `PsiDeficit c β`: `ψ(x) - x ≥ c x^β` / `≤ -c x^β` for arbitrarily large `x`
  (frequently, not eventually); `ThetaExcess`, `ThetaDeficit` likewise for `θ`.
* Prime powers are negligible above exponent `1/2`: since `ψ - θ ≤ 2 √x log x` (Mathlib),
  `PsiExcess c β → ThetaExcess c' β` for `β > 1/2`, `c' < c` (`thetaExcess_of_psiExcess`);
  deficits transfer with the same constant (`thetaDeficit_of_psiDeficit`).
* A frequent excess `c x^β` with `c > 0` rules out `O(x^α)` for `α < β`
  (`not_isBigO_of_psiExcess`, `not_isBigO_of_thetaExcess`).
* `LandauOscillationStatement` (**unproven**; literature: Landau–Ingham, Montgomery–Vaughan
  §15.1, not checked here; Mathlib has no Landau theorem): for a zero `ρ` with
  `1/2 < re ρ < 1` and `c < 1/‖ρ‖`, both `PsiExcess c (re ρ)` and `PsiDeficit c (re ρ)`.
  `thetaOscillation_of_landau` is **conditional** on it.

"Frequently" controls no prescribed scale. The windowed, every-scale excess needed by the
external tensor construction is not stated here.
-/

namespace ATNP

open Filter Real Asymptotics
open scoped Chebyshev

/-- The prime weight `(p - 1) / p² · log p`. -/
noncomputable def mertensWeight (p : ℕ) : ℝ := ((p : ℝ) - 1) / (p : ℝ) ^ 2 * Real.log p

theorem mertensWeight_nonneg {p : ℕ} (hp : 1 ≤ p) : 0 ≤ mertensWeight p := by
  have h1 : (1 : ℝ) ≤ p := by exact_mod_cast hp
  unfold mertensWeight
  exact mul_nonneg (div_nonneg (by linarith) (by positivity)) (Real.log_nonneg h1)

theorem mertensWeight_le {p : ℕ} (hp : 1 ≤ p) : mertensWeight p ≤ Real.log p / p := by
  have h1 : (1 : ℝ) ≤ p := by exact_mod_cast hp
  have hpos : (0 : ℝ) < p := by linarith
  have hlog : 0 ≤ Real.log p := Real.log_nonneg h1
  have hfrac : ((p : ℝ) - 1) / (p : ℝ) ^ 2 ≤ 1 / p := by
    rw [div_le_div_iff₀ (by positivity) hpos]
    nlinarith
  unfold mertensWeight
  calc ((p : ℝ) - 1) / (p : ℝ) ^ 2 * Real.log p ≤ 1 / p * Real.log p :=
        mul_le_mul_of_nonneg_right hfrac hlog
    _ = Real.log p / p := by ring

/-- `ψ(x) - x ≥ c x^β` for arbitrarily large `x`. -/
def PsiExcess (c β : ℝ) : Prop := ∃ᶠ x : ℝ in atTop, c * x ^ β ≤ ψ x - x

/-- `ψ(x) - x ≤ -c x^β` for arbitrarily large `x`. -/
def PsiDeficit (c β : ℝ) : Prop := ∃ᶠ x : ℝ in atTop, ψ x - x ≤ -(c * x ^ β)

/-- `θ(x) - x ≥ c x^β` for arbitrarily large `x`. -/
def ThetaExcess (c β : ℝ) : Prop := ∃ᶠ x : ℝ in atTop, c * x ^ β ≤ θ x - x

/-- `θ(x) - x ≤ -c x^β` for arbitrarily large `x`. -/
def ThetaDeficit (c β : ℝ) : Prop := ∃ᶠ x : ℝ in atTop, θ x - x ≤ -(c * x ^ β)

/-- For `β > 1/2`, `2 √x log x ≤ ε x^β` for all large `x`. -/
theorem eventually_two_sqrt_mul_log_le {β ε : ℝ} (hβ : 1 / 2 < β) (hε : 0 < ε) :
    ∀ᶠ x : ℝ in atTop, 2 * √x * Real.log x ≤ ε * x ^ β := by
  have h := (isLittleO_log_rpow_atTop (r := β - 1 / 2) (by linarith)).bound
    (c := ε / 2) (by positivity)
  filter_upwards [h, eventually_ge_atTop 1] with x hx hx1
  have hx0 : 0 < x := by linarith
  have hlog : 0 ≤ Real.log x := Real.log_nonneg hx1
  rw [Real.norm_of_nonneg hlog, Real.norm_of_nonneg (Real.rpow_nonneg hx0.le _)] at hx
  have hsplit : x ^ β = √x * x ^ (β - 1 / 2) := by
    rw [Real.sqrt_eq_rpow, ← Real.rpow_add hx0]
    ring_nf
  rw [hsplit]
  have hs : 0 ≤ √x := Real.sqrt_nonneg x
  nlinarith [mul_le_mul_of_nonneg_left hx hs]

/-- Prime powers are negligible above exponent `1/2`: a frequent `ψ`-excess `c x^β` gives a
frequent `θ`-excess `c' x^β` for every `c' < c`. -/
theorem thetaExcess_of_psiExcess {c c' β : ℝ} (h : PsiExcess c β) (hβ : 1 / 2 < β)
    (hc : c' < c) : ThetaExcess c' β := by
  refine h.mp ?_
  filter_upwards [eventually_two_sqrt_mul_log_le hβ (sub_pos.2 hc), eventually_ge_atTop 1]
    with x hx hx1 hψ
  have hd := Chebyshev.psi_sub_theta_le hx1
  nlinarith

/-- A frequent `ψ`-deficit is a frequent `θ`-deficit (`θ ≤ ψ`). -/
theorem thetaDeficit_of_psiDeficit {c β : ℝ} (h : PsiDeficit c β) : ThetaDeficit c β :=
  h.mono fun x hx => (sub_le_sub_right (Chebyshev.theta_le_psi x) x).trans hx

/-- A frequent excess `c x^β` (`c > 0`) along `f` rules out `f = O(x^α)` for `α < β`. -/
theorem not_isBigO_of_frequently {f : ℝ → ℝ} {c α β : ℝ} (hc : 0 < c) (hαβ : α < β)
    (h : ∃ᶠ x : ℝ in atTop, c * x ^ β ≤ f x) :
    ¬ f =O[atTop] fun x => x ^ α := by
  intro hO
  obtain ⟨C, hC⟩ := hO.bound
  have hgrow := (tendsto_rpow_atTop (sub_pos.2 hαβ)).eventually_gt_atTop ((|C| + 1) / c)
  have hev : ∀ᶠ x : ℝ in atTop, ¬ c * x ^ β ≤ f x := by
    filter_upwards [hC, hgrow, eventually_gt_atTop 0] with x hx hg hx0
    intro hle
    have hxa : 0 < x ^ α := Real.rpow_pos_of_pos hx0 α
    rw [Real.norm_of_nonneg hxa.le] at hx
    have hsplit : x ^ β = x ^ (β - α) * x ^ α := by
      rw [← Real.rpow_add hx0]
      ring_nf
    have h1 : (|C| + 1) / c * c < x ^ (β - α) * c := mul_lt_mul_of_pos_right hg hc
    rw [div_mul_cancel₀ _ hc.ne'] at h1
    have h2 : f x ≤ |C| * x ^ α :=
      (le_abs_self _).trans (hx.trans (mul_le_mul_of_nonneg_right (le_abs_self C) hxa.le))
    nlinarith
  exact (h.and_eventually hev).exists.elim fun x hx => hx.2 hx.1

theorem not_isBigO_of_psiExcess {c α β : ℝ} (hc : 0 < c) (hαβ : α < β) (h : PsiExcess c β) :
    ¬ (fun x => ψ x - x) =O[atTop] fun x => x ^ α :=
  not_isBigO_of_frequently hc hαβ h

theorem not_isBigO_of_thetaExcess {c α β : ℝ} (hc : 0 < c) (hαβ : α < β)
    (h : ThetaExcess c β) : ¬ (fun x => θ x - x) =O[atTop] fun x => x ^ α :=
  not_isBigO_of_frequently hc hαβ h

/-- **Unproven.** The Landau–Ingham oscillation theorem, in the frequent form, for zeros with
`1/2 < re ρ < 1`: `limsup (ψ(x) - x) / x^{re ρ} ≥ 1/‖ρ‖` and `liminf ≤ -1/‖ρ‖`. Literature,
not checked here; not available in Mathlib. Never used as an axiom. -/
def LandauOscillationStatement : Prop :=
  ∀ ρ : ℂ, riemannZeta ρ = 0 → 1 / 2 < ρ.re → ρ.re < 1 →
    ∀ c : ℝ, c < 1 / ‖ρ‖ → PsiExcess c ρ.re ∧ PsiDeficit c ρ.re

/-- **Conditional** on `LandauOscillationStatement`: a zero with `1/2 < re ρ < 1` makes
`θ(x) - x` oscillate with amplitude `c x^{re ρ}` in both directions, so it is not `O(x^α)` for
any `α < re ρ`. Only "for arbitrarily large `x`"; no prescribed scale. -/
theorem thetaOscillation_of_landau (hL : LandauOscillationStatement) {ρ : ℂ}
    (hρ : riemannZeta ρ = 0) (h1 : 1 / 2 < ρ.re) (h2 : ρ.re < 1) :
    ∃ c > 0, ThetaExcess c ρ.re ∧ ThetaDeficit c ρ.re ∧
      ∀ α < ρ.re, ¬ (fun x => θ x - x) =O[atTop] fun x => x ^ α := by
  have hn : 0 < ‖ρ‖ := norm_pos_iff.2 fun h => by simp [h] at h1; linarith
  set c₀ := 1 / (2 * ‖ρ‖) with hc₀
  have hc₀pos : 0 < c₀ := by positivity
  have hc₀lt : c₀ < 1 / ‖ρ‖ := by
    rw [hc₀]
    exact one_div_lt_one_div_of_lt hn (by linarith)
  obtain ⟨hex, hdef⟩ := hL ρ hρ h1 h2 c₀ hc₀lt
  have hθex : ThetaExcess (c₀ / 2) ρ.re := thetaExcess_of_psiExcess hex h1 (by linarith)
  have hθdef : ThetaDeficit (c₀ / 2) ρ.re := by
    refine (thetaDeficit_of_psiDeficit hdef).mp ?_
    filter_upwards [eventually_gt_atTop 0] with x hx hle
    have : 0 ≤ x ^ ρ.re := Real.rpow_nonneg hx.le _
    nlinarith
  exact ⟨c₀ / 2, by positivity, hθex, hθdef, fun α hα =>
    not_isBigO_of_thetaExcess (by positivity) hα hθex⟩

end ATNP
