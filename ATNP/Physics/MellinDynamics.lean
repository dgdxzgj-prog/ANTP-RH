module

public import ATNP.Physics.StoneGenerator
public import Mathlib.Analysis.MellinInversion

@[expose] public section

/-!
# Mellin–Fourier bridge for the dilation group (Month 04 · Week 04)

Conventions (Month 04): `(U_t f)(x) = f(e^{-t} x)`, `(T_t φ)(u) = φ(u - t)`, Mathlib's Fourier
transform `𝓕 φ (ξ) = ∫ e^{-2πi u ξ} φ(u) du` and Mellin transform `𝓜 f (s) = ∫₀^∞ x^{s-1} f(x) dx`.

All statements are identities of **functions** `ℝ → ℂ` and of their integrals (Mathlib's
`mellin` and `𝓕` return `0` where the integral does not exist; the identities hold regardless,
because they come from changes of variables). They are not statements about the `L²` Fourier
transform `Lp.fourierTransformₗᵢ`; the `L²`-level unitary equivalence of `T_t` with a
multiplication operator is not proved here.

* `mellin_dilation`: `𝓜 (U_t f) (s) = e^{ts} 𝓜 f (s)`.
* `mellin_dilation_imagAxis`, `norm_mellin_dilation_imagAxis`: on `Re s = 0`, `s = iτ`, this is
  multiplication by the phase `e^{itτ}`.
* `mellin_imagAxis_eq_fourier`, `mellin_imagAxis_eq_fourier_logCoord`: `𝓜 f (iτ)` is the Fourier
  transform in logarithmic coordinates, `𝓜 f (iτ) = 𝓕 (f ∘ exp) (-τ / 2π)`.
* `fourier_translate`: `𝓕 (T_t φ) (ξ) = e^{-2πitξ} 𝓕 φ (ξ)`.
* `mellin_sqrt_twist`, `lintegral_sqrt_twist`: `f ↦ x^{1/2} f` moves `Re s = 1/2` to `Re s = 0`
  and maps `L²((0, ∞), dx)` isometrically (as an identity of `∫⁻ |·|²`) to `L²((0, ∞), dx/x)`.

These are transform identities. They say nothing about zeros of `ζ`, about the spectrum of the
generator, or about RH.
-/

namespace ATNP

open MeasureTheory Set FourierTransform

/-- `(e^{-t})^{-s} = e^{ts}`. -/
theorem ofReal_exp_neg_cpow_neg (t : ℝ) (s : ℂ) :
    ((Real.exp (-t) : ℝ) : ℂ) ^ (-s) = Complex.exp (t * s) := by
  rw [Complex.cpow_def_of_ne_zero (by exact_mod_cast (Real.exp_pos _).ne'),
    ← Complex.ofReal_log (Real.exp_pos _).le, Real.log_exp]
  push_cast
  ring_nf

/-- **Dilation in Mellin variables.** `𝓜 (U_t f) (s) = e^{ts} 𝓜 f (s)`. -/
theorem mellin_dilation (f : ℝ → ℂ) (t : ℝ) (s : ℂ) :
    mellin (fun x => f (Real.exp (-t) * x)) s = Complex.exp (t * s) * mellin f s := by
  rw [mellin_comp_mul_left f s (Real.exp_pos (-t)), ofReal_exp_neg_cpow_neg, smul_eq_mul]

/-- On the imaginary axis `s = iτ` the dilation is multiplication by the phase `e^{itτ}`. -/
theorem mellin_dilation_imagAxis (f : ℝ → ℂ) (t τ : ℝ) :
    mellin (fun x => f (Real.exp (-t) * x)) (τ * Complex.I) =
      Complex.exp ((t * τ : ℝ) * Complex.I) * mellin f (τ * Complex.I) := by
  rw [mellin_dilation]
  push_cast
  ring_nf

theorem norm_mellin_dilation_imagAxis (f : ℝ → ℂ) (t τ : ℝ) :
    ‖mellin (fun x => f (Real.exp (-t) * x)) (τ * Complex.I)‖ = ‖mellin f (τ * Complex.I)‖ := by
  rw [mellin_dilation_imagAxis, norm_mul, Complex.norm_exp_ofReal_mul_I, one_mul]

/-- **Mellin = Fourier on `Re s = 0`** (Mathlib's `mellin_eq_fourier` at `s = iτ`). -/
theorem mellin_imagAxis_eq_fourier (f : ℝ → ℂ) (τ : ℝ) :
    mellin f (τ * Complex.I) = 𝓕 (fun u => f (Real.exp (-u))) (τ / (2 * Real.pi)) := by
  rw [mellin_eq_fourier]
  simp

/-- Fourier transform of a reflection: `𝓕 (φ ∘ neg) (ξ) = 𝓕 φ (-ξ)`. -/
theorem fourier_comp_neg (φ : ℝ → ℂ) (ξ : ℝ) : 𝓕 (fun u => φ (-u)) ξ = 𝓕 φ (-ξ) := by
  rw [Real.fourier_real_eq, Real.fourier_real_eq]
  rw [← integral_neg_eq_self]
  simp

/-- `𝓜 f (iτ) = 𝓕 (f ∘ exp) (-τ / 2π)`: the Mellin transform on `Re s = 0` is the Fourier
transform of `V f = f ∘ exp` (the function behind `logCoord`). -/
theorem mellin_imagAxis_eq_fourier_logCoord (f : ℝ → ℂ) (τ : ℝ) :
    mellin f (τ * Complex.I) = 𝓕 (f ∘ Real.exp) (-(τ / (2 * Real.pi))) := by
  rw [mellin_imagAxis_eq_fourier, ← fourier_comp_neg]
  rfl

/-- **Translation becomes a phase.** `𝓕 (φ(· - t)) (ξ) = e^{-2πitξ} 𝓕 φ (ξ)`. -/
theorem fourier_translate (φ : ℝ → ℂ) (t ξ : ℝ) :
    𝓕 (fun u => φ (u - t)) ξ =
      Complex.exp (-(2 * Real.pi * t * ξ : ℝ) * Complex.I) * 𝓕 φ ξ := by
  rw [Real.fourier_real_eq, Real.fourier_real_eq]
  rw [← integral_add_right_eq_self _ t]
  simp only [add_sub_cancel_right]
  rw [← integral_const_mul]
  congr 1
  funext v
  rw [Circle.smul_def, Circle.smul_def, Real.fourierChar_apply, Real.fourierChar_apply,
    smul_eq_mul, smul_eq_mul, ← mul_assoc, ← Complex.exp_add]
  congr 2
  push_cast
  ring

/-- Check (sign): the phase has modulus one, so `|𝓕 (T_t φ)| = |𝓕 φ|` pointwise. -/
theorem norm_fourier_translate (φ : ℝ → ℂ) (t ξ : ℝ) :
    ‖𝓕 (fun u => φ (u - t)) ξ‖ = ‖𝓕 φ ξ‖ := by
  rw [fourier_translate, norm_mul, neg_mul, ← neg_mul, ← Complex.ofReal_neg,
    Complex.norm_exp_ofReal_mul_I, one_mul]

/-! ## The critical-line twist `x^{1/2}` -/

/-- `𝓜 (x^{1/2} f) (iτ) = 𝓜 f (1/2 + iτ)`: the twist moves `Re s = 1/2` to `Re s = 0`. -/
theorem mellin_sqrt_twist (f : ℝ → ℂ) (τ : ℝ) :
    mellin (fun x => (x : ℂ) ^ (1 / 2 : ℂ) • f x) (τ * Complex.I) =
      mellin f (1 / 2 + τ * Complex.I) := by
  rw [mellin_cpow_smul, add_comm]

/-- `∫ |x^{1/2} f(x)|² dx/x = ∫_{(0,∞)} |f(x)|² dx`: the twist `f ↦ x^{1/2} f` carries
`L²((0, ∞), dx)` isometrically to `L²((0, ∞), dx/x)`, stated for every measurable `f` (both
sides may be `∞`). -/
theorem lintegral_sqrt_twist (f : ℝ → ℂ) (hf : Measurable f) :
    ∫⁻ x, ‖(Real.sqrt x : ℂ) * f x‖ₑ ^ 2 ∂multHaar = ∫⁻ x in Ioi 0, ‖f x‖ₑ ^ 2 := by
  rw [multHaar_eq_withDensity, lintegral_withDensity_eq_lintegral_mul _
    (by fun_prop) (by fun_prop)]
  refine setLIntegral_congr_fun measurableSet_Ioi fun x hx => ?_
  have hx : (0 : ℝ) < x := hx
  have hs : ‖((Real.sqrt x : ℝ) : ℂ)‖ₑ = ENNReal.ofReal (Real.sqrt x) := by
    rw [← ofReal_norm, Complex.norm_real, Real.norm_of_nonneg (Real.sqrt_nonneg x)]
  simp only [Pi.mul_apply, eNorm_mul]
  rw [mul_pow, ← mul_assoc, hs, ← ENNReal.ofReal_pow (Real.sqrt_nonneg x), Real.sq_sqrt hx.le,
    ← ENNReal.ofReal_mul (inv_nonneg.2 hx.le), inv_mul_cancel₀ hx.ne', ENNReal.ofReal_one,
    one_mul]

end ATNP
