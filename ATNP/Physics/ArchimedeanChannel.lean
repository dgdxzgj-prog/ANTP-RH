module

public import ATNP.Physics.PrimeScattering
public import Mathlib.Analysis.MellinTransform
public import Mathlib.Analysis.SpecialFunctions.Gamma.Deligne
public import Mathlib.Analysis.SpecialFunctions.Gamma.Deriv

@[expose] public section

/-!
# Archimedean channel from a local zeta integral (Month 05 · Week 04)

**Input**: the Gaussian `e^{-πx²}` as test function at the archimedean place (Tate's choice; it is
its own Fourier transform). **Definition**: `archZeta s = 2 ∫₀^∞ x^{s-1} e^{-πx²} dx`
(`= ∫_{ℝ^×} e^{-πx²} |x|^s d^×x` for the even Gaussian; the `ℝ^×` form is not formalized).
No `Γ` appears in the definition.

1. `archZeta_eq_Gammaℝ`: for `Re s > 0`, `archZeta s = Γ_ℝ(s) = π^{-s/2} Γ(s/2)` — a computation
   (Mathlib `mellin_comp_rpow`, `mellin_comp_mul_left`, `GammaIntegral_eq_mellin`).
2. `archZeta_conj`: `archZeta (conj s) = conj (archZeta s)` directly from the integral.
3. `archS s = archZeta (1 - s) / archZeta s`; `|archS| = 1` on the critical line
   (`norm_archS_criticalLine`; nonvanishing via 1 and Mathlib `Gammaℝ_ne_zero_of_re_pos`);
   `archS = Γ_ℝ(1-s)/Γ_ℝ(s)` on `0 < Re s < 1` (`archS_eq_Gammaℝ_div`).

This is the classical Tate computation, not new mathematics. A different test function changes the
local integral; the Gaussian is a choice, recorded as input. Nothing about zeros of `ζ`.
-/

namespace ATNP
open Complex ComplexConjugate MeasureTheory Set

/-- The Gaussian `e^{-πx²}`. **Input**: the choice of test function at the archimedean place. -/
noncomputable def gaussianC (x : ℝ) : ℂ := (Real.exp (-Real.pi * x ^ 2) : ℝ)

/-- Archimedean local zeta integral `2 ∫₀^∞ x^{s-1} e^{-πx²} dx`, i.e.
`∫_{ℝ^×} e^{-πx²} |x|^s d^×x` for the even Gaussian. No `Γ` in the definition. -/
noncomputable def archZeta (s : ℂ) : ℂ := 2 * mellin gaussianC s

/-- The archimedean integral computes to `Γ_ℝ(s) = π^{-s/2} Γ(s/2)` for `Re s > 0`. -/
theorem archZeta_eq_Gammaℝ {s : ℂ} (hs : 0 < s.re) : archZeta s = Gammaℝ s := by
  have h1 : mellin gaussianC s =
      mellin (fun u : ℝ => ((Real.exp (-(Real.pi * u)) : ℝ) : ℂ)) (s / 2) / 2 := by
    have := mellin_comp_rpow (fun u : ℝ => ((Real.exp (-(Real.pi * u)) : ℝ) : ℂ)) s 2
    rw [show |(2 : ℝ)|⁻¹ = (1 / 2 : ℝ) by norm_num, ofReal_ofNat] at this
    rw [div_eq_mul_inv, mul_comm, ← smul_eq_mul, show ((2 : ℂ))⁻¹ = ((1 / 2 : ℝ) : ℂ) by norm_num,
      Complex.coe_smul, ← this]
    unfold mellin
    refine setIntegral_congr_fun measurableSet_Ioi fun x hx => ?_
    simp only [gaussianC]
    congr 3
    rw [Real.rpow_two]; ring
  have h2 : mellin (fun u : ℝ => ((Real.exp (-(Real.pi * u)) : ℝ) : ℂ)) (s / 2) =
      (Real.pi : ℂ) ^ (-(s / 2)) * Gamma (s / 2) := by
    rw [mellin_comp_mul_left (fun u : ℝ => ((Real.exp (-u) : ℝ) : ℂ)) _ Real.pi_pos,
      ← GammaIntegral_eq_mellin, ← Gamma_eq_integral (by simpa using hs), smul_eq_mul]
  rw [archZeta, h1, h2, Gammaℝ, neg_div]
  ring

theorem archZeta_conj (s : ℂ) : archZeta (conj s) = conj (archZeta s) := by
  rw [archZeta, archZeta, map_mul, map_ofNat, mellin, mellin, ← integral_conj]
  refine congrArg (2 * ·) ?_
  refine setIntegral_congr_fun measurableSet_Ioi fun x hx => ?_
  have harg : ((x : ℝ) : ℂ).arg ≠ Real.pi := by
    rw [arg_ofReal_of_nonneg (le_of_lt hx)]; exact Real.pi_pos.ne
  simp only [gaussianC, smul_eq_mul, map_mul, conj_ofReal]
  congr 1
  rw [show conj s - 1 = conj (s - 1) by simp, cpow_conj _ _ harg, conj_ofReal]

/-- Archimedean channel `S_∞(s) = Z_∞(1 - s) / Z_∞(s)`, built from the integral. -/
noncomputable def archS (s : ℂ) : ℂ := archZeta (1 - s) / archZeta s

/-- Unitarity of the archimedean channel on the critical line. -/
theorem norm_archS_criticalLine (t : ℝ) : ‖archS (criticalLine t)‖ = 1 := by
  have h0 : archZeta (criticalLine t) ≠ 0 := by
    rw [archZeta_eq_Gammaℝ (by rw [criticalLine_re]; norm_num)]
    exact Gammaℝ_ne_zero_of_re_pos (by rw [criticalLine_re]; norm_num)
  rw [archS, one_sub_criticalLine, archZeta_conj, norm_div, Complex.norm_conj,
    div_self (norm_ne_zero_iff.mpr h0)]

/-- On `0 < Re s < 1` the channel is the ratio of `Γ_ℝ` factors (a theorem, not a definition). -/
theorem archS_eq_Gammaℝ_div {s : ℂ} (hs0 : 0 < s.re) (hs1 : s.re < 1) :
    archS s = Gammaℝ (1 - s) / Gammaℝ s := by
  rw [archS, archZeta_eq_Gammaℝ hs0, archZeta_eq_Gammaℝ (by simp; linarith)]

/-- The scalar model with the archimedean channel: `|S_∞(s) ∏_{p ≤ N} R_p(s)| = 1` on the critical
line. Both kinds of factor are local zeta integrals of chosen test functions; no identity with the
completed zeta function is claimed or used. -/
theorem norm_archS_mul_eulerRatioProduct (N : ℕ) (t : ℝ) :
    ‖archS (criticalLine t) * eulerRatioProduct N (criticalLine t)‖ = 1 := by
  rw [norm_mul, norm_archS_criticalLine, norm_eulerRatioProduct_criticalLine, one_mul]

end ATNP
