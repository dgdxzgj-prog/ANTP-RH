module

public import ATNP.Basic.Definitions
public import ATNP.Weil.QuadraticForm
public import Mathlib.NumberTheory.LSeries.ZetaZeros
public import Mathlib.Analysis.Analytic.Order
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Algebra.Order.BigOperators.Group.Finset

@[expose] public section

/-!
# Multiplicity-aware zero truncations and finite zero sums

Month 03 · Week 01.

## Mathlib audit (`riemannZetaZeros`)

| Fact | Status in Mathlib `v4.37.0` |
|---|---|
| `riemannZetaZeros = riemannZeta ⁻¹' {0}` | set of zeros only |
| closed / discrete / compact ∩ zeros finite | proved in `ZetaZeros.lean` |
| algebraic multiplicity | **absent** |
| counting function `N(T)` / asymptotics | **absent** |

A plain sum over a `Set ℂ` is **not** a multiplicity-weighted zero sum.
Finite-height truncations of **nontrivial** zeros are finite (critical strip + height
bound ⇒ closed ball ⇒ Mathlib finiteness). Truncating the full set
`riemannZetaZeros` by imaginary part alone is **not** finite: trivial zeros
`-2(n+1)` all have imaginary part `0`.

## Claims / non-claims

* Claims: multiplicity interface; finite nontrivial truncations; draft `N(T)`;
  finite weighted pairing sums.
* Does **not** claim: infinite absolute convergence; `N(T)=O(T log T)`;
  classical Weil formula / positivity; RH.
-/

namespace ATNP

open Complex Set Metric

/-! ## Multiplicity -/

/-- Algebraic multiplicity of `riemannZeta` at `ρ`, as `analyticOrderNatAt`.

On a nontrivial zero this is a positive natural (see
`one_le_zeroMultiplicity_of_nontrivialZero`). At non-zeros, or at the junk point
`ρ = 1` where zeta is not analytic, Mathlib returns `0`. This is **not** the
indicator of `riemannZetaZeros`: that set carries no multiplicity. -/
noncomputable def zeroMultiplicity (ρ : ℂ) : ℕ :=
  analyticOrderNatAt riemannZeta ρ

lemma analyticAt_riemannZeta_of_ne_one {ρ : ℂ} (h : ρ ≠ 1) :
    AnalyticAt ℂ riemannZeta ρ :=
  analyticOn_riemannZeta ρ (mem_compl_singleton_iff.mpr h)

lemma nontrivialZero_ne_one {ρ : ℂ} (h : NontrivialZero ρ) : ρ ≠ 1 := by
  intro hρ
  have hre : ρ.re < 1 := h.2.2
  rw [hρ] at hre
  norm_num at hre

/-- Zeta has finite analytic order on `{1}ᶜ` (finite at `s = 2`, identity theorem). -/
lemma analyticOrderAt_riemannZeta_ne_top {ρ : ℂ} (hρ : ρ ≠ 1) :
    analyticOrderAt riemannZeta ρ ≠ ⊤ := by
  have hU : IsConnected ({1}ᶜ : Set ℂ) :=
    isConnected_compl_singleton_of_one_lt_rank (by simp) (1 : ℂ)
  have h2mem : (2 : ℂ) ∈ ({1}ᶜ : Set ℂ) := by simp
  have hρmem : ρ ∈ ({1}ᶜ : Set ℂ) := mem_compl_singleton_iff.mpr hρ
  have h2an : AnalyticAt ℂ riemannZeta (2 : ℂ) := analyticAt_riemannZeta_of_ne_one (by norm_num)
  have h2ne : riemannZeta (2 : ℂ) ≠ 0 :=
    riemannZeta_ne_zero_of_one_le_re (by norm_num : (1 : ℝ) ≤ (2 : ℂ).re)
  have h2ord : analyticOrderAt riemannZeta (2 : ℂ) ≠ ⊤ := by
    have h0 : analyticOrderAt riemannZeta (2 : ℂ) = 0 :=
      (h2an.analyticOrderAt_eq_zero).2 h2ne
    simp [h0]
  exact AnalyticOnNhd.analyticOrderAt_ne_top_of_isPreconnected
    (f := riemannZeta) (U := ({1}ᶜ : Set ℂ)) analyticOn_riemannZeta hU.isPreconnected
    h2mem hρmem h2ord

/-- Nontrivial zeros have positive algebraic multiplicity. -/
theorem one_le_zeroMultiplicity_of_nontrivialZero {ρ : ℂ} (h : NontrivialZero ρ) :
    1 ≤ zeroMultiplicity ρ := by
  have hne1 : ρ ≠ 1 := nontrivialZero_ne_one h
  have han : AnalyticAt ℂ riemannZeta ρ := analyticAt_riemannZeta_of_ne_one hne1
  have hne_top : analyticOrderAt riemannZeta ρ ≠ ⊤ :=
    analyticOrderAt_riemannZeta_ne_top hne1
  have hne_zero : analyticOrderAt riemannZeta ρ ≠ 0 :=
    han.analyticOrderAt_ne_zero.mpr h.1
  have hne : analyticOrderNatAt riemannZeta ρ ≠ 0 := by
    rw [analyticOrderNatAt, Ne, ENat.toNat_eq_zero]
    exact not_or.mpr ⟨hne_zero, hne_top⟩
  exact Nat.one_le_iff_ne_zero.mpr (by simpa [zeroMultiplicity] using hne)

/-! ## Finite-height truncations of nontrivial zeros -/

/-- Nontrivial zeros with \(0 < \operatorname{Im}\rho \le T\).

Counting convention for the Week-01 draft:
\[
N(T)=\sum_{\substack{\rho\\ 0<\operatorname{Im}\rho\le T}} m_\rho.
\]
Negative-imaginary partners are omitted here; recover them from functional-equation
symmetry when needed. -/
def nontrivialZerosImBounded (T : ℝ) : Set ℂ :=
  {ρ | NontrivialZero ρ ∧ 0 < ρ.im ∧ ρ.im ≤ T}

lemma nontrivialZerosImBounded_subset_riemannZetaZeros (T : ℝ) :
    nontrivialZerosImBounded T ⊆ riemannZetaZeros := by
  intro ρ hρ
  exact mem_riemannZetaZeros.mpr hρ.1.1

lemma nontrivialZerosImBounded_eq_empty_of_nonpos {T : ℝ} (hT : T ≤ 0) :
    nontrivialZerosImBounded T = ∅ := by
  ext ρ
  simp only [nontrivialZerosImBounded, mem_ofPred_eq, mem_empty_iff_false, iff_false]
  intro ⟨_, him_pos, him_le⟩
  linarith

/-- Height-bounded nontrivial zeros sit in a closed ball. -/
lemma nontrivialZerosImBounded_subset_closedBall (T : ℝ) :
    nontrivialZerosImBounded T ⊆ closedBall (0 : ℂ) (1 + max T 0) := by
  intro ρ hρ
  rw [mem_closedBall, dist_zero_right]
  have hre : |ρ.re| < 1 :=
    abs_lt.mpr ⟨lt_trans (by norm_num : (-1 : ℝ) < 0) hρ.1.2.1, hρ.1.2.2⟩
  have him : |ρ.im| ≤ max T 0 := by
    rw [abs_of_pos hρ.2.1]
    exact hρ.2.2.trans (le_max_left _ _)
  have hnorm : ‖ρ‖ ≤ |ρ.re| + |ρ.im| := norm_le_abs_re_add_abs_im ρ
  exact (lt_of_le_of_lt hnorm (add_lt_add_of_lt_of_le hre him)).le

/-- Nontrivial zeros of bounded positive imaginary part form a finite set. -/
theorem nontrivialZerosImBounded_finite (T : ℝ) :
    (nontrivialZerosImBounded T).Finite := by
  refine Finite.subset
    ((isCompact_closedBall (0 : ℂ) (1 + max T 0)).inter_riemannZetaZeros_finite) ?_
  intro ρ hρ
  exact ⟨nontrivialZerosImBounded_subset_closedBall T hρ,
    nontrivialZerosImBounded_subset_riemannZetaZeros T hρ⟩

/-- Full-plane zeros truncated by height alone need **not** be finite: the trivial
zeros `-2(n+1)` all lie on the real axis (`im = 0`). -/
theorem infinite_trivialZeros_in_height_zero_slice :
    ¬ (riemannZetaZeros ∩ {ρ : ℂ | ρ.im = 0}).Finite := by
  intro hfin
  have hinj : Function.Injective fun n : ℕ => (-2 : ℂ) * ((n : ℂ) + 1) := by
    intro a b hab
    have h2 : (-2 : ℂ) ≠ 0 := by norm_num
    have hab' : (a : ℂ) + 1 = (b : ℂ) + 1 := mul_left_cancel₀ h2 hab
    have hab'' : (a : ℝ) + 1 = (b : ℝ) + 1 := by
      simpa using congrArg Complex.re hab'
    exact Nat.cast_injective (add_right_cancel hab'')
  have hmem : ∀ n : ℕ, (-2 : ℂ) * ((n : ℂ) + 1) ∈
      riemannZetaZeros ∩ {ρ : ℂ | ρ.im = 0} := by
    intro n
    refine ⟨mem_riemannZetaZeros.mpr ?_, ?_⟩
    · simpa using riemannZeta_neg_two_mul_nat_add_one n
    · simp
  exact (infinite_of_injective_forall_mem hinj hmem) hfin

/-! ## Draft counting function (definition only) -/

/-- Draft zero-counting function
\(N(T)=\sum_{0<\operatorname{Im}\rho\le T} m_\rho\)
over nontrivial zeros, with algebraic multiplicity.

This is a **definition**. No asymptotic `N(T) = O(T log T)` is claimed. -/
noncomputable def zeroCountingFunction (T : ℝ) : ℕ :=
  ∑ ρ ∈ (nontrivialZerosImBounded_finite T).toFinset, zeroMultiplicity ρ

/-- Unweighted cardinality of the same truncation (set count, not multiplicity). -/
noncomputable def zeroCountingFunctionUnweighted (T : ℝ) : ℕ :=
  (nontrivialZerosImBounded_finite T).toFinset.card

theorem zeroCountingFunctionUnweighted_le_zeroCountingFunction (T : ℝ) :
    zeroCountingFunctionUnweighted T ≤ zeroCountingFunction T := by
  classical
  unfold zeroCountingFunction zeroCountingFunctionUnweighted
  rw [Finset.card_eq_sum_ones]
  refine Finset.sum_le_sum fun ρ hρ => ?_
  have hmem : ρ ∈ nontrivialZerosImBounded T :=
    (nontrivialZerosImBounded_finite T).mem_toFinset.mp hρ
  exact one_le_zeroMultiplicity_of_nontrivialZero hmem.1

/-! ## Finite weighted zero sums -/

/-- Finite weighted pairing sum over a finite zero set.

`weight` may encode algebraic multiplicity (`zeroMultiplicity`) or be identically
`1` (set sum). Absolute convergence of the **infinite** series over all nontrivial
zeros is **not** asserted by inhabiting this structure: every finite set gives a
well-defined sum, independently of any `N(T)` bound. -/
structure ZeroSumFinite where
  g : WeilTestFunction
  /-- Mellin transform used as \(G\). -/
  G : ℂ → ℂ := testMellin g
  zeros : Set ℂ
  finite : zeros.Finite
  /-- Multiplicity / weight at each point. Default `1` is the pure set sum. -/
  weight : ℂ → ℕ := fun _ => 1

/-- Finite sum \(\sum_{\rho\in Z} w(\rho)\,G(\rho)\overline{G(1-\overline\rho)}\). -/
noncomputable def ZeroSumFinite.sum (Z : ZeroSumFinite) : ℂ :=
  ∑ ρ ∈ Z.finite.toFinset, (Z.weight ρ : ℂ) * zeroPairTerm Z.G ρ

/-- Absolute summability of pairing norms on the underlying finite set
(without weights). Same statement as `ZeroSumAbsConv.of_finite`. -/
theorem ZeroSumFinite.absConv_unweighted (Z : ZeroSumFinite) :
    ZeroSumAbsConv Z.G Z.zeros :=
  ZeroSumAbsConv.of_finite Z.G Z.zeros Z.finite

/-- Weighted absolute convergence:
\(\sum_{\rho\in Z} w(\rho)\,\|G(\rho)\overline{G(1-\overline\rho)}\|<\infty\).
For multiplicity weights this is the hypothesis a multiplicity-aware zero sum needs.
It is an assumption unless proved for a specific `zeros`. -/
def ZeroSumWeightedAbsConv (G : ℂ → ℂ) (zeros : Set ℂ) (weight : ℂ → ℕ) : Prop :=
  Summable fun ρ : zeros => (weight ρ.val : ℝ) * ‖zeroPairTerm G ρ.val‖

/-- On a finite zero set every weighted family is absolutely summable.
This is a finite statement, not convergence of the infinite zero sum. -/
theorem ZeroSumWeightedAbsConv.of_finite (G : ℂ → ℂ) (zeros : Set ℂ) (weight : ℂ → ℕ)
    (hfin : zeros.Finite) : ZeroSumWeightedAbsConv G zeros weight := by
  have : Fintype zeros := hfin.fintype
  exact (hasSum_fintype
    (fun ρ : zeros => (weight ρ.val : ℝ) * ‖zeroPairTerm G ρ.val‖)).summable

/-- Weighted terms have norm `weight * ‖pair‖`, so weighted absolute convergence is
summability of the norms of the weighted complex terms. -/
lemma norm_weighted_zeroPairTerm (G : ℂ → ℂ) (weight : ℂ → ℕ) (ρ : ℂ) :
    ‖(weight ρ : ℂ) * zeroPairTerm G ρ‖ = (weight ρ : ℝ) * ‖zeroPairTerm G ρ‖ := by
  rw [norm_mul, Complex.norm_natCast]

/-- Finite weighted absolute summability for a `ZeroSumFinite` (uses `Z.weight`). -/
theorem ZeroSumFinite.absConv_weighted (Z : ZeroSumFinite) :
    ZeroSumWeightedAbsConv Z.G Z.zeros Z.weight :=
  ZeroSumWeightedAbsConv.of_finite Z.G Z.zeros Z.weight Z.finite

/-- The finite weighted sum equals the `tsum` over the subtype. -/
theorem ZeroSumFinite.sum_eq_tsum (Z : ZeroSumFinite) :
    Z.sum = ∑' ρ : Z.zeros, (Z.weight ρ.val : ℂ) * zeroPairTerm Z.G ρ.val := by
  have : Fintype Z.zeros := Z.finite.fintype
  rw [tsum_fintype, ZeroSumFinite.sum]
  exact (Finset.sum_subtype Z.finite.toFinset (fun _ => Z.finite.mem_toFinset)
    (fun ρ => (Z.weight ρ : ℂ) * zeroPairTerm Z.G ρ))

/-- Height truncation of nontrivial zeros with multiplicity weights.
Existence of this object is **not** infinite absolute convergence. -/
noncomputable def zeroSumFinite_nontrivialImBounded (g : WeilTestFunction) (T : ℝ) :
    ZeroSumFinite where
  g := g
  G := testMellin g
  zeros := nontrivialZerosImBounded T
  finite := nontrivialZerosImBounded_finite T
  weight := zeroMultiplicity

/-- Empty finite sum is zero. -/
theorem ZeroSumFinite.sum_empty (g : WeilTestFunction) (G : ℂ → ℂ)
    (weight : ℂ → ℕ) :
    (⟨g, G, ∅, finite_empty, weight⟩ : ZeroSumFinite).sum = 0 := by
  simp [ZeroSumFinite.sum]

/-- Sanity: height truncation at non-positive `T` gives the empty sum. -/
theorem zeroSumFinite_nontrivialImBounded_sum_of_nonpos (g : WeilTestFunction) {T : ℝ}
    (hT : T ≤ 0) :
    (zeroSumFinite_nontrivialImBounded g T).sum = 0 := by
  simp [ZeroSumFinite.sum, zeroSumFinite_nontrivialImBounded,
    nontrivialZerosImBounded_eq_empty_of_nonpos hT]

/-! ## Multiplicity-aware (possibly infinite) zero sums -/

/-- Multiplicity-aware zero-sum data: zero set, weight (e.g. `zeroMultiplicity`), Mellin
transform `G`, and an explicit **weighted** absolute-convergence hypothesis.

This is the interface the infinite zero sum should use. Unlike `ZeroSumCandidate` it
keeps the weights. Inhabiting it for all nontrivial zeta zeros requires a proof of
`weightedAbsConv`; see `ATNP.Weil.ZeroSumConvergence` for the conditional route. -/
structure MultiplicityZeroSum where
  g : WeilTestFunction
  G : ℂ → ℂ := testMellin g
  zeros : Set ℂ
  weight : ℂ → ℕ
  weightedAbsConv : ZeroSumWeightedAbsConv G zeros weight

/-- \(\sum_{\rho} w(\rho)\,G(\rho)\overline{G(1-\overline\rho)}\) as a `tsum`. -/
noncomputable def MultiplicityZeroSum.sum (Z : MultiplicityZeroSum) : ℂ :=
  ∑' ρ : Z.zeros, (Z.weight ρ.val : ℂ) * zeroPairTerm Z.G ρ.val

/-- The weighted complex terms are summable (absolute convergence ⇒ convergence). -/
theorem MultiplicityZeroSum.summable (Z : MultiplicityZeroSum) :
    Summable fun ρ : Z.zeros => (Z.weight ρ.val : ℂ) * zeroPairTerm Z.G ρ.val := by
  have h : Summable fun ρ : Z.zeros => (Z.weight ρ.val : ℝ) * ‖zeroPairTerm Z.G ρ.val‖ :=
    Z.weightedAbsConv
  exact Summable.of_norm (h.congr fun ρ => (norm_weighted_zeroPairTerm _ _ _).symm)

/-- A finite weighted sum is a `MultiplicityZeroSum` with the same value; weights kept. -/
noncomputable def ZeroSumFinite.toMultiplicityZeroSum (Z : ZeroSumFinite) :
    MultiplicityZeroSum where
  g := Z.g
  G := Z.G
  zeros := Z.zeros
  weight := Z.weight
  weightedAbsConv := Z.absConv_weighted

theorem ZeroSumFinite.toMultiplicityZeroSum_sum (Z : ZeroSumFinite) :
    Z.toMultiplicityZeroSum.sum = Z.sum :=
  (Z.sum_eq_tsum).symm

/-- Bridge: every `ZeroSumFinite` gives a `ZeroSumCandidate` via the unweighted set
sum and `of_finite`. Multiplicity weights are discarded — set sum ≠ multiplicity sum.
Use `toMultiplicityZeroSum` when weights must be kept. -/
noncomputable def ZeroSumFinite.toZeroSumCandidate (Z : ZeroSumFinite) : ZeroSumCandidate where
  g := Z.g
  G := Z.G
  zeros := Z.zeros
  absConv := Z.absConv_unweighted

end ATNP
