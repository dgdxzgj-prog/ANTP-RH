module

public import ATNP.Physics.ArithmeticHamiltonian
public import ATNP.Physics.BostConnesDynamics
public import ATNP.Tensor.DensityMatrix

@[expose] public section

/-!
# Finite truncations of the Bost–Connes KMS state (Month 06 · Week 04)

Connects the Month 05 finite Gibbs data (`ArithmeticHamiltonian`: `partitionFn`, `gibbsWeight`,
`gibbsState`) with the Week 02 state `kmsState` (`BostConnesDynamics`). No new large theory: the
truncation is the finite sum over `n ≤ N`; `ζ` is not used (`Z(β) = ∑_{n ≥ 1} n^{-β}` is the
Week 02 series `bcPartition`).

1. **Truncated state.** `truncWeight β N n = n^{-β}/Z_N(β)` for `n ≤ N`, else `0`;
   `truncState β N a = ∑_n truncWeight β N n ⟨ε_n, a ε_n⟩` is a continuous linear functional on
   `B(ℓ²(ℕ+))` (any real `β`), a state for `N ≥ 1` (`truncState_one`,
   `truncState_star_mul_self_nonneg`) and `σ_t`-invariant (`truncState_bcEvol`).
2. **Finite ↔ infinite dictionary.** `compress N a` is the `N × N` matrix of `P_N a P_N` in
   `ε_1, …, ε_N`; `gibbsState β (compress N a) = truncState β N a` (`gibbsState_compress`, the
   Month 05 finite Gibbs state). `gibbsDensity β N = diag(p_j)`, `p_j = (j+1)^{-β}/Z_N`, is a
   density matrix (`isDensityMatrix_gibbsDensity`), `ω_N(a) = tr(ρ_N P_N a P_N)`
   (`truncState_eq_trace`) and `S(ρ_N) = β ∑ p_j log(j+1) + log Z_N` (`entropy_gibbsDensity`).
3. **Truncation error.** For `β > 1`, `N ≥ 1`:
   `‖ω_N - ω_β‖ ≤ 2 (1 - Z_N(β)/Z(β))` in operator norm (`norm_truncState_sub_kmsState_le`;
   pointwise `norm_truncState_sub_kmsState_apply_le`), `Z_N(β) → Z(β)`
   (`tendsto_partitionFn_bcPartition`), hence the bound tends to `0` (`tendsto_truncError`) and
   `ω_N(a) → ω_β(a)` (`tendsto_truncState_apply`). Convergence needs `β > 1`.
4. **Truncations are not KMS.** `not_kms_truncState`: for every `β` and `N ≥ 1`,
   `ω_N(μ_{N+1} μ_{N+1}^*) = 0 ≠ (N+1)^{-β} ω_N(μ_{N+1}^* μ_{N+1})`.

**Boundary.** `S(ρ_N)` is the entropy of a finite-dimensional density matrix; it is **not**
an entropy of `ω_β`, and no limit `N → ∞` of `S(ρ_N)` is proved or asserted. The finite states
`ω_N` are not KMS states (item 4); only their limit is the Week 02 KMS state. Nothing here
concerns `ζ`, its zeros, or the spectrum of `H` beyond the Week 02/03 statements.
-/

noncomputable section
namespace ATNP

open Matrix Filter Topology
open scoped ComplexOrder InnerProductSpace


/-- A finitely supported sum over `{n ≤ N}` in `ℕ+` is a sum over `j < N`, `n = j + 1`. -/
theorem tsum_ite_le {E : Type*} [AddCommMonoid E] [TopologicalSpace E] [T2Space E]
    (f : ℕ+ → E) (N : ℕ) :
    ∑' n : ℕ+, (if (n : ℕ) ≤ N then f n else 0) = ∑ j ∈ Finset.range N, f j.succPNat := by
  rw [tsum_eq_sum (s := (Finset.range N).map ⟨Nat.succPNat, Nat.succPNat_injective⟩)]
  · rw [Finset.sum_map]
    refine Finset.sum_congr rfl fun j hj => ?_
    rw [Finset.mem_range] at hj
    split_ifs with h
    · rfl
    · exfalso; apply h; simp only [Function.Embedding.coeFn_mk, Nat.succPNat_coe]; omega
  · intro n hn
    rw [ite_eq_right_iff]
    intro hle
    exfalso
    apply hn
    simp only [Finset.mem_map, Finset.mem_range, Function.Embedding.coeFn_mk]
    exact ⟨n.natPred, by have := n.pos; rw [PNat.natPred]; omega, by simp⟩

theorem partitionFn_eq_tsum (β : ℝ) (N : ℕ) :
    partitionFn β N = ∑' n : ℕ+, (if (n : ℕ) ≤ N then ((n : ℕ) : ℝ) ^ (-β) else 0) := by
  rw [tsum_ite_le, partitionFn]
  simp [Nat.succPNat_coe]

/-- Truncated weights `n^{-β} / Z_N(β)` for `n ≤ N`, `0` otherwise
(`Z_N` = Month 05 `partitionFn`). -/
def truncWeight (β : ℝ) (N : ℕ) (n : ℕ+) : ℝ :=
  if (n : ℕ) ≤ N then ((n : ℕ) : ℝ) ^ (-β) / partitionFn β N else 0

theorem truncWeight_nonneg (β : ℝ) (N : ℕ) (n : ℕ+) : 0 ≤ truncWeight β N n := by
  unfold truncWeight
  split_ifs
  · exact div_nonneg (by positivity) (Finset.sum_nonneg fun _ _ => by positivity)
  · exact le_rfl

theorem summable_truncWeight (β : ℝ) (N : ℕ) : Summable (truncWeight β N) := by
  refine summable_of_ne_finset_zero
    (s := (Finset.range N).map ⟨Nat.succPNat, Nat.succPNat_injective⟩)
    fun n hn => ?_
  unfold truncWeight
  rw [ite_eq_right_iff]
  intro hle
  exfalso
  apply hn
  simp only [Finset.mem_map, Finset.mem_range, Function.Embedding.coeFn_mk]
  exact ⟨n.natPred, by have := n.pos; rw [PNat.natPred]; omega, by simp⟩

theorem tsum_truncWeight (β : ℝ) {N : ℕ} (hN : 0 < N) : ∑' n, truncWeight β N n = 1 := by
  have : truncWeight β N = fun n : ℕ+ =>
      (if (n : ℕ) ≤ N then ((n : ℕ) : ℝ) ^ (-β) else 0) / partitionFn β N := by
    funext n; unfold truncWeight; split_ifs <;> simp
  rw [this, tsum_div_const, ← partitionFn_eq_tsum, div_self (partitionFn_pos β hN).ne']


theorem summable_truncState (β : ℝ) (N : ℕ) (a : L2PNat →L[ℂ] L2PNat) :
    Summable fun n => (truncWeight β N n : ℂ) * a (bcBasis n) n :=
  Summable.of_norm_bounded ((summable_truncWeight β N).mul_right ‖a‖) fun n => by
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (truncWeight_nonneg β N n)]
    exact mul_le_mul_of_nonneg_left (norm_diag_le a n) (truncWeight_nonneg β N n)

/-- The **truncated Gibbs state** `ω_N(a) = Z_N(β)^{-1} ∑_{n ≤ N} n^{-β} ⟨ε_n, a ε_n⟩`. -/
def truncState (β : ℝ) (N : ℕ) : (L2PNat →L[ℂ] L2PNat) →L[ℂ] ℂ :=
  LinearMap.mkContinuous
    { toFun a := ∑' n, (truncWeight β N n : ℂ) * a (bcBasis n) n
      map_add' a b := by
        rw [← (summable_truncState β N a).tsum_add (summable_truncState β N b)]
        refine tsum_congr fun n => ?_
        rw [add_apply, add_apply, mul_add]
      map_smul' c a := by
        rw [RingHom.id_apply, smul_eq_mul, ← tsum_mul_left]
        refine tsum_congr fun n => ?_
        rw [smul_apply, smul_apply, smul_eq_mul]; ring }
    (∑' n, truncWeight β N n) (fun a => by
      change ‖∑' n, (truncWeight β N n : ℂ) * a (bcBasis n) n‖ ≤ (∑' n, truncWeight β N n) * ‖a‖
      refine tsum_of_norm_bounded ((summable_truncWeight β N).hasSum.mul_right ‖a‖) (fun n => ?_)
      rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (truncWeight_nonneg β N n)]
      exact mul_le_mul_of_nonneg_left (norm_diag_le a n) (truncWeight_nonneg β N n))

theorem truncState_apply (β : ℝ) (N : ℕ) (a : L2PNat →L[ℂ] L2PNat) :
    truncState β N a = ∑' n, (truncWeight β N n : ℂ) * a (bcBasis n) n := rfl

theorem truncState_one (β : ℝ) {N : ℕ} (hN : 0 < N) : truncState β N 1 = 1 := by
  rw [truncState_apply]
  simp only [one_apply_eq_self, bcBasis_apply_self, mul_one]
  rw [← Complex.ofReal_tsum, tsum_truncWeight β hN, Complex.ofReal_one]

theorem truncState_star_mul_self_nonneg (β : ℝ) (N : ℕ) (a : L2PNat →L[ℂ] L2PNat) :
    0 ≤ truncState β N (star a * a) := by
  have h : ∀ n, (truncWeight β N n : ℂ) * (star a * a) (bcBasis n) n =
      ((truncWeight β N n * ‖a (bcBasis n)‖ ^ 2 : ℝ) : ℂ) := fun n => by
    rw [diag_eq_inner, mul_apply_eq_comp, ContinuousLinearMap.star_eq_adjoint,
      ContinuousLinearMap.adjoint_inner_right, inner_self_eq_norm_sq_to_K]
    push_cast; rfl
  rw [truncState_apply, tsum_congr h, ← Complex.ofReal_tsum]
  exact Complex.zero_le_real.mpr
    (tsum_nonneg fun n => mul_nonneg (truncWeight_nonneg β N n) (by positivity))

/-- The diagonal matrix elements are `σ_t`-invariant. -/
theorem bcEvol_diag (t : ℝ) (a : L2PNat →L[ℂ] L2PNat) (n : ℕ+) :
    bcEvol t a (bcBasis n) n = a (bcBasis n) n := by
  rw [bcEvol_apply, mul_apply_eq_comp, mul_apply_eq_comp, star_bcU_basis, map_smul, bcU_apply,
    smul_apply, smul_eq_mul]
  linear_combination (a (bcBasis n) n) * phase_mul_phase_neg t n

theorem truncState_bcEvol (β : ℝ) (N : ℕ) (t : ℝ) (a : L2PNat →L[ℂ] L2PNat) :
    truncState β N (bcEvol t a) = truncState β N a := by
  simp only [truncState_apply, bcEvol_diag]

/-- `ω_N` as a finite sum over `j < N` (`n = j + 1`). -/
theorem truncState_eq_sum (β : ℝ) (N : ℕ) (a : L2PNat →L[ℂ] L2PNat) :
    truncState β N a = ∑ j ∈ Finset.range N,
      ((((j : ℝ) + 1) ^ (-β) / partitionFn β N : ℝ) : ℂ) * a (bcBasis j.succPNat) j.succPNat := by
  have : (fun n => (truncWeight β N n : ℂ) * a (bcBasis n) n) = fun n : ℕ+ =>
      if (n : ℕ) ≤ N then ((((n : ℕ) : ℝ) ^ (-β) / partitionFn β N : ℝ) : ℂ) * a (bcBasis n) n
      else 0 := by
    funext n; unfold truncWeight; split_ifs <;> simp
  rw [truncState_apply, this, tsum_ite_le]
  simp [Nat.succPNat_coe]

/-- The compression `P_N a P_N` as an `N × N` matrix in the basis `ε_1, …, ε_N`. -/
def compress (N : ℕ) (a : L2PNat →L[ℂ] L2PNat) : Matrix (Fin N) (Fin N) ℂ :=
  of fun j k => a (bcBasis (k : ℕ).succPNat) (j : ℕ).succPNat

/-- `ω_N(a)` is the Month 05 finite Gibbs state of the compression of `a`. -/
theorem gibbsState_compress (β : ℝ) (N : ℕ) (a : L2PNat →L[ℂ] L2PNat) :
    gibbsState β (compress N a) = truncState β N a := by
  rw [truncState_eq_sum, gibbsState, Finset.sum_div,
    ← Fin.sum_univ_eq_sum_range (fun j => ((((j : ℝ) + 1) ^ (-β) / partitionFn β N : ℝ) : ℂ) *
      a (bcBasis j.succPNat) j.succPNat)]
  refine Finset.sum_congr rfl fun j _ => ?_
  simp only [compress, of_apply, gibbsWeight]
  push_cast; ring

/-- The **Gibbs density matrix** `ρ_N = e^{-β H_N} / Z_N`, `H_N = diag(log 1, …, log N)`. -/
def gibbsDensity (β : ℝ) (N : ℕ) : Matrix (Fin N) (Fin N) ℂ :=
  diagonal fun j => ((gibbsWeight β j / partitionFn β N : ℝ) : ℂ)

theorem isDensityMatrix_gibbsDensity (β : ℝ) {N : ℕ} (hN : 0 < N) :
    IsDensityMatrix (gibbsDensity β N) := by
  refine ⟨PosSemidef.diagonal fun j => ?_, ?_⟩
  · exact Complex.zero_le_real.mpr
      (div_nonneg (gibbsWeight_pos β j).le (partitionFn_pos β hN).le)
  · rw [gibbsDensity, trace_diagonal, ← Complex.ofReal_sum, ← Finset.sum_div]
    have := trace_gibbsWeight (N := N) β
    rw [trace_diagonal] at this
    rw [this, div_self (partitionFn_pos β hN).ne', Complex.ofReal_one]

theorem truncState_eq_trace (β : ℝ) (N : ℕ) (a : L2PNat →L[ℂ] L2PNat) :
    truncState β N a = trace (gibbsDensity β N * compress N a) := by
  rw [← gibbsState_compress, gibbsState, Finset.sum_div]
  simp only [trace, diag, gibbsDensity, diagonal_mul]
  refine Finset.sum_congr rfl fun j _ => ?_
  push_cast; ring

/-- `S(ρ_N) = β ∑_j p_j log(j+1) + log Z_N`, `p_j = (j+1)^{-β}/Z_N`. -/
theorem entropy_gibbsDensity (β : ℝ) {N : ℕ} (hN : 0 < N) :
    entropy (isDensityMatrix_gibbsDensity β hN).isHermitian =
      β * ∑ j : Fin N, gibbsWeight β j / partitionFn β N * Real.log ((j : ℝ) + 1) +
        Real.log (partitionFn β N) := by
  have hZ := partitionFn_pos β hN
  refine (entropy_diagonal (fun j => gibbsWeight β j / partitionFn β N) _).trans ?_
  have hs : ∑ j : Fin N, gibbsWeight β j / partitionFn β N = 1 := by
    have := trace_gibbsWeight (N := N) β
    rw [trace_diagonal] at this
    rw [← Finset.sum_div, this, div_self hZ.ne']
  have hj : ∀ j : Fin N, Real.negMulLog (gibbsWeight β j / partitionFn β N) =
      β * (gibbsWeight β j / partitionFn β N * Real.log ((j : ℝ) + 1)) +
        gibbsWeight β j / partitionFn β N * Real.log (partitionFn β N) := fun j => by
    rw [Real.negMulLog, Real.log_div (gibbsWeight_pos β j).ne' hZ.ne', gibbsWeight,
      Real.log_rpow (by positivity)]
    ring
  rw [Finset.sum_congr rfl fun j _ => hj j, Finset.sum_add_distrib, ← Finset.mul_sum,
    ← Finset.sum_mul, hs, one_mul]

/-! ### Truncation error -/

theorem tsum_ite_le_bcWeight (β : ℝ) (N : ℕ) :
    ∑' n : ℕ+, (if (n : ℕ) ≤ N then bcWeight β n else 0) = partitionFn β N / bcPartition β := by
  have : (fun n : ℕ+ => if (n : ℕ) ≤ N then bcWeight β n else 0) = fun n : ℕ+ =>
      (if (n : ℕ) ≤ N then ((n : ℕ) : ℝ) ^ (-β) else 0) / bcPartition β := by
    funext n; unfold bcWeight; split_ifs <;> simp
  rw [this, tsum_div_const, ← partitionFn_eq_tsum]

theorem partitionFn_le_bcPartition {β : ℝ} (hβ : 1 < β) (N : ℕ) :
    partitionFn β N ≤ bcPartition β := by
  have h1 : partitionFn β N / bcPartition β ≤ 1 := by
    rw [← tsum_ite_le_bcWeight, ← tsum_bcWeight hβ]
    refine Summable.tsum_le_tsum (fun n => ?_) ?_ (summable_bcWeight hβ)
    · split_ifs
      · exact le_rfl
      · exact bcWeight_nonneg β n
    · exact (summable_bcWeight hβ).of_nonneg_of_le
        (fun n => by split_ifs; exacts [bcWeight_nonneg β n, le_rfl])
        (fun n => by split_ifs; exacts [le_rfl, bcWeight_nonneg β n])
  rwa [div_le_one (bcPartition_pos hβ)] at h1

theorem summable_ite_bcWeight {β : ℝ} (hβ : 1 < β) (P : ℕ+ → Prop) [DecidablePred P] :
    Summable fun n => if P n then bcWeight β n else 0 :=
  (summable_bcWeight hβ).of_nonneg_of_le
    (fun n => by split_ifs; exacts [bcWeight_nonneg β n, le_rfl])
    (fun n => by split_ifs; exacts [le_rfl, bcWeight_nonneg β n])

/-- The tail mass `∑_{n > N} n^{-β}/Z(β) = 1 - Z_N(β)/Z(β)`. -/
theorem tsum_tail_bcWeight {β : ℝ} (hβ : 1 < β) (N : ℕ) :
    ∑' n : ℕ+, (if N < (n : ℕ) then bcWeight β n else 0) =
      1 - partitionFn β N / bcPartition β := by
  have h : ∀ n : ℕ+, bcWeight β n = (if (n : ℕ) ≤ N then bcWeight β n else 0) +
      (if N < (n : ℕ) then bcWeight β n else 0) := fun n => by
    split_ifs with h1 h2 <;> first | omega | simp
  rw [← tsum_bcWeight hβ, tsum_congr h,
    (summable_ite_bcWeight hβ _).tsum_add (summable_ite_bcWeight hβ _), tsum_ite_le_bcWeight]
  ring

theorem abs_truncWeight_sub_bcWeight {β : ℝ} (hβ : 1 < β) {N : ℕ} (hN : 0 < N) (n : ℕ+) :
    |truncWeight β N n - bcWeight β n| =
      (truncWeight β N n - bcWeight β n) + 2 * (if N < (n : ℕ) then bcWeight β n else 0) := by
  unfold truncWeight
  split_ifs with h1 h2 h2
  · omega
  · rw [abs_of_nonneg, mul_zero, add_zero]
    rw [sub_nonneg, bcWeight]
    exact div_le_div_of_nonneg_left (by positivity) (partitionFn_pos β hN)
      (partitionFn_le_bcPartition hβ N)
  · rw [zero_sub, abs_neg, abs_of_nonneg (bcWeight_nonneg β n)]; ring
  · omega

theorem tsum_abs_truncWeight_sub_bcWeight {β : ℝ} (hβ : 1 < β) {N : ℕ} (hN : 0 < N) :
    ∑' n, |truncWeight β N n - bcWeight β n| = 2 * (1 - partitionFn β N / bcPartition β) := by
  rw [tsum_congr (abs_truncWeight_sub_bcWeight hβ hN),
    ((summable_truncWeight β N).sub (summable_bcWeight hβ)).tsum_add
      ((summable_ite_bcWeight hβ _).mul_left 2),
    (summable_truncWeight β N).tsum_sub (summable_bcWeight hβ), tsum_mul_left,
    tsum_truncWeight β hN, tsum_bcWeight hβ, tsum_tail_bcWeight hβ]
  ring

/-- **Truncation error.** `|ω_N(a) - ω_β(a)| ≤ 2 (1 - Z_N(β)/Z(β)) ‖a‖`. -/
theorem norm_truncState_sub_kmsState_apply_le {β : ℝ} (hβ : 1 < β) {N : ℕ} (hN : 0 < N)
    (a : L2PNat →L[ℂ] L2PNat) :
    ‖truncState β N a - kmsState hβ a‖ ≤
      2 * (1 - partitionFn β N / bcPartition β) * ‖a‖ := by
  rw [truncState_apply, kmsState_apply,
    ← (summable_truncState β N a).tsum_sub (summable_kms hβ a),
    ← tsum_abs_truncWeight_sub_bcWeight hβ hN]
  refine tsum_of_norm_bounded
    (((summable_truncWeight β N).sub (summable_bcWeight hβ)).abs.hasSum.mul_right ‖a‖)
    (fun n => ?_)
  rw [← sub_mul, ← Complex.ofReal_sub, norm_mul, Complex.norm_real, Real.norm_eq_abs]
  exact mul_le_mul_of_nonneg_left (norm_diag_le a n) (abs_nonneg _)

theorem norm_truncState_sub_kmsState_le {β : ℝ} (hβ : 1 < β) {N : ℕ} (hN : 0 < N) :
    ‖truncState β N - kmsState hβ‖ ≤ 2 * (1 - partitionFn β N / bcPartition β) := by
  refine ContinuousLinearMap.opNorm_le_bound _ ?_ fun a =>
    norm_truncState_sub_kmsState_apply_le hβ hN a
  have := (div_le_one (bcPartition_pos hβ)).mpr (partitionFn_le_bcPartition hβ N)
  linarith

/-- `Z_N(β) → Z(β)` (with `Z(β) = ∑_{n ≥ 1} n^{-β}`; no `ζ` involved). -/
theorem tendsto_partitionFn_bcPartition {β : ℝ} (hβ : 1 < β) :
    Tendsto (partitionFn β) atTop (𝓝 (bcPartition β)) := by
  have hs : Summable fun j : ℕ => (((j + 1 : ℕ) : ℝ)) ^ (-β) :=
    (summable_nat_add_iff 1).mpr (Real.summable_nat_rpow.mpr (by linarith))
  have h : bcPartition β = ∑' j : ℕ, (((j + 1 : ℕ) : ℝ)) ^ (-β) :=
    tsum_pnat_eq_tsum_succ (f := fun n : ℕ => ((n : ℝ)) ^ (-β))
  have h2 := hs.hasSum.tendsto_sum_nat
  rw [← h] at h2
  refine h2.congr fun N => ?_
  simp [partitionFn]

/-- The error bound `2 (1 - Z_N(β)/Z(β))` tends to `0`. -/
theorem tendsto_truncError {β : ℝ} (hβ : 1 < β) :
    Tendsto (fun N => 2 * (1 - partitionFn β N / bcPartition β)) atTop (𝓝 0) := by
  have := ((tendsto_partitionFn_bcPartition hβ).div_const (bcPartition β)).const_sub 1
    |>.const_mul 2
  rwa [div_self (bcPartition_pos hβ).ne', sub_self, mul_zero] at this

/-- **Convergence.** `ω_N(a) → ω_β(a)` for every `a`, uniformly on bounded sets with the rate of
`norm_truncState_sub_kmsState_le` and `tendsto_truncError`. -/
theorem tendsto_truncState_apply {β : ℝ} (hβ : 1 < β) (a : L2PNat →L[ℂ] L2PNat) :
    Tendsto (fun N => truncState β N a) atTop (𝓝 (kmsState hβ a)) := by
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have hlim := (tendsto_truncError hβ).mul_const ‖a‖
  rw [zero_mul] at hlim
  exact squeeze_zero' (Eventually.of_forall fun N => norm_nonneg _)
    ((eventually_gt_atTop 0).mono fun N hN => norm_truncState_sub_kmsState_apply_le hβ hN a) hlim

/-! ### Truncations are not KMS -/

theorem truncState_bcIso_mul_adjoint (β : ℝ) (N : ℕ) :
    truncState β N (bcIso N.succPNat * (bcIso N.succPNat).adjoint) = 0 := by
  rw [truncState_apply]
  refine (tsum_congr fun n => ?_).trans tsum_zero
  unfold truncWeight
  split_ifs with h
  · have hn : ¬ N.succPNat ∣ n := fun hd => by
      have := Nat.le_of_dvd n.pos (PNat.dvd_iff.mp hd)
      rw [Nat.succPNat_coe] at this
      omega
    rw [mul_apply_eq_comp, bcIsoAdj_basis_of_not_dvd hn, map_zero]
    simp
  · simp

/-- **The truncated states are not KMS.** For every `β` and `N ≥ 1`, `ω_N` violates the KMS
relation `ω(μ_m B) = m^{-β} ω(B μ_m)` at `m = N+1`, `B = μ_m^*`: the left side is `0`, the right
side `(N+1)^{-β} ≠ 0`. -/
theorem not_kms_truncState (β : ℝ) {N : ℕ} (hN : 0 < N) :
    truncState β N (bcIso N.succPNat * (bcIso N.succPNat).adjoint) ≠
      ((((N.succPNat : ℕ) : ℝ) ^ (-β) : ℝ) : ℂ) *
        truncState β N ((bcIso N.succPNat).adjoint * bcIso N.succPNat) := by
  rw [truncState_bcIso_mul_adjoint, adjoint_bcIso_mul_bcIso, truncState_one β hN, mul_one]
  exact_mod_cast (Real.rpow_pos_of_pos (by positivity) _).ne

end ATNP
