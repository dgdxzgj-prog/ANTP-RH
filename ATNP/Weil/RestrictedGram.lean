module

public import ATNP.Weil.MulConvolution

@[expose] public section

/-!
# The restricted Gram form `W(g, h)` (Month 09 · Week 03, main line B)

Weil layer. Imports `ATNP.Weil.MulConvolution` only, without modifying it; the closure contains
`ζ` through `ATNP.Weil.ZeroSymmetry` (as for every module that sees the explicit formula).
No external code.

* **Definition.** `weilGram g h = explicitFormulaRHS (g * h̃)`, the right-hand side of the
  explicit formula on `g * h̃`.
* **Hermitian.** Each component swaps to its conjugate (`poleCorrection_swap`,
  `primePowerContribution_swap`, `archimedeanContribution_swap`), so
  `W(h, g) = conj W(g, h)` (`weilGram_swap`) and `W(g, g)` is real (`weilGram_self_im`).
* **Diagonal components.** Pole term `2 Re (ĝ(0) conj ĝ(1))`
  (`poleCorrection_mulConv_invol_self`); `(g * g̃)(1) = ∫ eᵗ |G(t)|² dt`
  (`mulConv_invol_self_one`); `log 4π + γ > 0` (`archimedeanConstant_pos`), so the constant
  Archimedean term is real and `≤ 0` (`archimedeanConstTerm_self_nonpos`); for supports in
  `[a, b]` with `b < 2a` the prime term vanishes (`weilGram_self_of_small_support`).

There is no positivity statement here: nothing says `W(g, g) ≥ 0` or that a Gram matrix is
positive semidefinite. `ExplicitFormulaStatement` is not proved or assumed. Weil positivity
and RH are not claimed.
-/

namespace ATNP

open MeasureTheory Set
open scoped ComplexConjugate

theorem logConv_invol_swap (g h : WeilTestFunction) (u : ℝ) :
    logConv h (invol g) u = (Real.exp (-u) : ℂ) * conj (logConv g (invol h) (-u)) := by
  rw [logConv_apply, logConv_apply, ← integral_conj, ← integral_const_mul,
    ← integral_add_right_eq_self _ u]
  refine integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)
  simp only [invol, mellinLogPullback_ofLog, involLog, map_mul, Complex.conj_conj,
    Complex.conj_ofReal]
  have e1 : -(u - (t + u)) = t := by ring
  have e2 : -(-u - t) = t + u := by ring
  rw [e1, e2]
  have e3 : (Real.exp t : ℂ) = Real.exp (-u) * Real.exp (t + u) := by
    rw [← Complex.ofReal_mul, ← Real.exp_add]; congr 2; ring
  rw [e3]
  ring

theorem mulConv_invol_swap (g h : WeilTestFunction) {x : ℝ} (hx : 0 < x) :
    mulConv h (invol g) x = (x⁻¹ : ℂ) * conj (mulConv g (invol h) x⁻¹) := by
  change expPush (logConv h (invol g)) x = _ * conj (expPush (logConv g (invol h)) x⁻¹)
  simp only [expPush, hx, inv_pos, ↓reduceIte, Real.log_inv, logConv_invol_swap g h,
    Real.exp_neg, Real.exp_log hx]
  push_cast
  rfl

theorem mulConv_invol_swap_one (g h : WeilTestFunction) :
    mulConv h (invol g) 1 = conj (mulConv g (invol h) 1) := by
  simpa using mulConv_invol_swap g h one_pos

theorem poleCorrection_swap (g h : WeilTestFunction) :
    PoleCorrection (mulConv h (invol g)) = conj (PoleCorrection (mulConv g (invol h))) := by
  simp only [PoleCorrection, testMellin_mulConv_invol, map_add, map_mul, Complex.conj_conj,
    map_zero, map_one, sub_zero, sub_self]
  ring

theorem primePowerTerm_swap (g h : WeilTestFunction) (n : ℕ) :
    primePowerTerm (⇑(mulConv h (invol g))) n =
      conj (primePowerTerm (⇑(mulConv g (invol h))) n) := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [primePowerTerm]
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hn0 : (n : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
  simp only [primePowerTerm, mulConv_invol_swap g h hn', mulConv_invol_swap g h (inv_pos.2 hn'),
    inv_inv, map_mul, map_add, Complex.conj_ofReal, map_inv₀, map_natCast]
  push_cast
  field_simp
  ring

theorem primePowerContribution_swap (g h : WeilTestFunction) :
    PrimePowerContribution (mulConv h (invol g)) =
      conj (PrimePowerContribution (mulConv g (invol h))) := by
  simp only [PrimePowerContribution, primePowerTerm_swap g h]
  exact (Complex.conj_tsum _).symm

theorem archimedeanIntegrand_swap (g h : WeilTestFunction) {x : ℝ} (hx : 0 < x) :
    archimedeanIntegrand (⇑(mulConv h (invol g))) x =
      conj (archimedeanIntegrand (⇑(mulConv g (invol h))) x) := by
  simp only [archimedeanIntegrand, mulConv_invol_swap g h hx,
    mulConv_invol_swap g h (inv_pos.2 hx), mulConv_invol_swap_one g h, inv_inv, map_div₀, map_sub,
    map_add, map_mul, map_inv₀, Complex.conj_ofReal, map_ofNat]
  have hx0 : (x : ℂ) ≠ 0 := by exact_mod_cast hx.ne'
  push_cast
  field_simp
  ring

theorem archimedeanContribution_swap (g h : WeilTestFunction) :
    ArchimedeanContribution (mulConv h (invol g)) =
      conj (ArchimedeanContribution (mulConv g (invol h))) := by
  have hI : ∫ x in Ioi (1 : ℝ), archimedeanIntegrand (⇑(mulConv h (invol g))) x =
      conj (∫ x in Ioi (1 : ℝ), archimedeanIntegrand (⇑(mulConv g (invol h))) x) := by
    rw [← integral_conj]
    exact setIntegral_congr_fun measurableSet_Ioi fun x hx =>
      archimedeanIntegrand_swap g h (zero_lt_one.trans hx)
  rw [ArchimedeanContribution, ArchimedeanContribution, hI, mulConv_invol_swap_one g h]
  simp only [map_sub, map_mul, map_neg, Complex.conj_ofReal]

/-- Gram entry `W(g, h) = explicitFormulaRHS (g * h̃)`. -/
noncomputable def weilGram (g h : WeilTestFunction) : ℂ :=
  explicitFormulaRHS (mulConv g (invol h))

theorem weilGram_swap (g h : WeilTestFunction) : weilGram h g = conj (weilGram g h) := by
  rw [weilGram, weilGram, explicitFormulaRHS, explicitFormulaRHS, poleCorrection_swap g h,
    primePowerContribution_swap g h, archimedeanContribution_swap g h]
  simp only [map_add, map_sub]

theorem weilGram_self_im (g : WeilTestFunction) : (weilGram g g).im = 0 := by
  have h := weilGram_swap g g
  have := congrArg Complex.im h
  simp only [Complex.conj_im] at this
  linarith

theorem mulConv_invol_self_one (g : WeilTestFunction) :
    mulConv g (invol g) 1 = ((∫ t, Real.exp t * ‖mellinLogPullback g t‖ ^ 2 : ℝ) : ℂ) := by
  change expPush (logConv g (invol g)) 1 = _
  simp only [expPush, zero_lt_one, ↓reduceIte, Real.log_one, logConv_apply, invol,
    mellinLogPullback_ofLog, involLog, zero_sub, neg_neg]
  rw [← integral_complex_ofReal]
  refine integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)
  push_cast
  rw [← Complex.mul_conj', mul_comm]
  ring

theorem archimedeanConstant_pos : 0 < archimedeanConstant := by
  have h1 : 0 < Real.log (4 * Real.pi) :=
    Real.log_pos (by nlinarith [Real.two_le_pi])
  have h2 := Real.one_half_lt_eulerMascheroniConstant
  unfold archimedeanConstant
  linarith

/-- On the diagonal the pole term is `2 Re (ĝ(0) conj ĝ(1))`. -/
theorem poleCorrection_mulConv_invol_self (g : WeilTestFunction) :
    PoleCorrection (mulConv g (invol g)) =
      ((2 * (testMellin g 0 * conj (testMellin g 1)).re : ℝ) : ℂ) := by
  rw [poleCorrection_mulConv_invol]
  have : testMellin g 1 * conj (testMellin g 0) =
      conj (testMellin g 0 * conj (testMellin g 1)) := by
    simp [mul_comm]
  rw [this, Complex.add_conj]

/-- On the diagonal the constant Archimedean term `-(log 4π + γ) f(1)` is real and `≤ 0`. -/
theorem archimedeanConstTerm_self_nonpos (g : WeilTestFunction) :
    (-(archimedeanConstant : ℂ) * mulConv g (invol g) 1).im = 0 ∧
      (-(archimedeanConstant : ℂ) * mulConv g (invol g) 1).re ≤ 0 := by
  rw [mulConv_invol_self_one]
  have hI : 0 ≤ ∫ t, Real.exp t * ‖mellinLogPullback g t‖ ^ 2 :=
    integral_nonneg fun t => mul_nonneg (Real.exp_pos t).le (sq_nonneg _)
  refine ⟨by simp, ?_⟩
  simp only [Complex.mul_re, Complex.neg_re, Complex.ofReal_re, Complex.neg_im,
    Complex.ofReal_im, neg_zero, zero_mul, sub_zero]
  exact mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr archimedeanConstant_pos.le) hI

/-- If `g` lives in `[a, b]` with `b < 2a`, the diagonal Gram entry has no prime term. -/
theorem weilGram_self_of_small_support {g : WeilTestFunction} {a b : ℝ} (ha : 0 < a)
    (hab : b < 2 * a) (hg : ∀ x, g x ≠ 0 → a ≤ x ∧ x ≤ b) :
    weilGram g g =
      PoleCorrection (mulConv g (invol g)) + ArchimedeanContribution (mulConv g (invol g)) := by
  rw [weilGram, explicitFormulaRHS, primePowerContribution_mulConv_invol ha hab hg, sub_zero]

end ATNP
