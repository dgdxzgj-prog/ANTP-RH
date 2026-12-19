module

public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring

@[expose] public section

/-!
# Abstract arithmetic gain (Month 08 · Week 04)

Tensor layer. Imports Mathlib only; no `ζ`, no L-series, no prime counting, no external code.
All definitions are new this week. This module fixes the **shape** of a gain; it does not
define any price, any tensor construction, or any arithmetic bound.

* `normalizedGain j h charge n = (j - h - charge) / n`: `j` is the target price of the augmented
  configuration, `h` the source price of the configuration, `charge` the budget, `n` the number
  of outputs.
* `configGain H J base aug charge n y`: the gain of a configuration `y`, read through **one**
  pair of prices `(H, J)`; `base y` is the configuration seen by `H`, `aug y` the augmented
  configuration seen by `J`.

Elementary facts used in the Week 04 condition review: with `n = 0` the gain is `0` by the
convention `x / 0 = 0`, so bounds must assume `0 < n` (`normalizedGain_zero_outputs`); for
`0 < n` bounds on the gain are bounds on `j - h - charge` (`normalizedGain_le_iff`,
`le_normalizedGain_iff`); the gain can be negative (`normalizedGain_neg_iff`); it is antitone in
the charge (`normalizedGain_anti_charge`); a common additive shift of both prices cancels
(`normalizedGain_shift`); a common rescaling of prices and charge rescales the gain
(`normalizedGain_smul`).
-/

namespace ATNP

/-- The normalized gain `(j - h - charge) / n`. -/
noncomputable def normalizedGain (j h charge : ℝ) (n : ℕ) : ℝ := (j - h - charge) / n

/-- The gain of a configuration `y`, read through one pair of prices `(H, J)`. -/
noncomputable def configGain {X X' Y : Type*} (H : X → ℝ) (J : X' → ℝ) (base : Y → X)
    (aug : Y → X') (charge : Y → ℝ) (n : Y → ℕ) (y : Y) : ℝ :=
  normalizedGain (J (aug y)) (H (base y)) (charge y) (n y)

theorem normalizedGain_zero_outputs (j h charge : ℝ) : normalizedGain j h charge 0 = 0 := by
  simp [normalizedGain]

theorem normalizedGain_le_iff {j h charge U : ℝ} {n : ℕ} (hn : 0 < n) :
    normalizedGain j h charge n ≤ U ↔ j - h - charge ≤ n * U := by
  have : (0 : ℝ) < n := by exact_mod_cast hn
  rw [normalizedGain, div_le_iff₀ this, mul_comm]

theorem le_normalizedGain_iff {j h charge L : ℝ} {n : ℕ} (hn : 0 < n) :
    L ≤ normalizedGain j h charge n ↔ n * L ≤ j - h - charge := by
  have : (0 : ℝ) < n := by exact_mod_cast hn
  rw [normalizedGain, le_div_iff₀ this, mul_comm]

theorem normalizedGain_neg_iff {j h charge : ℝ} {n : ℕ} (hn : 0 < n) :
    normalizedGain j h charge n < 0 ↔ j < h + charge := by
  have : (0 : ℝ) < n := by exact_mod_cast hn
  rw [normalizedGain, div_lt_iff₀ this, zero_mul]
  constructor <;> intro h <;> linarith

theorem normalizedGain_anti_charge {j h c c' : ℝ} (n : ℕ) (hc : c ≤ c') :
    normalizedGain j h c' n ≤ normalizedGain j h c n := by
  unfold normalizedGain
  exact div_le_div_of_nonneg_right (by linarith) (Nat.cast_nonneg n)

theorem normalizedGain_shift (j h charge a : ℝ) (n : ℕ) :
    normalizedGain (j + a) (h + a) charge n = normalizedGain j h charge n := by
  unfold normalizedGain
  ring_nf

theorem normalizedGain_smul (j h charge t : ℝ) (n : ℕ) :
    normalizedGain (t * j) (t * h) (t * charge) n = t * normalizedGain j h charge n := by
  unfold normalizedGain
  ring

end ATNP
