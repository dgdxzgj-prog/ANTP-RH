module

public import ATNP.Weil.MellinTransform
public import ATNP.Weil.ExplicitFormula
public import Mathlib.Analysis.Calculus.ContDiff.Convolution
public import Mathlib.Analysis.Convolution

@[expose] public section

/-!
# Multiplicative convolution of Weil test functions (Month 09 · Week 02, main line B)

Weil layer. Imports `ATNP.Weil.MellinTransform` and `ATNP.Weil.ExplicitFormula` without
modifying them; the closure contains `ζ` through `ATNP.Weil.ZeroSymmetry` (as for every
module that sees the explicit formula). No external code.

* **Closure.** A smooth compactly supported function `F` of the log coordinate gives a
  Weil test function `x ↦ F(log x)` (`WeilTestFunction.ofLog`). The multiplicative
  convolution `mulConv g h` is the additive convolution of the log pullbacks
  (`logConv`), pushed back; the involution `invol g`, `g̃(x) = x⁻¹ · conj (g x⁻¹)`
  (`invol_apply`), is built the same way. Both are again Weil test functions.
* **Mellin formulas.** `M(g * h) = M g · M h` (`testMellin_mulConv`);
  `M(g̃)(s) = conj (M g (1 - conj s))` (`testMellin_invol`); hence
  `M(g * h̃)(s) = M g (s) · conj (M h (1 - conj s))` (`testMellin_mulConv_invol`), the shape
  of `zeroPairTerm`.
* **Right-hand side on `g * g̃`.** Support of `g * h̃` (`mulConv_invol_support`); the pole
  term is `ĝ(0) conj ĝ(1) + ĝ(1) conj ĝ(0)` (`poleCorrection_mulConv_invol`); if `g` lives
  in `[a, b]` with `b < 2a`, the prime-power term vanishes
  (`primePowerContribution_mulConv_invol`). That family therefore carries no prime
  information.

Nothing here is a positivity statement. The explicit formula (`ExplicitFormulaStatement`)
is not proved or assumed; Weil positivity and RH are not claimed.
-/

namespace ATNP

open Complex MeasureTheory Set Filter
open scoped Topology ComplexConjugate

/-- Push a function of the log coordinate to `(0, ∞)`, extended by zero. -/
noncomputable def expPush (F : ℝ → ℂ) (x : ℝ) : ℂ :=
  if 0 < x then F (Real.log x) else 0

theorem expPush_exp (F : ℝ → ℂ) (u : ℝ) : expPush F (Real.exp u) = F u := by
  simp [expPush, Real.exp_pos]

theorem support_expPush_subset {F : ℝ → ℂ} (hF : HasCompactSupport F) :
    ∃ a b : ℝ, ∀ x, expPush F x ≠ 0 → x ∈ Icc (Real.exp a) (Real.exp b) := by
  obtain ⟨a, ha⟩ := hF.isCompact.bddBelow
  obtain ⟨b, hb⟩ := hF.isCompact.bddAbove
  refine ⟨a, b, fun x hx => ?_⟩
  unfold expPush at hx
  split_ifs at hx with h0
  · have hmem : Real.log x ∈ tsupport F := subset_tsupport F hx
    constructor
    · rw [← Real.exp_log h0]
      exact Real.exp_le_exp.2 (ha hmem)
    · rw [← Real.exp_log h0]
      exact Real.exp_le_exp.2 (hb hmem)
  · exact absurd rfl hx

theorem tsupport_expPush_subset {F : ℝ → ℂ} (hF : HasCompactSupport F) :
    ∃ a b : ℝ, tsupport (expPush F) ⊆ Icc (Real.exp a) (Real.exp b) := by
  obtain ⟨a, b, h⟩ := support_expPush_subset hF
  exact ⟨a, b, closure_minimal (fun x hx => h x hx) isClosed_Icc⟩

theorem contDiff_expPush {F : ℝ → ℂ} (hF : ContDiff ℝ weilContDiffOrder F)
    (hc : HasCompactSupport F) : ContDiff ℝ weilContDiffOrder (expPush F) := by
  obtain ⟨a, b, h⟩ := support_expPush_subset hc
  refine contDiff_iff_contDiffAt.2 fun x => ?_
  by_cases hx : 0 < x
  · refine (hF.contDiffAt.comp x (Real.contDiffAt_log.2 hx.ne')).congr_of_eventuallyEq ?_
    filter_upwards [Ioi_mem_nhds hx] with y hy
    simp [expPush, mem_Ioi.1 hy]
  · refine (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq ?_
    filter_upwards [Iio_mem_nhds ((not_lt.1 hx).trans_lt (Real.exp_pos a))] with y hy
    by_contra hne
    exact absurd (h y hne).1 (not_le.2 hy)

/-- A smooth compactly supported function of `log x` is a Weil test function. -/
noncomputable def WeilTestFunction.ofLog (F : ℝ → ℂ) (hF : ContDiff ℝ weilContDiffOrder F)
    (hc : HasCompactSupport F) : WeilTestFunction where
  toFun := expPush F
  contDiff' := contDiff_expPush hF hc
  hasCompactSupport' := by
    obtain ⟨a, b, h⟩ := tsupport_expPush_subset hc
    exact HasCompactSupport.intro' isCompact_Icc isClosed_Icc fun x hx => by
      by_contra hne
      exact hx (h (subset_tsupport _ hne))
  tsupport_subset' := by
    obtain ⟨a, b, h⟩ := tsupport_expPush_subset hc
    exact fun x hx => (Real.exp_pos a).trans_le (h hx).1

theorem WeilTestFunction.ofLog_apply {F : ℝ → ℂ} (hF : ContDiff ℝ weilContDiffOrder F)
    (hc : HasCompactSupport F) (x : ℝ) :
    WeilTestFunction.ofLog F hF hc x = expPush F x := rfl

theorem mellinLogPullback_ofLog {F : ℝ → ℂ} (hF : ContDiff ℝ weilContDiffOrder F)
    (hc : HasCompactSupport F) : mellinLogPullback (WeilTestFunction.ofLog F hF hc) = F := by
  funext u
  exact expPush_exp F u

/-- Multiplicative convolution in the log coordinate: additive convolution of pullbacks. -/
noncomputable def logConv (g h : WeilTestFunction) : ℝ → ℂ :=
  convolution (mellinLogPullback g) (mellinLogPullback h) (ContinuousLinearMap.mul ℝ ℂ) volume

theorem logConv_apply (g h : WeilTestFunction) (u : ℝ) :
    logConv g h u = ∫ t, mellinLogPullback g t * mellinLogPullback h (u - t) := rfl

theorem logConv_contDiff (g h : WeilTestFunction) :
    ContDiff ℝ weilContDiffOrder (logConv g h) :=
  (mellinLogPullback_hasCompactSupport g).contDiff_convolution_left _
    (mellinLogPullback_contDiff g) (mellinLogPullback_contDiff h).continuous.locallyIntegrable

theorem logConv_hasCompactSupport (g h : WeilTestFunction) :
    HasCompactSupport (logConv g h) :=
  (mellinLogPullback_hasCompactSupport g).convolution _
    (mellinLogPullback_hasCompactSupport h)

/-- Multiplicative convolution `(g * h)(x) = ∫₀^∞ g(x/t) h(t) dt/t`, built in log
coordinates. -/
noncomputable def mulConv (g h : WeilTestFunction) : WeilTestFunction :=
  WeilTestFunction.ofLog (logConv g h) (logConv_contDiff g h) (logConv_hasCompactSupport g h)

theorem mellinLogPullback_mulConv (g h : WeilTestFunction) :
    mellinLogPullback (mulConv g h) = logConv g h :=
  mellinLogPullback_ofLog _ _

/-- Weighted log pullback `u ↦ e^{su} G(u)`. -/
noncomputable def mellinWeighted (g : WeilTestFunction) (s : ℂ) (u : ℝ) : ℂ :=
  cexp (s * u) * mellinLogPullback g u

theorem mellinWeighted_integrable (g : WeilTestFunction) (s : ℂ) :
    Integrable (mellinWeighted g s) := by
  refine Continuous.integrable_of_hasCompactSupport ?_ ?_
  · exact (continuous_const.mul continuous_ofReal).cexp.mul
      (mellinLogPullback_contDiff g).continuous
  · exact (mellinLogPullback_hasCompactSupport g).mul_left

theorem integral_mellinWeighted (g : WeilTestFunction) (s : ℂ) :
    ∫ u, mellinWeighted g s u = testMellin g s := by
  rw [testMellin_eq_logIntegral]
  rfl

theorem mellinWeighted_logConv (g h : WeilTestFunction) (s : ℂ) (u : ℝ) :
    cexp (s * u) * logConv g h u =
      convolution (mellinWeighted g s) (mellinWeighted h s)
        (ContinuousLinearMap.mul ℝ ℂ) volume u := by
  rw [logConv_apply, convolution_def, ← integral_const_mul]
  refine integral_congr_ae (Eventually.of_forall fun t => ?_)
  simp only [mellinWeighted, ContinuousLinearMap.mul_apply']
  have : cexp (s * u) = cexp (s * t) * cexp (s * ↑(u - t)) := by
    rw [← Complex.exp_add]
    push_cast
    ring_nf
  rw [this]
  ring

/-- Mellin transform of a multiplicative convolution is the product of Mellin transforms. -/
theorem testMellin_mulConv (g h : WeilTestFunction) (s : ℂ) :
    testMellin (mulConv g h) s = testMellin g s * testMellin h s := by
  rw [testMellin_eq_logIntegral, mellinLogPullback_mulConv]
  simp only [smul_eq_mul, mellinWeighted_logConv]
  rw [integral_convolution _ (mellinWeighted_integrable g s) (mellinWeighted_integrable h s),
    integral_mellinWeighted, integral_mellinWeighted]
  rfl

/-- Log pullback of the involution `g̃(x) = x⁻¹ conj (g x⁻¹)`:
`u ↦ e^{-u} conj (G(-u))`. -/
noncomputable def involLog (g : WeilTestFunction) (u : ℝ) : ℂ :=
  (Real.exp (-u) : ℂ) * conj (mellinLogPullback g (-u))

theorem involLog_contDiff (g : WeilTestFunction) :
    ContDiff ℝ weilContDiffOrder (involLog g) := by
  unfold involLog
  refine ContDiff.mul ?_ ?_
  · exact Complex.ofRealCLM.contDiff.comp (Real.contDiff_exp.comp contDiff_neg)
  · exact Complex.conjCLE.contDiff.comp ((mellinLogPullback_contDiff g).comp contDiff_neg)

theorem involLog_hasCompactSupport (g : WeilTestFunction) :
    HasCompactSupport (involLog g) := by
  have h1 : HasCompactSupport (fun u => mellinLogPullback g (-u)) :=
    (mellinLogPullback_hasCompactSupport g).comp_homeomorph (Homeomorph.neg ℝ)
  have h2 : HasCompactSupport (fun u => conj (mellinLogPullback g (-u))) :=
    h1.comp_left (by simp)
  exact h2.mul_left

/-- The involution `g̃(x) = x⁻¹ · conj (g (x⁻¹))`. -/
noncomputable def invol (g : WeilTestFunction) : WeilTestFunction :=
  WeilTestFunction.ofLog (involLog g) (involLog_contDiff g) (involLog_hasCompactSupport g)

theorem invol_apply {g : WeilTestFunction} {x : ℝ} (hx : 0 < x) :
    invol g x = (x⁻¹ : ℂ) * conj (g x⁻¹) := by
  change expPush (involLog g) x = _
  simp only [expPush, hx, ↓reduceIte, involLog, mellinLogPullback, Real.exp_neg,
    Real.exp_log hx]
  push_cast
  rfl

theorem testMellin_invol (g : WeilTestFunction) (s : ℂ) :
    testMellin (invol g) s = conj (testMellin g (1 - conj s)) := by
  rw [testMellin_eq_logIntegral, testMellin_eq_logIntegral, invol, mellinLogPullback_ofLog,
    ← integral_conj, ← integral_neg_eq_self]
  refine integral_congr_ae (Eventually.of_forall fun u => ?_)
  simp only [involLog, neg_neg, smul_eq_mul, map_mul, ← Complex.exp_conj]
  rw [mul_left_comm, ← mul_assoc]
  congr 1
  rw [Complex.ofReal_exp, ← Complex.exp_add]
  congr 1
  simp only [map_sub, map_one, Complex.conj_conj, Complex.conj_ofReal]
  push_cast
  ring

/-- The Weil pairing transform: `M(g * h̃)(s) = M g (s) · conj (M h (1 - conj s))`. -/
theorem testMellin_mulConv_invol (g h : WeilTestFunction) (s : ℂ) :
    testMellin (mulConv g (invol h)) s = testMellin g s * conj (testMellin h (1 - conj s)) := by
  rw [testMellin_mulConv, testMellin_invol]

/-- Support: if `g` lives in `[a, b]` and `h` in `[c, d]` (`a, c > 0`), then `g * h̃` lives in
`[a/d, b/c]`. -/
theorem mulConv_invol_support {g h : WeilTestFunction} {a b c d : ℝ} (ha : 0 < a)
    (hc : 0 < c) (hg : ∀ x, g x ≠ 0 → a ≤ x ∧ x ≤ b)
    (hh : ∀ x, h x ≠ 0 → c ≤ x ∧ x ≤ d) {x : ℝ}
    (hx : mulConv g (invol h) x ≠ 0) : a / d ≤ x ∧ x ≤ b / c := by
  change expPush (logConv g (invol h)) x ≠ 0 at hx
  unfold expPush at hx
  split_ifs at hx with hx0
  swap
  · exact absurd rfl hx
  obtain ⟨t₁, ht₁, t₂, ht₂, hsum⟩ := support_convolution_subset _ hx
  have hG : g (Real.exp t₁) ≠ 0 := ht₁
  have hH : involLog h t₂ ≠ 0 := by
    have := ht₂
    rwa [Function.mem_support, invol, mellinLogPullback_ofLog] at this
  have hH' : h (Real.exp (-t₂)) ≠ 0 := by
    intro h0
    apply hH
    simp [involLog, mellinLogPullback, h0]
  obtain ⟨g1, g2⟩ := hg _ hG
  obtain ⟨h1, h2⟩ := hh _ hH'
  have hxe : x = Real.exp t₁ / Real.exp (-t₂) := by
    rw [← Real.exp_sub, sub_neg_eq_add, show t₁ + t₂ = Real.log x from hsum, Real.exp_log hx0]
  have hd : 0 < d := hc.trans_le (h1.trans h2)
  rw [hxe]
  exact ⟨div_le_div₀ (Real.exp_pos _).le g1 (Real.exp_pos _) h2,
    div_le_div₀ (ha.le.trans (g1.trans g2)) g2 hc h1⟩

/-- Small-support family: if `g` lives in `[a, b]` with `b < 2a`, the prime-power side of the
explicit formula vanishes on `g * g̃`. -/
theorem primePowerContribution_mulConv_invol {g : WeilTestFunction} {a b : ℝ} (ha : 0 < a)
    (hab : b < 2 * a) (hg : ∀ x, g x ≠ 0 → a ≤ x ∧ x ≤ b) :
    PrimePowerContribution (mulConv g (invol g)) = 0 := by
  have hsupp := fun x => mulConv_invol_support ha ha hg hg (x := x)
  have hterm : ∀ n : ℕ, primePowerTerm (⇑(mulConv g (invol g))) n = 0 := by
    intro n
    rcases lt_or_ge n 2 with hn | hn
    · interval_cases n <;> simp [primePowerTerm]
    have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
    have h1 : mulConv g (invol g) n = 0 := by
      by_contra h
      have := (hsupp n h).2
      rw [le_div_iff₀ ha] at this
      nlinarith
    have h2 : mulConv g (invol g) (n : ℝ)⁻¹ = 0 := by
      by_contra h
      obtain ⟨l, u⟩ := hsupp _ h
      have hpos : 0 < (n : ℝ)⁻¹ := by positivity
      have hb : 0 < b := (div_pos_iff_of_pos_right ha).1 (hpos.trans_le u)
      rw [div_le_iff₀ hb] at l
      have : (n : ℝ)⁻¹ ≤ 2⁻¹ := inv_anti₀ (by norm_num) hn'
      nlinarith
    simp [primePowerTerm, h1, h2]
  simp [PrimePowerContribution, hterm]

/-- Pole term of `g * g̃`: `ĝ(0) conj ĝ(1) + ĝ(1) conj ĝ(0)`. -/
theorem poleCorrection_mulConv_invol (g : WeilTestFunction) :
    PoleCorrection (mulConv g (invol g)) =
      testMellin g 0 * conj (testMellin g 1) + testMellin g 1 * conj (testMellin g 0) := by
  rw [PoleCorrection, testMellin_mulConv_invol, testMellin_mulConv_invol]
  simp

end ATNP
