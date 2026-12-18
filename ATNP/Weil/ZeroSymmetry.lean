module

public import ATNP.Weil.ZeroSumConvergence
public import ATNP.Analysis.CompletedZeta
public import Mathlib.Analysis.Calculus.Deriv.Star
public import Mathlib.Analysis.Calculus.IteratedDeriv.Defs
public import Mathlib.NumberTheory.Harmonic.ZetaAsymp
public import Mathlib.Analysis.SpecialFunctions.Log.Basic

@[expose] public section

/-!
# Zero symmetry and the counting bridge (Month 03 · Week 03)

## Symmetries of nontrivial zeros

* `nontrivialZero_conj_iff`: `ρ` is a nontrivial zero iff `conj ρ` is
  (`riemannZeta_conj`, Mathlib).
* `zeroMultiplicity_conj`: the analytic order of `ζ` is invariant under `ρ ↦ conj ρ`.
  Proof: `iteratedDeriv k ζ (conj s) = conj (iteratedDeriv k ζ s)` and Mathlib's
  characterisation of `analyticOrderAt` by vanishing iterated derivatives.
* `nontrivialZero_one_sub_conj`: the reflection `ρ ↦ 1 - conj ρ` of `zeroPairTerm` preserves
  nontrivial zeros (reusing Month-01 `nontrivialZero_one_sub`, `CompletedZeta.lean`).
  **Multiplicity** invariance under `ρ ↦ 1 - ρ` is *not*
  proved here (it needs the analytic order of `Γ(s) cos(πs/2)` at `ρ`).

## Counting bridge

`PositiveZeroCountingBound C d` bounds the Week-01 counting function
`N(n) = ∑_{0 < Im ρ ≤ n} m_ρ`. Week-02's `NontrivialZeroCountingBound` bounds every finite
piece of `{ρ : |Im ρ| ≤ n}`. They are equivalent up to constants:

* `positiveZeroCountingBound_of_nontrivial` (trivial direction);
* `nontrivialZeroCountingBound_of_positive`: split `|Im ρ| ≤ n` into `Im > 0`
  (bounded by `N(n)`), `Im < 0` (mapped bijectively onto `Im > 0` by `conj`, preserving
  multiplicity, so again `≤ N(n)`) and `Im = 0` (a fixed finite set of total weight
  `realAxisZeroWeight`). Hence constant `2C + realAxisZeroWeight`, same degree `d`.

Classically there are no zeros of `ζ` on `(0,1)`, so `realAxisZeroWeight = 0`; that
fact is not formalised here and is not needed.

## Riemann–von Mangoldt interface

`RiemannVonMangoldtStatement` is the classical asymptotic
`N(T) = (T/2π) log(T/2π) − T/2π + O(log T)` as a `Prop`. It is **not proved**.
`positiveZeroCountingBound_of_riemannVonMangoldt` shows it implies a degree-2 positive
counting bound, hence (via the bridge) absolute convergence of the Week-02 zero sum.

Nothing here assumes RH or Weil positivity.
-/

namespace ATNP

open Complex Set Finset ComplexConjugate Metric

/-! ## Conjugation symmetry of `ζ` and its multiplicities -/

lemma riemannZeta_conj_conj : (conj ∘ riemannZeta ∘ conj) = riemannZeta := by
  funext s
  simp [riemannZeta_conj]

lemma iteratedDeriv_conj_conj (f : ℂ → ℂ) (k : ℕ) :
    iteratedDeriv k (conj ∘ f ∘ conj) = conj ∘ iteratedDeriv k f ∘ conj := by
  induction k with
  | zero => simp
  | succ k ih => rw [iteratedDeriv_succ, ih, deriv_conj_conj, iteratedDeriv_succ]

lemma iteratedDeriv_riemannZeta_conj (k : ℕ) (s : ℂ) :
    iteratedDeriv k riemannZeta (conj s) = conj (iteratedDeriv k riemannZeta s) := by
  have h := congrFun (iteratedDeriv_conj_conj riemannZeta k) s
  rw [riemannZeta_conj_conj] at h
  rw [h]
  simp

lemma conj_ne_one {ρ : ℂ} (h : ρ ≠ 1) : conj ρ ≠ 1 := by
  intro h'
  apply h
  simpa using congrArg conj h'

/-- The analytic order of `ζ` is invariant under complex conjugation (away from the pole). -/
theorem analyticOrderAt_riemannZeta_conj {ρ : ℂ} (hρ : ρ ≠ 1) :
    analyticOrderAt riemannZeta (conj ρ) = analyticOrderAt riemannZeta ρ := by
  have han := analyticAt_riemannZeta_of_ne_one hρ
  have han' := analyticAt_riemannZeta_of_ne_one (conj_ne_one hρ)
  have key : ∀ n : ℕ, (n : ℕ∞) ≤ analyticOrderAt riemannZeta (conj ρ) ↔
      (n : ℕ∞) ≤ analyticOrderAt riemannZeta ρ := by
    intro n
    rw [natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero han',
      natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero han]
    simp only [iteratedDeriv_riemannZeta_conj, map_eq_zero]
  obtain ⟨a, ha⟩ := ENat.ne_top_iff_exists.mp (analyticOrderAt_riemannZeta_ne_top hρ)
  obtain ⟨b, hb⟩ :=
    ENat.ne_top_iff_exists.mp (analyticOrderAt_riemannZeta_ne_top (conj_ne_one hρ))
  rw [← ha, ← hb] at key ⊢
  exact le_antisymm ((key b).mp le_rfl) ((key a).mpr le_rfl)

/-- Multiplicity is conjugation invariant (unconditionally; at `ρ = 1` both sides agree
trivially). -/
theorem zeroMultiplicity_conj (ρ : ℂ) : zeroMultiplicity (conj ρ) = zeroMultiplicity ρ := by
  by_cases hρ : ρ = 1
  · subst hρ; simp
  · simp only [zeroMultiplicity, analyticOrderNatAt, analyticOrderAt_riemannZeta_conj hρ]

theorem nontrivialZero_conj {ρ : ℂ} (h : NontrivialZero ρ) : NontrivialZero (conj ρ) :=
  ⟨by rw [riemannZeta_conj, h.1, map_zero], by simpa using h.2.1, by simpa using h.2.2⟩

theorem nontrivialZero_conj_iff {ρ : ℂ} : NontrivialZero (conj ρ) ↔ NontrivialZero ρ :=
  ⟨fun h => by simpa using nontrivialZero_conj h, nontrivialZero_conj⟩

/-- The reflection `ρ ↦ 1 - conj ρ` used by `zeroPairTerm` preserves nontrivial zeros. -/
theorem nontrivialZero_one_sub_conj {ρ : ℂ} (h : NontrivialZero ρ) :
    NontrivialZero (1 - conj ρ) :=
  nontrivialZero_one_sub (nontrivialZero_conj h)

/-! ## Symmetric height truncations -/

/-- Nontrivial zeros with `|Im ρ| ≤ T` (both half-planes). -/
def nontrivialZerosAbsImBounded (T : ℝ) : Set ℂ :=
  {ρ | NontrivialZero ρ ∧ |ρ.im| ≤ T}

theorem nontrivialZerosAbsImBounded_finite (T : ℝ) :
    (nontrivialZerosAbsImBounded T).Finite := by
  refine Set.Finite.subset
    ((isCompact_closedBall (0 : ℂ) (1 + max T 0)).inter_riemannZetaZeros_finite) ?_
  intro ρ hρ
  refine ⟨?_, mem_riemannZetaZeros.mpr hρ.1.1⟩
  rw [mem_closedBall, dist_zero_right]
  have hre : |ρ.re| < 1 :=
    abs_lt.mpr ⟨lt_trans (by norm_num : (-1 : ℝ) < 0) hρ.1.2.1, hρ.1.2.2⟩
  have him : |ρ.im| ≤ max T 0 := hρ.2.trans (le_max_left _ _)
  exact ((norm_le_abs_re_add_abs_im ρ).trans_lt (add_lt_add_of_lt_of_le hre him)).le

/-- Nontrivial zeros on the real axis. -/
def realAxisNontrivialZeros : Set ℂ :=
  {ρ | NontrivialZero ρ ∧ ρ.im = 0}

theorem realAxisNontrivialZeros_finite : realAxisNontrivialZeros.Finite :=
  (nontrivialZerosAbsImBounded_finite 0).subset fun _ hρ => ⟨hρ.1, by simp [hρ.2]⟩

/-- Total multiplicity of real-axis nontrivial zeros (classically `0`; not needed). -/
noncomputable def realAxisZeroWeight : ℝ :=
  ∑ ρ ∈ realAxisNontrivialZeros_finite.toFinset, (zeroMultiplicity ρ : ℝ)

lemma realAxisZeroWeight_nonneg : 0 ≤ realAxisZeroWeight :=
  Finset.sum_nonneg fun _ _ => by positivity

/-! ## Positive-imaginary counting and the bridge -/

/-- **Hypothesis shape.** Polynomial bound on the Week-01 counting function
`N(n) = ∑_{0 < Im ρ ≤ n} m_ρ`. -/
def PositiveZeroCountingBound (C : ℝ) (d : ℕ) : Prop :=
  ∀ n : ℕ, (zeroCountingFunction n : ℝ) ≤ C * ((n : ℝ) + 1) ^ d

lemma zeroCountingFunction_cast (T : ℝ) :
    (zeroCountingFunction T : ℝ) =
      ∑ ρ ∈ (nontrivialZerosImBounded_finite T).toFinset, (zeroMultiplicity ρ : ℝ) := by
  simp [zeroCountingFunction]

theorem zeroCountingFunction_mono {S T : ℝ} (h : S ≤ T) :
    zeroCountingFunction S ≤ zeroCountingFunction T := by
  unfold zeroCountingFunction
  refine Finset.sum_le_sum_of_subset ?_
  intro ρ hρ
  rw [Set.Finite.mem_toFinset] at hρ ⊢
  exact ⟨hρ.1, hρ.2.1, hρ.2.2.trans h⟩

/-- Upper-half-plane pieces are dominated by `N(T)`. -/
lemma sum_le_zeroCountingFunction_of_pos (T : ℝ) (u : Finset ℂ)
    (hu : ∀ ρ ∈ u, NontrivialZero ρ ∧ 0 < ρ.im ∧ ρ.im ≤ T) :
    ∑ ρ ∈ u, (zeroMultiplicity ρ : ℝ) ≤ zeroCountingFunction T := by
  rw [zeroCountingFunction_cast]
  refine Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun _ _ _ => by positivity)
  intro ρ hρ
  exact (nontrivialZerosImBounded_finite T).mem_toFinset.mpr (hu ρ hρ)

/-- Lower-half-plane pieces are dominated by `N(T)` via conjugation. -/
lemma sum_le_zeroCountingFunction_of_neg (T : ℝ) (u : Finset ℂ)
    (hu : ∀ ρ ∈ u, NontrivialZero ρ ∧ ρ.im < 0 ∧ -ρ.im ≤ T) :
    ∑ ρ ∈ u, (zeroMultiplicity ρ : ℝ) ≤ zeroCountingFunction T := by
  classical
  have hinj : Set.InjOn (conj : ℂ → ℂ) u := fun a _ b _ hab => by
    simpa using congrArg conj hab
  have himage : ∑ ρ ∈ u.image conj, (zeroMultiplicity ρ : ℝ) =
      ∑ ρ ∈ u, (zeroMultiplicity ρ : ℝ) := by
    rw [Finset.sum_image hinj]
    simp [zeroMultiplicity_conj]
  rw [← himage]
  refine sum_le_zeroCountingFunction_of_pos T _ ?_
  intro ρ hρ
  obtain ⟨σ, hσ, rfl⟩ := Finset.mem_image.mp hρ
  obtain ⟨hz, hneg, hle⟩ := hu σ hσ
  exact ⟨nontrivialZero_conj hz, by simpa using hneg, by simpa using hle⟩

lemma sum_le_realAxisZeroWeight (u : Finset ℂ)
    (hu : ∀ ρ ∈ u, NontrivialZero ρ ∧ ρ.im = 0) :
    ∑ ρ ∈ u, (zeroMultiplicity ρ : ℝ) ≤ realAxisZeroWeight := by
  unfold realAxisZeroWeight
  refine Finset.sum_le_sum_of_subset_of_nonneg ?_ (fun _ _ _ => by positivity)
  intro ρ hρ
  exact realAxisNontrivialZeros_finite.mem_toFinset.mpr (hu ρ hρ)

/-- Trivial direction: a full `|Im|` counting bound bounds `N(n)`. -/
theorem positiveZeroCountingBound_of_nontrivial {C : ℝ} {d : ℕ}
    (h : NontrivialZeroCountingBound C d) : PositiveZeroCountingBound C d := by
  intro n
  rw [zeroCountingFunction_cast]
  refine h n _ ?_
  intro ρ hρ
  have hρ' := (nontrivialZerosImBounded_finite (n : ℝ)).mem_toFinset.mp hρ
  exact ⟨hρ'.1, by rw [abs_of_pos hρ'.2.1]; exact hρ'.2.2⟩

/-- **Bridge.** A polynomial bound on the positive-imaginary counting function `N(n)`
yields the `|Im|`-based weighted counting bound of Week 02, same degree. -/
theorem nontrivialZeroCountingBound_of_positive {C : ℝ} {d : ℕ}
    (h : PositiveZeroCountingBound C d) :
    NontrivialZeroCountingBound (2 * C + realAxisZeroWeight) d := by
  classical
  intro n u hu
  set w : ℂ → ℝ := fun ρ => (zeroMultiplicity ρ : ℝ) with hw
  set X : ℝ := ((n : ℝ) + 1) ^ d
  have hX : 1 ≤ X := one_le_pow₀ (by linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)])
  set uP := u.filter (fun ρ => 0 < ρ.im)
  set uR := u.filter (fun ρ => ¬ 0 < ρ.im)
  set uN := uR.filter (fun ρ => ρ.im < 0)
  set u0 := uR.filter (fun ρ => ¬ ρ.im < 0)
  have hsplit : ∑ ρ ∈ u, w ρ = ∑ ρ ∈ uP, w ρ + (∑ ρ ∈ uN, w ρ + ∑ ρ ∈ u0, w ρ) := by
    rw [Finset.sum_filter_add_sum_filter_not, Finset.sum_filter_add_sum_filter_not]
  have hP : ∑ ρ ∈ uP, w ρ ≤ C * X := by
    refine (sum_le_zeroCountingFunction_of_pos n uP ?_).trans (h n)
    intro ρ hρ
    obtain ⟨hρu, hpos⟩ := Finset.mem_filter.mp hρ
    obtain ⟨hz, habs⟩ := hu ρ hρu
    exact ⟨hz, hpos, (le_abs_self _).trans habs⟩
  have hN : ∑ ρ ∈ uN, w ρ ≤ C * X := by
    refine (sum_le_zeroCountingFunction_of_neg n uN ?_).trans (h n)
    intro ρ hρ
    obtain ⟨hρR, hneg⟩ := Finset.mem_filter.mp hρ
    obtain ⟨hz, habs⟩ := hu ρ (Finset.mem_filter.mp hρR).1
    exact ⟨hz, hneg, (neg_le_abs _).trans habs⟩
  have h0 : ∑ ρ ∈ u0, w ρ ≤ realAxisZeroWeight := by
    refine sum_le_realAxisZeroWeight u0 ?_
    intro ρ hρ
    obtain ⟨hρR, hnneg⟩ := Finset.mem_filter.mp hρ
    obtain ⟨hρu, hnpos⟩ := Finset.mem_filter.mp hρR
    exact ⟨(hu ρ hρu).1, le_antisymm (not_lt.mp hnpos) (not_lt.mp hnneg)⟩
  have h0X : realAxisZeroWeight ≤ realAxisZeroWeight * X :=
    le_mul_of_one_le_right realAxisZeroWeight_nonneg hX
  change ∑ ρ ∈ u, w ρ ≤ (2 * C + realAxisZeroWeight) * X
  rw [hsplit]
  nlinarith

/-! ## Riemann–von Mangoldt as an explicit hypothesis -/

/-- **Classical statement, not proved here.** Riemann–von Mangoldt:
`N(T) = (T/2π) log(T/2π) − T/2π + O(log T)` for `T ≥ 2`, with `N` the multiplicity-weighted
count of `0 < Im ρ ≤ T`. (Titchmarsh, *Theory of the Riemann zeta-function*, Thm 9.4;
Davenport, *Multiplicative Number Theory*, Ch. 15.) This is a `Prop`, never an axiom. -/
def RiemannVonMangoldtStatement : Prop :=
  ∃ C : ℝ, ∀ T : ℝ, 2 ≤ T →
    |(zeroCountingFunction T : ℝ) -
        (T / (2 * Real.pi) * Real.log (T / (2 * Real.pi)) - T / (2 * Real.pi))| ≤
      C * Real.log T

/-- Elementary half of the translation: the RvM main term is `≤ T^2 + |C| T`. -/
lemma zeroCountingFunction_le_of_rvm {C T : ℝ} (hT : 2 ≤ T)
    (h : |(zeroCountingFunction T : ℝ) -
        (T / (2 * Real.pi) * Real.log (T / (2 * Real.pi)) - T / (2 * Real.pi))| ≤
      C * Real.log T) :
    (zeroCountingFunction T : ℝ) ≤ T ^ 2 + |C| * T := by
  have hT0 : 0 < T := by linarith
  have hπ : (1 : ℝ) ≤ 2 * Real.pi := by linarith [Real.two_le_pi]
  set x : ℝ := T / (2 * Real.pi)
  have hx0 : 0 < x := by positivity
  have hxT : x ≤ T := div_le_self hT0.le hπ
  have hlogx : Real.log x ≤ x := (Real.log_le_sub_one_of_pos hx0).trans (by linarith)
  have hmain : x * Real.log x ≤ T ^ 2 := by
    calc x * Real.log x ≤ x * x := mul_le_mul_of_nonneg_left hlogx hx0.le
      _ ≤ T * T := mul_le_mul hxT hxT hx0.le hT0.le
      _ = T ^ 2 := by ring
  have hlogT0 : 0 ≤ Real.log T := Real.log_nonneg (by linarith)
  have hlogT : Real.log T ≤ T := (Real.log_le_sub_one_of_pos hT0).trans (by linarith)
  have hClog : C * Real.log T ≤ |C| * T :=
    (mul_le_mul_of_nonneg_right (le_abs_self C) hlogT0).trans
      (mul_le_mul_of_nonneg_left hlogT (abs_nonneg C))
  have hup := (abs_le.mp h).2
  linarith

/-- **Conditional translation.** Riemann–von Mangoldt implies a degree-2 positive
counting bound with explicit constant `4(1 + |C|)`. -/
theorem positiveZeroCountingBound_of_riemannVonMangoldt (h : RiemannVonMangoldtStatement) :
    ∃ K : ℝ, 0 ≤ K ∧ PositiveZeroCountingBound K 2 := by
  obtain ⟨C, hC⟩ := h
  refine ⟨4 * (1 + |C|), by positivity, ?_⟩
  intro n
  have hC0 := abs_nonneg C
  have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  by_cases hn : (2 : ℝ) ≤ n
  · have hb := zeroCountingFunction_le_of_rvm hn (hC n hn)
    nlinarith
  · have hmono : (zeroCountingFunction (n : ℝ) : ℝ) ≤ zeroCountingFunction (2 : ℝ) := by
      exact_mod_cast zeroCountingFunction_mono (by linarith)
    have hb := zeroCountingFunction_le_of_rvm le_rfl (hC 2 le_rfl)
    have h1 : (1 : ℝ) ≤ ((n : ℝ) + 1) ^ 2 := one_le_pow₀ (by linarith)
    nlinarith

/-- **Conditional theorem.** Riemann–von Mangoldt (hypothesis) implies the Week-02
`|Im|` counting bound with degree `2`. -/
theorem nontrivialZeroCountingBound_of_riemannVonMangoldt
    (h : RiemannVonMangoldtStatement) :
    ∃ C : ℝ, 0 ≤ C ∧ NontrivialZeroCountingBound C 2 := by
  obtain ⟨K, hK, hpos⟩ := positiveZeroCountingBound_of_riemannVonMangoldt h
  exact ⟨2 * K + realAxisZeroWeight, by linarith [realAxisZeroWeight_nonneg],
    nontrivialZeroCountingBound_of_positive hpos⟩

/-- **Conditional theorem.** Riemann–von Mangoldt (hypothesis) implies absolute
convergence of the multiplicity-weighted pairing sum for every Weil test function. -/
theorem nontrivialZeroSum_weightedAbsConv_of_riemannVonMangoldt
    (h : RiemannVonMangoldtStatement) (g : WeilTestFunction) :
    ZeroSumWeightedAbsConv (testMellin g) nontrivialZeroSet zeroMultiplicity := by
  obtain ⟨C, hC, hcount⟩ := nontrivialZeroCountingBound_of_riemannVonMangoldt h
  exact nontrivialZeroSum_weightedAbsConv_of_countingBound g hC hcount

end ATNP
