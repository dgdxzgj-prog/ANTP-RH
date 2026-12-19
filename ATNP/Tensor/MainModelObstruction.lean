module

public import ATNP.Tensor.InformationLowerBound
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics

@[expose] public section

/-!
# The obstruction in the main model (Month 07 · Week 04)

Everything is finite-dimensional. No infinite tensor product, no limit of states, no `ζ`,
no Euler factors. The only asymptotics are elementary statements about real numbers indexed by
`n`.

In the main model (prime sites `p ≤ n`, local dimension `d_p = p`, `m = n#`) the local dimension is
**unbounded**, so `not_sqrt_log_lower_bound_gainRate` does not apply. Still `e ≤ log n`
(`gainRate_le_log_primeMod`), while `log m = θ(n)` grows linearly by Chebyshev's lower bound
(Mathlib `Chebyshev.theta_ge`, an elementary bound that does not use L-series). Hence
(`not_sqrt_log_lower_bound_primeMod`, new this week): **Obstruction (kept)**. For any family of
density matrices `ρ_n` on the main model there are no `c > 0`, `N₀` with
`e(ρ_n) ≥ c √(log n#)` for all `n ≥ N₀`.

Auxiliary: `eventually_log_le_mul_sqrt` (`log n ≤ ε √n` eventually) and `eventually_theta_ge`
(`θ(n) ≥ (log 2 / 2) n` eventually). No new definition.
-/

namespace ATNP

open Filter Real

/-- `log n ≤ ε √n` for all large `n`. -/
theorem eventually_log_le_mul_sqrt {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, Real.log n ≤ ε * √(n : ℝ) := by
  have h := (isLittleO_log_rpow_atTop (r := 1 / 2) (by norm_num)).bound hε
  have h' := tendsto_natCast_atTop_atTop.eventually h
  filter_upwards [h', eventually_ge_atTop 1] with n hn hn1
  have h1 : (1 : ℝ) ≤ n := by exact_mod_cast hn1
  rw [Real.norm_of_nonneg (Real.log_nonneg h1),
    Real.norm_of_nonneg (Real.rpow_nonneg (by positivity) _), ← Real.sqrt_eq_rpow] at hn
  exact hn

/-- Chebyshev: `θ(n) ≥ (log 2 / 2) n` for all large `n`. -/
theorem eventually_theta_ge :
    ∀ᶠ n : ℕ in atTop, (n : ℝ) * Real.log 2 / 2 ≤ Chebyshev.theta n := by
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  filter_upwards [eventually_log_le_mul_sqrt (ε := Real.log 2 / 8) (by positivity),
    eventually_ge_atTop 2] with n hn hn2
  have h2 : (2 : ℝ) ≤ n := by exact_mod_cast hn2
  have hge := Chebyshev.theta_ge n
  have hsq : 1 ≤ √(n : ℝ) := Real.one_le_sqrt.2 (by linarith)
  have hlogn : 0 ≤ Real.log n := Real.log_nonneg (by linarith)
  have hlog1 : Real.log (n + 1) ≤ 2 * Real.log n := by
    rw [← Real.log_rpow (by linarith)]
    exact Real.log_le_log (by linarith) (by norm_num; nlinarith)
  have hsqn : √(n : ℝ) * √(n : ℝ) = n := Real.mul_self_sqrt (by linarith)
  have h4 : 4 * √(n : ℝ) * Real.log n ≤ (n : ℝ) * Real.log 2 / 2 := by
    have := mul_le_mul_of_nonneg_left hn (by positivity : (0 : ℝ) ≤ 4 * √(n : ℝ))
    nlinarith
  nlinarith

/-- In the main model every local dimension is a prime `p ≤ n`, so `e ≤ log n`. -/
theorem gainRate_le_log_primeMod (n : ℕ)
    {ρ : Matrix (SiteIdx (primeMod n)) (SiteIdx (primeMod n)) ℂ} (h : IsDensityMatrix ρ) :
    gainRate h ≤ Real.log n :=
  gainRate_le_log h n fun p => by
    rw [ZMod.card]
    exact (Nat.mem_primesLE.1 p.property).1

/-- **Obstruction in the main model**: for density matrices `ρ_n` on the prime sites `p ≤ n`
(`m = n#`) there is no `c > 0` with `e(ρ_n) ≥ c √(log m)` for all large `n`. -/
theorem not_sqrt_log_lower_bound_primeMod
    {ρ : ∀ n : ℕ, Matrix (SiteIdx (primeMod n)) (SiteIdx (primeMod n)) ℂ}
    (h : ∀ n, IsDensityMatrix (ρ n)) :
    ¬ ∃ c > 0, ∃ N₀ : ℕ, ∀ n ≥ N₀, c * √(Real.log (primorial n)) ≤ gainRate (h n) := by
  rintro ⟨c, hc, N₀, hlow⟩
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  set ε := c * √(Real.log 2 / 2) / 2 with hεdef
  have hε : 0 < ε := by positivity
  obtain ⟨n, hn⟩ := (eventually_log_le_mul_sqrt hε |>.and eventually_theta_ge |>.and
    (eventually_ge_atTop (max N₀ 2))).exists
  obtain ⟨⟨hlog, htheta⟩, hnN⟩ := hn
  have hn2 : (2 : ℝ) ≤ n := by exact_mod_cast (le_max_right _ _).trans hnN
  have hlogpos : 0 < Real.log n := Real.log_pos (by linarith)
  have hθ : Chebyshev.theta n = Real.log (primorial n) := by
    rw [Chebyshev.theta_eq_log_primorial, Nat.floor_natCast]
  have h1 := hlow n ((le_max_left _ _).trans hnN)
  have h2 := gainRate_le_log_primeMod n (h n)
  have hsqrt : √(Real.log 2 / 2) * √(n : ℝ) ≤ √(Real.log (primorial n)) := by
    rw [← Real.sqrt_mul (by positivity), ← hθ]
    exact Real.sqrt_le_sqrt (by linarith)
  have h3 : c * (√(Real.log 2 / 2) * √(n : ℝ)) ≤ c * √(Real.log (primorial n)) :=
    mul_le_mul_of_nonneg_left hsqrt hc.le
  have h4 : 2 * ε * √(n : ℝ) = c * (√(Real.log 2 / 2) * √(n : ℝ)) := by
    rw [hεdef]; ring
  nlinarith

end ATNP
