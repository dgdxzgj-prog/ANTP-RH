module

public import ATNP.Physics.PrimeScattering
public import Mathlib.Analysis.CStarAlgebra.Matrix
public import Mathlib.Data.Nat.Nth
public import Mathlib.NumberTheory.SumPrimeReciprocals
public import Mathlib.Topology.Algebra.Star.Unitary

@[expose] public section

/-!
# Infinite ordered products of scattering matrices (Month 05 · Week 04)

Scheme A only (one fixed space). Scheme B has no limit space here (no infinite tensor product).

1. **Convergence theorem.** `orderedProd a n = a 0 ⋯ a (n-1)` (left to right). In any normed ring,
   bounded partial products and `∑ ‖a n - 1‖ < ∞` give a Cauchy sequence (`cauchySeq_orderedProd`);
   no commutativity. For unitary `n × n` matrices with the `L²` operator norm the limit exists, is
   unitary, and `det` converges to `det` of the limit (`tendsto_orderedProd_unitary`). Topology: the
   `L²` operator norm (all norms on a fixed finite-dimensional space are equivalent).
2. **Cayley channels with summable generators converge.** `‖cayleyS K c (it) - 1‖ ≤ 2t²c + 2|t|‖K‖`
   (`norm_cayleyS_sub_one_le`); so `∑ c_k < ∞`, `∑ ‖K_k‖ < ∞` suffice
   (`tendsto_orderedProd_cayleyS`).
3. **The Week 3 Cayley channels do not.** `K_p` grows like `log p`. On the critical line, `t ≠ 0`:
   `S_p → -I` (`tendsto_localS_criticalLine`), and the raw ordered product has no limit
   (`not_tendsto_localSchemeA`). The off-diagonal entries `2|t| / (1 + t²((log p)² + 1))` are not
   summable over the primes (`not_summable_localS_zero_one`, comparison with `∑ 1/p`), and no
   diagonal unitary normalization `S_p ↦ D_p S_p` (including `S_p ↦ -S_p`) changes this
   (`not_summable_diagonal_mul_localS`, `not_summable_norm_diagonal_mul_localS_sub_one`). Whether a
   normalized product converges *conditionally* is not decided here.

Finite-dimensional unitarity of partial products is not used as a substitute for unitarity of a
limit: the limit's unitarity is proved from closedness of the unitary group, and only when the limit
exists.
-/

namespace ATNP
open Matrix Filter Topology

section OrderedProduct

variable {A : Type*} [NormedRing A]

/-- `a 0 * a 1 * ⋯ * a (n - 1)`, left to right. -/
def orderedProd (a : ℕ → A) (n : ℕ) : A := ((List.range n).map a).prod

theorem orderedProd_zero (a : ℕ → A) : orderedProd a 0 = 1 := by simp [orderedProd]

theorem orderedProd_succ (a : ℕ → A) (n : ℕ) : orderedProd a (n + 1) = orderedProd a n * a n := by
  simp [orderedProd, List.range_succ]

/-- Ordered products with bounded partial products and `∑ ‖a n - 1‖ < ∞` are Cauchy. No
commutativity is used. -/
theorem cauchySeq_orderedProd {a : ℕ → A} {M : ℝ} (hM : ∀ n, ‖orderedProd a n‖ ≤ M)
    (ha : Summable fun n => ‖a n - 1‖) : CauchySeq (orderedProd a) := by
  refine cauchySeq_of_dist_le_of_summable (fun n => M * ‖a n - 1‖) (fun n => ?_) (ha.mul_left M)
  rw [dist_comm, dist_eq_norm, orderedProd_succ, ← mul_sub_one]
  exact (norm_mul_le _ _).trans (mul_le_mul_of_nonneg_right (hM n) (norm_nonneg _))

theorem exists_tendsto_orderedProd [CompleteSpace A] {a : ℕ → A} {M : ℝ}
    (hM : ∀ n, ‖orderedProd a n‖ ≤ M) (ha : Summable fun n => ‖a n - 1‖) :
    ∃ L, Tendsto (orderedProd a) atTop (𝓝 L) :=
  cauchySeq_tendsto_of_complete (cauchySeq_orderedProd hM ha)

end OrderedProduct

section Unitary

open scoped Matrix.Norms.L2Operator

variable {n : Type*} [Fintype n] [DecidableEq n] [Nonempty n]

omit [Nonempty n] in
theorem orderedProd_mem_unitary {a : ℕ → Matrix n n ℂ} (hu : ∀ k, a k ∈ unitary (Matrix n n ℂ))
    (N : ℕ) : orderedProd a N ∈ unitary (Matrix n n ℂ) := by
  refine list_prod_mem fun x hx => ?_
  obtain ⟨k, -, rfl⟩ := List.mem_map.mp hx
  exact hu k

/-- Fixed dimension, `L²` operator norm: unitary factors with `∑ ‖S_k - 1‖ < ∞` give a convergent
ordered product; the limit is unitary and the determinants converge to its determinant. -/
theorem tendsto_orderedProd_unitary {a : ℕ → Matrix n n ℂ} (hu : ∀ k, a k ∈ unitary (Matrix n n ℂ))
    (ha : Summable fun k => ‖a k - 1‖) :
    ∃ L ∈ unitary (Matrix n n ℂ), Tendsto (orderedProd a) atTop (𝓝 L) ∧
      Tendsto (fun N => det (orderedProd a N)) atTop (𝓝 (det L)) := by
  obtain ⟨L, hL⟩ := exists_tendsto_orderedProd
    (fun N => (CStarRing.norm_of_mem_unitary (orderedProd_mem_unitary hu N)).le) ha
  refine ⟨L, isClosed_unitary.mem_of_tendsto hL
    (Eventually.of_forall (orderedProd_mem_unitary hu)), hL, ?_⟩
  exact ((continuous_id.matrix_det).tendsto L).comp hL

theorem norm_cayleyS_sub_one_le {K : Matrix n n ℂ} {c : ℝ} (hc : 0 ≤ c) (t : ℝ) :
    ‖cayleyS K c (t * Complex.I) - 1‖ ≤ 2 * t ^ 2 * c + 2 * |t| * ‖K‖ := by
  have hD : 1 - ((t : ℂ) * Complex.I) ^ 2 * c = ((1 + t ^ 2 * c : ℝ) : ℂ) := by
    push_cast; ring_nf; rw [Complex.I_sq]; ring
  have hg : (1 : ℝ) ≤ 1 + t ^ 2 * c := by nlinarith [sq_nonneg t]
  have hg0 : (0 : ℝ) < 1 + t ^ 2 * c := by linarith
  have e : cayleyS K c (t * Complex.I) - 1 = ((1 + t ^ 2 * c : ℝ) : ℂ)⁻¹ •
      ((((-2 * t ^ 2 * c : ℝ)) : ℂ) • (1 : Matrix n n ℂ) + (2 * (t * Complex.I)) • K) := by
    have h0 : ((1 + t ^ 2 * c : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hg0.ne'
    have h2 : 1 + ((t : ℂ) * Complex.I) ^ 2 * c = ((1 - t ^ 2 * c : ℝ) : ℂ) := by
      push_cast; ring_nf; rw [Complex.I_sq]; ring
    have key : ((-2 * t ^ 2 * c : ℝ) : ℂ) =
        ((1 - t ^ 2 * c : ℝ) : ℂ) - ((1 + t ^ 2 * c : ℝ) : ℂ) := by
      push_cast; ring
    rw [cayleyS, hD, h2, key, sub_smul, sub_add_eq_add_sub, smul_sub, smul_smul _ (_ : ℂ),
      inv_mul_cancel₀ h0, one_smul]
  rw [e, norm_smul, norm_inv]
  have hn : ‖((1 + t ^ 2 * c : ℝ) : ℂ)‖ = 1 + t ^ 2 * c := by
    rw [Complex.norm_real, Real.norm_of_nonneg hg0.le]
  rw [hn]
  have hb : ‖(((-2 * t ^ 2 * c : ℝ)) : ℂ) • (1 : Matrix n n ℂ) + (2 * (t * Complex.I)) • K‖ ≤
      2 * t ^ 2 * c + 2 * |t| * ‖K‖ := by
    refine (norm_add_le _ _).trans ?_
    rw [norm_smul, norm_smul, CStarRing.norm_one, mul_one, Complex.norm_real, Real.norm_eq_abs]
    have : ‖2 * ((t : ℂ) * Complex.I)‖ = 2 * |t| := by
      rw [norm_mul, norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs]
      norm_num
    rw [this, abs_of_nonpos (by nlinarith [sq_nonneg t])]
    linarith
  calc (1 + t ^ 2 * c)⁻¹ * ‖_‖ ≤ 1 * (2 * t ^ 2 * c + 2 * |t| * ‖K‖) := by
        refine mul_le_mul (inv_le_one_of_one_le₀ hg) hb (norm_nonneg _) zero_le_one
    _ = _ := one_mul _

/-- Cayley channels whose generators are summable give a convergent ordered product on the
critical line. -/
theorem tendsto_orderedProd_cayleyS {K : ℕ → Matrix n n ℂ} {c : ℕ → ℝ} (hc : ∀ k, 0 ≤ c k)
    (hK : ∀ k, (K k)ᴴ = K k) (hKK : ∀ k, K k * K k = (c k : ℂ) • 1) (hcs : Summable c)
    (hKs : Summable fun k => ‖K k‖) (t : ℝ) :
    ∃ L ∈ unitary (Matrix n n ℂ),
      Tendsto (orderedProd fun k => cayleyS (K k) (c k) (t * Complex.I)) atTop (𝓝 L) := by
  obtain ⟨L, hL, h, -⟩ := tendsto_orderedProd_unitary
    (fun k => cayleyS_mem_unitary (hc k) (hK k) (hKK k) t)
    (Summable.of_nonneg_of_le (fun _ => norm_nonneg _)
      (fun k => norm_cayleyS_sub_one_le (K := K k) (hc k) t)
      ((hcs.mul_left (2 * t ^ 2)).add (hKs.mul_left (2 * |t|)) |>.congr fun k => by ring))
  exact ⟨L, hL, h⟩

end Unitary


theorem primesUpTo_succ (N : ℕ) :
    primesUpTo (N + 1) = primesUpTo N ++ if (N + 1).Prime then [N + 1] else [] := by
  simp only [primesUpTo, List.range_succ, List.filter_append]
  split_ifs with h <;> simp [h]

theorem schemeA_prime {n : Type*} [Fintype n] [DecidableEq n] (Sinf : Matrix n n ℂ)
    (S : ℕ → Matrix n n ℂ) {q : ℕ} (hq : q.Prime) :
    schemeA Sinf S q = schemeA Sinf S (q - 1) * S q := by
  obtain ⟨N, rfl⟩ : ∃ N, q = N + 1 := ⟨q - 1, (Nat.sub_add_cancel hq.one_le).symm⟩
  simp [schemeA, primesUpTo_succ, hq, mul_assoc]

section CriticalLine

variable (t : ℝ)

/-- `g(L) = 1 + t²(L² + 1)`, the denominator of the Cayley channel on the critical line. -/
noncomputable def cayleyDen (L : ℝ) : ℝ := 1 + t ^ 2 * (L ^ 2 + 1)

theorem cayleyDen_pos (L : ℝ) : 0 < cayleyDen t L := by unfold cayleyDen; positivity

/-- Explicit form on the critical line: with `L = log p`, `g = 1 + t²(L² + 1)`,
`S_p = [[(2 - g)/g + i·2tL/g, i·2t/g], [i·2t/g, (2 - g)/g - i·2tL/g]]`. -/
theorem localS_criticalLine (p : ℕ) :
    localS p (criticalLine t) =
      !![(((2 - cayleyDen t (Real.log p)) / cayleyDen t (Real.log p) : ℝ) : ℂ) +
          ((2 * t * Real.log p / cayleyDen t (Real.log p) : ℝ) : ℂ) * Complex.I,
        ((2 * t / cayleyDen t (Real.log p) : ℝ) : ℂ) * Complex.I;
        ((2 * t / cayleyDen t (Real.log p) : ℝ) : ℂ) * Complex.I,
        (((2 - cayleyDen t (Real.log p)) / cayleyDen t (Real.log p) : ℝ) : ℂ) -
          ((2 * t * Real.log p / cayleyDen t (Real.log p) : ℝ) : ℂ) * Complex.I] := by
  have hg := (cayleyDen_pos t (Real.log p)).ne'
  have hD : 1 - (criticalLine t - 1 / 2) ^ 2 * (localGenSq p : ℂ) =
      ((cayleyDen t (Real.log p) : ℝ) : ℂ) := by
    rw [criticalLine_sub_half, cayleyDen, localGenSq]; push_cast; ring_nf; rw [Complex.I_sq]; ring
  have hN : 1 + (criticalLine t - 1 / 2) ^ 2 * (localGenSq p : ℂ) =
      ((2 - cayleyDen t (Real.log p) : ℝ) : ℂ) := by
    rw [criticalLine_sub_half, cayleyDen, localGenSq]; push_cast; ring_nf; rw [Complex.I_sq]; ring
  rw [localS_apply, hD, hN, criticalLine_sub_half]
  have hgC : ((cayleyDen t (Real.log p) : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hg
  ext i j; fin_cases i <;> fin_cases j <;> simp <;> field_simp

variable {t}

theorem tendsto_cayleyDen_atTop (ht : t ≠ 0) : Tendsto (cayleyDen t) atTop atTop := by
  have h2 : 0 < t ^ 2 := by positivity
  refine tendsto_atTop_add_const_left _ 1 ?_
  refine Tendsto.const_mul_atTop h2 (tendsto_atTop_add_const_right _ 1 ?_)
  exact tendsto_pow_atTop two_ne_zero

theorem tendsto_cayley_diag (ht : t ≠ 0) :
    Tendsto (fun L => (2 - cayleyDen t L) / cayleyDen t L) atTop (𝓝 (-1)) := by
  have h := (tendsto_cayleyDen_atTop ht).inv_tendsto_atTop
  have e : (fun L => (2 - cayleyDen t L) / cayleyDen t L) = fun L => 2 * (cayleyDen t L)⁻¹ - 1 := by
    funext L; have := (cayleyDen_pos t L).ne'; field_simp
  rw [e]
  simpa using (h.const_mul 2).sub_const 1

theorem tendsto_cayley_offDiag (ht : t ≠ 0) :
    Tendsto (fun L => 2 * t / cayleyDen t L) atTop (𝓝 0) := by
  simpa [div_eq_mul_inv] using (tendsto_cayleyDen_atTop ht).inv_tendsto_atTop.const_mul (2 * t)

theorem tendsto_cayley_phase (ht : t ≠ 0) :
    Tendsto (fun L => 2 * t * L / cayleyDen t L) atTop (𝓝 0) := by
  have h2 : 0 < t ^ 2 := by positivity
  have hb : Tendsto (fun L : ℝ => 2 * (L⁻¹ * |t|⁻¹)) atTop (𝓝 0) := by
    simpa using (tendsto_inv_atTop_zero.mul_const |t|⁻¹).const_mul 2
  refine squeeze_zero_norm' ?_ hb
  filter_upwards [eventually_gt_atTop 0] with L hL
  have hg := cayleyDen_pos t L
  have hta : 0 < |t| := abs_pos.mpr ht
  rw [Real.norm_eq_abs, abs_div, abs_of_pos hg, abs_mul, abs_mul, abs_two, abs_of_pos hL,
    div_le_iff₀ hg]
  have hsq : |t| * L * (|t| * L) ≤ cayleyDen t L := by
    unfold cayleyDen; nlinarith [sq_abs t]
  have e : 2 * |t| * L = 2 * (L⁻¹ * |t|⁻¹) * (|t| * L * (|t| * L)) := by
    field_simp
  rw [e]
  exact mul_le_mul_of_nonneg_left hsq (by positivity)

/-- For `t ≠ 0`, `S_p(1/2 + it) → -I` as `p → ∞`. -/
theorem tendsto_localS_criticalLine (ht : t ≠ 0) :
    Tendsto (fun p : ℕ => localS p (criticalLine t)) atTop (𝓝 (-1)) := by
  have hlog : Tendsto (fun p : ℕ => Real.log p) atTop atTop :=
    Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  have hd := (Complex.continuous_ofReal.tendsto _).comp ((tendsto_cayley_diag ht).comp hlog)
  have ho := ((Complex.continuous_ofReal.tendsto _).comp
    ((tendsto_cayley_offDiag ht).comp hlog)).mul_const Complex.I
  have hp := ((Complex.continuous_ofReal.tendsto _).comp
    ((tendsto_cayley_phase ht).comp hlog)).mul_const Complex.I
  simp only [Function.comp_def, Complex.ofReal_zero, zero_mul] at hd ho hp
  simp_rw [localS_criticalLine]
  refine tendsto_pi_nhds.2 fun i => tendsto_pi_nhds.2 fun j => ?_
  fin_cases i <;> fin_cases j
  · simpa using hd.add hp
  · simpa using ho
  · simpa using ho
  · simpa using hd.sub hp

/-- The raw ordered product of the Cayley channels does not converge on the critical line
(`t ≠ 0`), in the entrywise topology (equivalently any norm on `2 × 2` matrices). -/
theorem not_tendsto_localSchemeA (ht : t ≠ 0) (L : Matrix (Fin 2) (Fin 2) ℂ) :
    ¬ Tendsto (fun N => localSchemeA N (criticalLine t)) atTop (𝓝 L) := by
  intro hL
  have hLu : L ∈ unitary (Matrix (Fin 2) (Fin 2) ℂ) :=
    isClosed_unitary.mem_of_tendsto hL (Eventually.of_forall fun N => localSchemeA_mem_unitary N t)
  have hq : Tendsto (Nat.nth Nat.Prime) atTop atTop :=
    (Nat.nth_strictMono Nat.infinite_setOfPred_prime).tendsto_atTop
  have h1 : Tendsto (fun k => star (localSchemeA (Nat.nth Nat.Prime k - 1) (criticalLine t)) *
      localSchemeA (Nat.nth Nat.Prime k) (criticalLine t)) atTop (𝓝 (star L * L)) :=
    ((continuous_star.tendsto L).comp (hL.comp ((tendsto_sub_atTop_nat 1).comp hq))).mul
      (hL.comp hq)
  have h2 : ∀ k, star (localSchemeA (Nat.nth Nat.Prime k - 1) (criticalLine t)) *
      localSchemeA (Nat.nth Nat.Prime k) (criticalLine t) =
        localS (Nat.nth Nat.Prime k) (criticalLine t) := by
    intro k
    have hu : schemeA 1 (fun p => localS p (criticalLine t)) (Nat.nth Nat.Prime k - 1) ∈
        unitary (Matrix (Fin 2) (Fin 2) ℂ) := localSchemeA_mem_unitary _ t
    rw [localSchemeA, localSchemeA, schemeA_prime _ _ (Nat.prime_nth_prime k), ← mul_assoc,
      Unitary.star_mul_self_of_mem hu, one_mul]
  simp only [h2, Unitary.star_mul_self_of_mem hLu] at h1
  have h3 := tendsto_nhds_unique h1 ((tendsto_localS_criticalLine ht).comp hq)
  have := congrFun (congrFun h3 0) 0
  norm_num at this

theorem norm_localS_criticalLine_zero_one (p : ℕ) :
    ‖localS p (criticalLine t) 0 1‖ = 2 * |t| / cayleyDen t (Real.log p) := by
  rw [localS_criticalLine]
  simp [abs_of_pos (cayleyDen_pos t _)]

theorem cayleyDen_log_le (t : ℝ) {p : ℕ} (hp : 1 ≤ p) :
    cayleyDen t (Real.log p) ≤ (1 + 5 * t ^ 2) * p := by
  have hp' : (1 : ℝ) ≤ p := by exact_mod_cast hp
  have h0 : 0 ≤ Real.log p := Real.log_nonneg hp'
  have h1 : Real.log p ≤ (p : ℝ) ^ (1 / 2 : ℝ) / (1 / 2) :=
    Real.log_le_rpow_div (by positivity) (by norm_num)
  have h2 : ((p : ℝ) ^ (1 / 2 : ℝ)) ^ 2 = p := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul (by positivity)]; norm_num
  have h3 : Real.log p ^ 2 ≤ 4 * p := by
    have : Real.log p ≤ 2 * (p : ℝ) ^ (1 / 2 : ℝ) := by linarith
    nlinarith [Real.rpow_nonneg (show (0 : ℝ) ≤ p by positivity) (1 / 2 : ℝ)]
  unfold cayleyDen
  nlinarith [sq_nonneg t]

/-- On the critical line (`t ≠ 0`) the off-diagonal entries of the Cayley channels are not
summable over the primes: `∑_p 2|t| / (1 + t²((log p)² + 1)) = ∞` (comparison with `∑ 1/p`). -/
theorem not_summable_localS_zero_one (ht : t ≠ 0) :
    ¬ Summable (Set.indicator {p : ℕ | p.Prime} fun p => ‖localS p (criticalLine t) 0 1‖) := by
  intro h
  apply not_summable_one_div_on_primes
  set C : ℝ := 2 * |t| / (1 + 5 * t ^ 2) with hC
  have hCpos : 0 < C := by have := abs_pos.mpr ht; positivity
  have hle : Summable (Set.indicator {p : ℕ | p.Prime} fun n : ℕ => C * (1 / (n : ℝ))) := by
    refine h.of_nonneg_of_le (fun n => ?_) (fun n => ?_)
    · by_cases hn : n.Prime
      · simp only [Set.indicator_of_mem (show n ∈ {p : ℕ | p.Prime} from hn)]; positivity
      · simp [Set.indicator_of_notMem (show n ∉ {p : ℕ | p.Prime} from hn)]
    · by_cases hn : n.Prime
      · simp only [Set.indicator_of_mem (show n ∈ {p : ℕ | p.Prime} from hn),
          norm_localS_criticalLine_zero_one]
        have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn.one_le
        have hg := cayleyDen_pos t (Real.log n)
        have hb := cayleyDen_log_le t hn.one_le
        rw [hC, div_mul_div_comm, mul_one, div_le_div_iff₀ (by positivity) hg]
        have := abs_nonneg t
        nlinarith
      · simp [Set.indicator_of_notMem (show n ∉ {p : ℕ | p.Prime} from hn)]
  refine (hle.mul_left C⁻¹).congr fun n => ?_
  by_cases hn : n.Prime
  · simp only [Set.indicator_of_mem (show n ∈ {p : ℕ | p.Prime} from hn)]
    field_simp
  · simp [Set.indicator_of_notMem (show n ∉ {p : ℕ | p.Prime} from hn)]

/-- No diagonal normalization `S_p ↦ D_p S_p` with `|(D_p)_{00}| = 1` (in particular `S_p ↦ -S_p`)
makes the off-diagonal entries summable over the primes. -/
theorem not_summable_diagonal_mul_localS (ht : t ≠ 0) (d : ℕ → Fin 2 → ℂ)
    (hd : ∀ p, ‖d p 0‖ = 1) :
    ¬ Summable (Set.indicator {p : ℕ | p.Prime}
      fun p => ‖(diagonal (d p) * localS p (criticalLine t) - 1) 0 1‖) := by
  have e : ∀ p, ‖(diagonal (d p) * localS p (criticalLine t) - 1) 0 1‖ =
      ‖localS p (criticalLine t) 0 1‖ := fun p => by
    simp [diagonal_mul, Matrix.sub_apply, hd]
  simp only [e]
  exact not_summable_localS_zero_one ht

section L2

open scoped Matrix.Norms.L2Operator

/-- Hence the hypothesis `∑_p ‖D_p S_p - I‖ < ∞` of `tendsto_orderedProd_unitary` fails for every
such normalization (`L²` operator norm). -/
theorem not_summable_norm_diagonal_mul_localS_sub_one (ht : t ≠ 0) (d : ℕ → Fin 2 → ℂ)
    (hd : ∀ p, ‖d p 0‖ = 1) :
    ¬ Summable (Set.indicator {p : ℕ | p.Prime}
      fun p => ‖diagonal (d p) * localS p (criticalLine t) - 1‖) := by
  intro h
  refine not_summable_diagonal_mul_localS ht d hd (h.of_nonneg_of_le (fun n => ?_) (fun n => ?_))
  · by_cases hn : n.Prime
    · simp only [Set.indicator_of_mem (show n ∈ {p : ℕ | p.Prime} from hn)]; positivity
    · simp [Set.indicator_of_notMem (show n ∉ {p : ℕ | p.Prime} from hn)]
  · by_cases hn : n.Prime
    · simp only [Set.indicator_of_mem (show n ∈ {p : ℕ | p.Prime} from hn)]
      exact Matrix.norm_apply_le_l2_opNorm _ 0 1
    · simp [Set.indicator_of_notMem (show n ∉ {p : ℕ | p.Prime} from hn)]

end L2

end CriticalLine

end ATNP
