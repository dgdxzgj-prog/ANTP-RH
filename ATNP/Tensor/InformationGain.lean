module

public import ATNP.Tensor.ArithmeticTensorModel

@[expose] public section

/-!
# The information gain ΔI (Month 07 · Week 03)

Everything is finite-dimensional. No infinite tensor product, no limit, no `ζ`, no Euler factors.

**Fixed definition (new this week).** A network state is a density matrix `ρ` on `⨂_o ℂ^{σ_o}`,
indexed by a finite set `ι` of output sites with finite local types `σ_o`. The single-site marginal
is the partial trace `ρ_o = Tr_{≠ o} ρ` (`siteMarg`, via `Equiv.piSplitAt`), and

`ΔI(ρ) = ∑_o S(ρ_o) − S(ρ)` (`multiInfo`),   `e = ΔI / |O|` (`gainRate`),

with `S` the Month 06 von Neumann entropy. Only entropies enter: no relative entropy
`D(ρ ‖ ⨂_o ρ_o)` is defined or used, and no matrix logarithm. The Week 02 vector-level quotient
maps `r_{a ← b}` and their conjugation `ρ ↦ R ρ R†` are not used here; they are not quantum
channels (the conjugation is not trace preserving).

Results:

1. `sum_negMulLog_le_of_gibbs` (classical Gibbs inequality) and
   `sum_negMulLog_le_doublyStochastic` (doubly stochastic mixing, via concavity of `negMulLog`).
2. `entropy_le_sum_negMulLog_diag`: in any orthonormal basis (columns of a unitary `U`) the
   Shannon entropy of the diagonal of `U† ρ U` bounds `S(ρ)` from above.
3. `siteMarg_conj_prodUnitary`: `Tr_{≠ o}(U† ρ U) = V_o† ρ_o V_o` for `U = ⨂_i V_i`.
4. `multiInfo_nonneg`: **`ΔI ≥ 0`** (subadditivity), proved by choosing `V_o` to diagonalise
   `ρ_o` and applying 2. and the Gibbs inequality against `∏_o λ_o(x_o)`.
5. `multiInfo_pureState_prodVec`: product states have `ΔI = 0`; `multiInfo_ghzVec`: the GHZ vector
   with all `a_i > 1` and at least two sites has `ΔI = |O| log 2`; `gainRate_ghzVec_primeMod`: in
   the main model (`n ≥ 3`) the gain rate is `log 2`, independent of `m = n#`.

The dimension bounds and the obstruction are in `ATNP.Tensor.InformationLowerBound`.
-/

namespace ATNP

open Matrix Finset Real
open scoped ComplexOrder

/-- Classical Gibbs inequality. -/
theorem sum_negMulLog_le_of_gibbs {X : Type*} [Fintype X] (d r : X → ℝ) (hd : ∀ x, 0 ≤ d x)
    (hr : ∀ x, 0 ≤ r x) (hd1 : ∑ x, d x = 1) (hr1 : ∑ x, r x ≤ 1)
    (hsupp : ∀ x, 0 < d x → 0 < r x) :
    ∑ x, negMulLog (d x) ≤ ∑ x, -(d x * log (r x)) := by
  have key : ∀ x, negMulLog (d x) + d x * log (r x) ≤ r x - d x := by
    intro x
    rcases (hd x).eq_or_lt with h0 | hpos
    · rw [← h0]; simp [hr x]
    · have hrx := hsupp x hpos
      have h1 : log (r x / d x) ≤ r x / d x - 1 := log_le_sub_one_of_pos (div_pos hrx hpos)
      rw [log_div hrx.ne' hpos.ne'] at h1
      have h2 : d x * (log (r x) - log (d x)) ≤ d x * (r x / d x - 1) :=
        mul_le_mul_of_nonneg_left h1 hpos.le
      have h3 : d x * (r x / d x - 1) = r x - d x := by field_simp
      rw [h3, mul_sub] at h2
      rw [negMulLog]
      linarith
  have hsum := Finset.sum_le_sum fun x (_ : x ∈ Finset.univ) => key x
  rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, hd1] at hsum
  have : ∑ x, -(d x * log (r x)) = -∑ x, d x * log (r x) := by rw [Finset.sum_neg_distrib]
  rw [this]
  linarith

/-- Doubly stochastic mixing does not decrease `∑ η`. -/
theorem sum_negMulLog_le_doublyStochastic {n k : Type*} [Fintype n] [Fintype k]
    (P : k → n → ℝ) (lam : n → ℝ) (hP : ∀ j i, 0 ≤ P j i) (hrow : ∀ j, ∑ i, P j i = 1)
    (hcol : ∀ i, ∑ j, P j i = 1) (hlam : ∀ i, 0 ≤ lam i) :
    ∑ i, negMulLog (lam i) ≤ ∑ j, negMulLog (∑ i, P j i * lam i) := by
  have hj : ∀ j, ∑ i, P j i * negMulLog (lam i) ≤ negMulLog (∑ i, P j i * lam i) := by
    intro j
    have := concaveOn_negMulLog.le_map_sum (t := Finset.univ) (w := P j) (p := lam)
      (fun i _ => hP j i) (hrow j) (fun i _ => Set.mem_Ici.2 (hlam i))
    simpa [smul_eq_mul] using this
  calc ∑ i, negMulLog (lam i) = ∑ i, (∑ j, P j i) * negMulLog (lam i) := by simp [hcol]
    _ = ∑ j, ∑ i, P j i * negMulLog (lam i) := by
        simp only [Finset.sum_mul]; exact Finset.sum_comm
    _ ≤ _ := Finset.sum_le_sum fun j _ => hj j

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- The eigenvalues of a density matrix sum to `1`. -/
theorem IsDensityMatrix.sum_eigenvalues {ρ : Matrix n n ℂ} (h : IsDensityMatrix ρ) :
    ∑ i, h.isHermitian.eigenvalues i = 1 := by
  have hc := h.isHermitian.trace_eq_sum_eigenvalues
  rw [h.trace_eq] at hc
  have : ((∑ i, h.isHermitian.eigenvalues i : ℝ) : ℂ) = 1 := by push_cast; exact hc.symm
  exact_mod_cast this


/-- Rows of a unitary have unit norm. -/
theorem sum_normSq_row {W : Matrix n n ℂ} (hW : W ∈ unitaryGroup n ℂ) (k : n) :
    ∑ i, Complex.normSq (W k i) = 1 := by
  have h := congrFun (congrFun (Matrix.mem_unitaryGroup_iff.1 hW) k) k
  rw [Matrix.mul_apply, Matrix.one_apply_eq] at h
  have h2 := congrArg Complex.re h
  simpa [Matrix.star_apply, Complex.mul_conj, Complex.normSq_apply] using h2

/-- Columns of a unitary have unit norm. -/
theorem sum_normSq_col {W : Matrix n n ℂ} (hW : W ∈ unitaryGroup n ℂ) (i : n) :
    ∑ k, Complex.normSq (W k i) = 1 := by
  have h := congrFun (congrFun (Matrix.mem_unitaryGroup_iff'.1 hW) i) i
  rw [Matrix.mul_apply, Matrix.one_apply_eq] at h
  have h2 := congrArg Complex.re h
  simpa [Matrix.star_apply, Complex.mul_conj, Complex.normSq_apply, mul_comm] using h2

/-- Diagonal of `U† ρ U` in terms of the spectrum: `∑_i |(U† V)_{ki}|² λ_i`. -/
theorem diag_conj_hermitian {ρ : Matrix n n ℂ} (hρ : ρ.IsHermitian) (U : Matrix n n ℂ) (k : n) :
    (star U * ρ * U) k k = ∑ i, (Complex.normSq ((star U * (hρ.eigenvectorUnitary : Matrix n n ℂ))
      k i) : ℂ) * (hρ.eigenvalues i : ℂ) := by
  set V := (hρ.eigenvectorUnitary : Matrix n n ℂ)
  set D := diagonal (Complex.ofReal ∘ hρ.eigenvalues) with hD
  have hspec : ρ = V * D * star V := by
    have := hρ.spectral_theorem
    simpa [Unitary.conjStarAlgAut_apply] using this
  set W := star U * V
  have : star U * ρ * U = W * D * star W := by
    rw [show W * D * star W = star U * (V * D * star V) * U by
      simp only [W, star_mul, star_star, Matrix.mul_assoc], ← hspec]
  rw [this, Matrix.mul_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [mul_diagonal, Matrix.star_apply, ← Complex.mul_conj]
  simp only [Complex.star_def, Function.comp_apply]
  ring

/-- **Schur concavity**: in any orthonormal basis (columns of a unitary `U`) the Shannon entropy
of the diagonal is at least the von Neumann entropy. -/
theorem entropy_le_sum_negMulLog_diag {ρ : Matrix n n ℂ} (h : IsDensityMatrix ρ)
    {U : Matrix n n ℂ} (hU : U ∈ unitaryGroup n ℂ) :
    entropy h.isHermitian ≤ ∑ k, negMulLog ((star U * ρ * U) k k).re := by
  set V := (h.isHermitian.eigenvectorUnitary : Matrix n n ℂ)
  have hW : star U * V ∈ unitaryGroup n ℂ :=
    Submonoid.mul_mem _ (Unitary.star_mem hU) h.isHermitian.eigenvectorUnitary.property
  have hd : ∀ k, ((star U * ρ * U) k k).re =
      ∑ i, Complex.normSq ((star U * V) k i) * h.isHermitian.eigenvalues i := by
    intro k
    rw [diag_conj_hermitian h.isHermitian]
    simp [Complex.re_sum]
    rfl
  simp only [hd]
  exact sum_negMulLog_le_doublyStochastic _ _ (fun _ _ => Complex.normSq_nonneg _)
    (sum_normSq_row hW) (sum_normSq_col hW) (fun i => h.posSemidef.eigenvalues_nonneg i)


/-! ### Partial trace and Kronecker conjugation -/

section Kron

open scoped Kronecker

variable {m k : Type*} [Fintype m] [Fintype k] [DecidableEq k]

omit [Fintype n] [DecidableEq n] in
/-- Entries of a triple product. -/
theorem conj_apply' {a b : Type*} [Fintype a] [Fintype b] (M : Matrix n a ℂ) (Y : Matrix a b ℂ)
    (N : Matrix b n ℂ) (x y : n) : (M * Y * N) x y = ∑ p, ∑ q, M x p * Y p q * N q y := by
  simp only [Matrix.mul_apply, Finset.sum_mul]
  exact Finset.sum_comm

/-- `Tr_k ((A ⊗ B)† Y (A ⊗ B)) = A† (Tr_k Y) A` for unitary `B`. -/
theorem ptrace_conj_kronecker (A : Matrix m m ℂ) {B : Matrix k k ℂ} (hB : B ∈ unitaryGroup k ℂ)
    (Y : Matrix (m × k) (m × k) ℂ) :
    ptrace (star (A ⊗ₖ B) * Y * (A ⊗ₖ B)) = star A * ptrace Y * A := by
  have hBB : ∀ u v : k, ∑ w, star (B u w) * B v w = if u = v then 1 else 0 := by
    intro u v
    have h := congrFun (congrFun (Matrix.mem_unitaryGroup_iff.1 hB) v) u
    rw [Matrix.mul_apply, Matrix.one_apply] at h
    simp only [Matrix.star_apply] at h
    rw [show (∑ w, star (B u w) * B v w) = ∑ w, B v w * star (B u w) from
      Finset.sum_congr rfl fun _ _ => mul_comm _ _, h]
    by_cases huv : u = v
    · simp [huv]
    · simp [huv, Ne.symm huv]
  ext s t
  rw [ptrace_apply]
  simp_rw [conj_apply']
  calc ∑ w, ∑ p, ∑ q, star (A ⊗ₖ B) (s, w) p * Y p q * (A ⊗ₖ B) q (t, w)
      = ∑ p, ∑ q, ∑ w, star (A ⊗ₖ B) (s, w) p * Y p q * (A ⊗ₖ B) q (t, w) := by
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun _ _ => Finset.sum_comm
    _ = ∑ p, ∑ q, star (A p.1 s) * Y p q * A q.1 t * (if p.2 = q.2 then 1 else 0) := by
        refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ => ?_
        rw [← hBB, Finset.mul_sum]
        refine Finset.sum_congr rfl fun w _ => ?_
        simp only [Matrix.star_apply, kroneckerMap_apply, star_mul']
        ring
    _ = ∑ a, ∑ b, star A s a * (∑ u, Y (a, u) (b, u)) * A b t := by
        simp only [Fintype.sum_prod_type, Matrix.star_apply]
        refine Finset.sum_congr rfl fun a _ => ?_
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun b _ => ?_
        rw [Finset.mul_sum, Finset.sum_mul]
        refine Finset.sum_congr rfl fun u _ => ?_
        rw [Finset.sum_eq_single u]
        · simp
        · intro v _ hv
          simp [Ne.symm hv]
        · simp
    _ = ∑ p, ∑ q, star A s p * ptrace Y p q * A q t := by
        simp only [ptrace_apply]

end Kron

/-! ### Single-site marginals and product unitaries -/

section Sites

open scoped Kronecker

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {σ : ι → Type*} [∀ i, Fintype (σ i)]
  [∀ i, DecidableEq (σ i)]

/-- Split off site `o`: `∏_j σ_j ≃ σ_o × ∏_{j ≠ o} σ_j` (Mathlib `Equiv.piSplitAt`). -/
abbrev siteSplit (o : ι) : (∀ i, σ i) ≃ σ o × (∀ j : {j // j ≠ o}, σ j) := Equiv.piSplitAt o σ

omit [Fintype ι] [∀ i, Fintype (σ i)] [∀ i, DecidableEq (σ i)] in
/-- The `o`-entry of `(siteSplit o).symm (s, w)` is `s`. -/
theorem siteSplit_symm_self (o : ι) (p : σ o × (∀ j : {j // j ≠ o}, σ j)) :
    (siteSplit o).symm p o = p.1 := by
  simp [siteSplit, Equiv.piSplitAt]

omit [Fintype ι] [∀ i, Fintype (σ i)] [∀ i, DecidableEq (σ i)] in
/-- The `j`-entry (`j ≠ o`) of `(siteSplit o).symm (s, w)` is `w j`. -/
theorem siteSplit_symm_ne (o : ι) (p : σ o × (∀ j : {j // j ≠ o}, σ j)) (j : {j // j ≠ o}) :
    (siteSplit o).symm p j = p.2 j := by
  simp [siteSplit, Equiv.piSplitAt, j.property]

/-- The single-site marginal `ρ_o = Tr_{≠ o} ρ`. -/
def siteMarg (o : ι) (ρ : Matrix (∀ i, σ i) (∀ i, σ i) ℂ) : Matrix (σ o) (σ o) ℂ :=
  ptrace (reindex (siteSplit o) (siteSplit o) ρ)

omit [∀ i, DecidableEq (σ i)] in
/-- Entries of the single-site marginal. -/
theorem siteMarg_apply (o : ι) (ρ : Matrix (∀ i, σ i) (∀ i, σ i) ℂ) (s t : σ o) :
    siteMarg o ρ s t = ∑ w, ρ ((siteSplit o).symm (s, w)) ((siteSplit o).symm (t, w)) := by
  simp [siteMarg, ptrace_apply]

omit [∀ i, DecidableEq (σ i)] in
/-- Single-site marginals of density matrices are density matrices. -/
theorem IsDensityMatrix.siteMarg (o : ι) {ρ : Matrix (∀ i, σ i) (∀ i, σ i) ℂ}
    (h : IsDensityMatrix ρ) : IsDensityMatrix (ATNP.siteMarg o ρ) := by
  refine IsDensityMatrix.ptrace ⟨h.1.submatrix _, ?_⟩
  rw [← h.2]
  simp only [trace, Matrix.diag, reindex_apply, submatrix_apply]
  exact Equiv.sum_comp _ fun j => ρ j j

/-- The product unitary `⊗_i V_i`. -/
def prodUnitary (V : ∀ i, Matrix (σ i) (σ i) ℂ) : Matrix (∀ i, σ i) (∀ i, σ i) ℂ :=
  fun x y => ∏ i, V i (x i) (y i)

/-- A tensor product of unitaries is unitary. -/
theorem prodUnitary_mem {V : ∀ i, Matrix (σ i) (σ i) ℂ} (hV : ∀ i, V i ∈ unitaryGroup (σ i) ℂ) :
    prodUnitary V ∈ unitaryGroup (∀ i, σ i) ℂ := by
  rw [Matrix.mem_unitaryGroup_iff']
  ext x y
  rw [Matrix.mul_apply, Matrix.one_apply]
  have hi : ∀ i, ∑ t, star (V i t (x i)) * V i t (y i) = if x i = y i then 1 else 0 := by
    intro i
    have := congrFun (congrFun (Matrix.mem_unitaryGroup_iff'.1 (hV i)) (x i)) (y i)
    rw [Matrix.mul_apply, Matrix.one_apply] at this
    simpa [Matrix.star_apply] using this
  calc ∑ z, star (prodUnitary V) x z * prodUnitary V z y
      = ∑ z : ∀ i, σ i, ∏ i, star (V i (z i) (x i)) * V i (z i) (y i) := by
        refine Finset.sum_congr rfl fun z _ => ?_
        simp only [Matrix.star_apply, prodUnitary, Finset.prod_mul_distrib]
        rw [Complex.star_def, map_prod]
    _ = ∏ i, ∑ t, star (V i t (x i)) * V i t (y i) :=
        (Fintype.prod_sum fun i t => star (V i t (x i)) * V i t (y i)).symm
    _ = ∏ i, if x i = y i then (1 : ℂ) else 0 := by simp only [hi]
    _ = if x = y then 1 else 0 := by
        rw [Finset.prod_boole]
        simp only [Finset.mem_univ, true_implies, funext_iff]

omit [∀ i, Fintype (σ i)] [∀ i, DecidableEq (σ i)] in
/-- Splitting off site `o`: `⨂_i V_i = V_o ⊗ ⨂_{j ≠ o} V_j`. -/
theorem reindex_prodUnitary (o : ι) (V : ∀ i, Matrix (σ i) (σ i) ℂ) :
    reindex (siteSplit o) (siteSplit o) (prodUnitary V) =
      V o ⊗ₖ prodUnitary (fun j : {j // j ≠ o} => V j) := by
  ext p q
  simp only [reindex_apply, submatrix_apply, kroneckerMap_apply, prodUnitary]
  rw [Fintype.prod_eq_mul_prod_subtype_ne _ o, siteSplit_symm_self, siteSplit_symm_self]
  congr 1
  refine Finset.prod_congr rfl fun j _ => ?_
  rw [siteSplit_symm_ne, siteSplit_symm_ne]

/-- **Marginal of a product-basis conjugation**: `Tr_{≠o}(U† ρ U) = V_o† ρ_o V_o`. -/
theorem siteMarg_conj_prodUnitary {V : ∀ i, Matrix (σ i) (σ i) ℂ}
    (hV : ∀ i, V i ∈ unitaryGroup (σ i) ℂ) (o : ι) (ρ : Matrix (∀ i, σ i) (∀ i, σ i) ℂ) :
    siteMarg o (star (prodUnitary V) * ρ * prodUnitary V) = star (V o) * siteMarg o ρ * V o := by
  have hW : prodUnitary (fun j : {j // j ≠ o} => V j) ∈ unitaryGroup _ ℂ :=
    prodUnitary_mem fun j => hV j
  have hre : reindex (siteSplit o) (siteSplit o) (star (prodUnitary V) * ρ * prodUnitary V) =
      star (reindex (siteSplit o) (siteSplit o) (prodUnitary V)) *
        reindex (siteSplit o) (siteSplit o) ρ *
          reindex (siteSplit o) (siteSplit o) (prodUnitary V) := by
    simp only [reindex_apply, submatrix_mul_equiv, star_eq_conjTranspose, conjTranspose_submatrix]
  rw [siteMarg, hre, reindex_prodUnitary, ptrace_conj_kronecker _ hW]
  rfl

end Sites

/-! ### Multi-information ΔI -/

section Info

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {σ : ι → Type*} [∀ i, Fintype (σ i)]
  [∀ i, DecidableEq (σ i)]

/-- The eigenvector unitary diagonalises a Hermitian matrix: `V† ρ V = diag λ`. -/
theorem star_eigenvectorUnitary_conj {ρ : Matrix n n ℂ} (hρ : ρ.IsHermitian) :
    star (hρ.eigenvectorUnitary : Matrix n n ℂ) * ρ * (hρ.eigenvectorUnitary : Matrix n n ℂ) =
      diagonal (Complex.ofReal ∘ hρ.eigenvalues) := by
  set V := (hρ.eigenvectorUnitary : Matrix n n ℂ)
  have hspec : ρ = V * diagonal (Complex.ofReal ∘ hρ.eigenvalues) * star V := by
    simpa [Unitary.conjStarAlgAut_apply] using hρ.spectral_theorem
  have hVV : star V * V = 1 := Matrix.mem_unitaryGroup_iff'.1 hρ.eigenvectorUnitary.property
  conv_lhs => rw [hspec]
  simp only [← Matrix.mul_assoc, hVV, Matrix.one_mul]
  rw [Matrix.mul_assoc, hVV, Matrix.mul_one]

/-- Real part of the diagonal of `U† ρ U` for a density matrix `ρ`. -/
theorem re_diag_conj {ρ : Matrix n n ℂ} (h : IsDensityMatrix ρ) (U : Matrix n n ℂ) (k : n) :
    ((star U * ρ * U) k k).re = ∑ i, Complex.normSq ((star U *
      (h.isHermitian.eigenvectorUnitary : Matrix n n ℂ)) k i) * h.isHermitian.eigenvalues i := by
  rw [diag_conj_hermitian h.isHermitian]
  simp [Complex.re_sum]

/-- The diagonal of `U† ρ U` (`U` unitary) sums to `1`. -/
theorem sum_re_diag_conj {ρ : Matrix n n ℂ} (h : IsDensityMatrix ρ) {U : Matrix n n ℂ}
    (hU : U ∈ unitaryGroup n ℂ) : ∑ k, ((star U * ρ * U) k k).re = 1 := by
  have ht : trace (star U * ρ * U) = 1 := by
    rw [Matrix.trace_mul_comm, ← Matrix.mul_assoc, Matrix.mem_unitaryGroup_iff.1 hU,
      Matrix.one_mul, h.trace_eq]
  have := congrArg Complex.re ht
  simpa [trace, Complex.re_sum] using this

/-- **Multi-information** `ΔI(ρ) = ∑_o S(ρ_o) − S(ρ)` (entropies only; no relative entropy). -/
noncomputable def multiInfo {ρ : Matrix (∀ i, σ i) (∀ i, σ i) ℂ} (h : IsDensityMatrix ρ) : ℝ :=
  ∑ o, entropy (h.siteMarg o).isHermitian - entropy h.isHermitian

/-- **Subadditivity**: `ΔI(ρ) ≥ 0`. -/
theorem multiInfo_nonneg {ρ : Matrix (∀ i, σ i) (∀ i, σ i) ℂ} (h : IsDensityMatrix ρ) :
    0 ≤ multiInfo h := by
  set V : ∀ o, Matrix (σ o) (σ o) ℂ :=
    fun o => ((h.siteMarg o).isHermitian.eigenvectorUnitary : Matrix (σ o) (σ o) ℂ) with hVdef
  set lam : ∀ o, σ o → ℝ := fun o => (h.siteMarg o).isHermitian.eigenvalues with hlam
  have hV : ∀ o, V o ∈ unitaryGroup (σ o) ℂ :=
    fun o => (h.siteMarg o).isHermitian.eigenvectorUnitary.property
  set U := prodUnitary V
  have hU : U ∈ unitaryGroup _ ℂ := prodUnitary_mem hV
  set d : (∀ i, σ i) → ℝ := fun x => ((star U * ρ * U) x x).re with hd
  have hd0 : ∀ x, 0 ≤ d x := fun x => by
    simp only [hd, re_diag_conj h]
    exact Finset.sum_nonneg fun i _ =>
      mul_nonneg (Complex.normSq_nonneg _) (h.posSemidef.eigenvalues_nonneg i)
  have hd1 : ∑ x, d x = 1 := sum_re_diag_conj h hU
  have hlam0 : ∀ o s, 0 ≤ lam o s := fun o s => (h.siteMarg o).posSemidef.eigenvalues_nonneg s
  have hmarg : ∀ o s, ∑ w, d ((siteSplit o).symm (s, w)) = lam o s := by
    intro o s
    have h1 := congrFun (congrFun (siteMarg_conj_prodUnitary hV o ρ) s) s
    rw [star_eigenvectorUnitary_conj, siteMarg_apply] at h1
    have h2 := congrArg Complex.re h1
    simpa [hd, Complex.re_sum, diagonal_apply_eq] using h2
  have hle : ∀ x o, d x ≤ lam o (x o) := by
    intro x o
    rw [← hmarg]
    have hx : (siteSplit o).symm ((x o), ((siteSplit o) x).2) = x := by
      rw [show (x o, ((siteSplit o) x).2) = (siteSplit o) x from rfl, Equiv.symm_apply_apply]
    calc d x = d ((siteSplit o).symm ((x o), ((siteSplit o) x).2)) := by rw [hx]
      _ ≤ _ := Finset.single_le_sum (f := fun w => d ((siteSplit o).symm (x o, w)))
          (fun w _ => hd0 _) (Finset.mem_univ _)
  set r : (∀ i, σ i) → ℝ := fun x => ∏ o, lam o (x o) with hr
  have hr0 : ∀ x, 0 ≤ r x := fun x => Finset.prod_nonneg fun o _ => hlam0 o (x o)
  have hr1 : ∑ x, r x = 1 := by
    simp only [hr]
    rw [← Fintype.prod_sum]
    exact Finset.prod_eq_one fun o _ => (h.siteMarg o).sum_eigenvalues
  have hsupp : ∀ x, 0 < d x → 0 < r x := fun x hx =>
    Finset.prod_pos fun o _ => hx.trans_le (hle x o)
  have hgibbs := sum_negMulLog_le_of_gibbs d r hd0 hr0 hd1 hr1.le hsupp
  have hterm : ∀ x, -(d x * log (r x)) = ∑ o, -(d x * log (lam o (x o))) := by
    intro x
    rcases (hd0 x).eq_or_lt with h0 | hpos
    · simp [← h0]
    · rw [hr, log_prod fun o _ => (hpos.trans_le (hle x o)).ne', Finset.mul_sum,
        ← Finset.sum_neg_distrib]
  have hsite : ∀ o, ∑ x, -(d x * log (lam o (x o))) = entropy (h.siteMarg o).isHermitian := by
    intro o
    rw [← Equiv.sum_comp (siteSplit o).symm, Fintype.sum_prod_type]
    unfold entropy
    refine Finset.sum_congr rfl fun s _ => ?_
    simp only [siteSplit_symm_self]
    rw [Finset.sum_neg_distrib, ← Finset.sum_mul, hmarg, negMulLog, neg_mul]
  have hS := entropy_le_sum_negMulLog_diag h hU
  have : ∑ x, -(d x * log (r x)) = ∑ o, entropy (h.siteMarg o).isHermitian := by
    simp only [hterm]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun o _ => hsite o
  unfold multiInfo
  linarith

omit [Fintype n] [DecidableEq n] in
/-- The entropy depends only on the matrix. -/
theorem entropy_congr [Fintype n] [DecidableEq n] {A B : Matrix n n ℂ} (hA : A.IsHermitian)
    (hB : B.IsHermitian) (hAB : A = B) : entropy hA = entropy hB := by
  subst hAB; rfl

omit [∀ i, DecidableEq (σ i)] in
/-- The single-site marginal of a normalised product vector is the pure state of its factor. -/
theorem siteMarg_pureState_prodVec {φ : ∀ i, σ i → ℂ} (hφ : ∀ i, star (φ i) ⬝ᵥ φ i = 1)
    (o : ι) : siteMarg o (pureState (prodVec φ)) = pureState (φ o) := by
  set ψ := prodVec (fun j : {j // j ≠ o} => φ j)
  have split : ∀ s w, prodVec φ ((siteSplit o).symm (s, w)) = φ o s * ψ w := by
    intro s w
    simp only [prodVec, ψ]
    rw [Fintype.prod_eq_mul_prod_subtype_ne _ o, siteSplit_symm_self]
    congr 1
    exact Finset.prod_congr rfl fun j _ => by rw [siteSplit_symm_ne]
  have hrest : star ψ ⬝ᵥ ψ = 1 := dotProduct_prodVec_self fun j => hφ j
  ext s t
  rw [siteMarg_apply]
  simp only [pureState, vecMulVec_apply, Pi.star_apply, split, star_mul]
  calc ∑ w, φ o s * ψ w * (star (ψ w) * star (φ o t))
      = φ o s * star (φ o t) * (star ψ ⬝ᵥ ψ) := by
        rw [dotProduct, Finset.mul_sum]
        exact Finset.sum_congr rfl fun w _ => by simp only [Pi.star_apply]; ring
    _ = φ o s * star (φ o t) := by rw [hrest, mul_one]

/-- **Product states carry no multi-information**: `ΔI = 0`. -/
theorem multiInfo_pureState_prodVec {φ : ∀ i, σ i → ℂ} (hφ : ∀ i, star (φ i) ⬝ᵥ φ i = 1)
    (h : IsDensityMatrix (pureState (prodVec φ))) : multiInfo h = 0 := by
  have hS : entropy h.isHermitian = 0 := entropy_pureState (dotProduct_prodVec_self hφ)
  have hm : ∀ o, entropy (h.siteMarg o).isHermitian = 0 := fun o =>
    (entropy_congr _ _ (siteMarg_pureState_prodVec hφ o)).trans (entropy_pureState (hφ o))
  simp [multiInfo, hS, hm]

/-- The gain rate `e = ΔI / |O|`. -/
noncomputable def gainRate {ρ : Matrix (∀ i, σ i) (∀ i, σ i) ℂ} (h : IsDensityMatrix ρ) : ℝ :=
  multiInfo h / Fintype.card ι

end Info

section GHZ

variable {ι : Type*} [Fintype ι] [DecidableEq ι] (a : ι → ℕ) [∀ i, NeZero (a i)]

omit [∀ i, NeZero (a i)] in
/-- The GHZ vector after splitting off site `o`. -/
theorem ghzVec_split (o : ι) (s : ZMod (a o)) (w : ∀ j : {j // j ≠ o}, ZMod (a j)) :
    ghzVec a ((siteSplit o).symm (s, w)) =
      if (s = 0 ∧ w = 0) ∨ (s = 1 ∧ w = 1) then invSqrtTwo else 0 := by
  simp only [ghzVec]
  congr 1
  apply propext
  rw [Equiv.symm_apply_eq, Equiv.symm_apply_eq]
  change (s, w) = (0, 0) ∨ (s, w) = (1, 1) ↔ _
  simp only [Prod.mk.injEq]

/-- The single-site marginal of the GHZ vector is `(|0⟩⟨0| + |1⟩⟨1|)/2`. -/
theorem siteMarg_pureState_ghzVec (o : ι) (hrest : (0 : ∀ j : {j // j ≠ o}, ZMod (a j)) ≠ 1)
    (hs : (0 : ZMod (a o)) ≠ 1) :
    siteMarg o (pureState (ghzVec a)) =
      diagonal fun s => (((if s = 0 ∨ s = 1 then 1 / 2 else 0 : ℝ)) : ℂ) := by
  have h2 : invSqrtTwo * (starRingEnd ℂ) invSqrtTwo = 1 / 2 := by
    rw [mul_comm, ← Complex.star_def]
    exact star_invSqrtTwo_mul_self
  have hentry : ∀ s t, siteMarg o (pureState (ghzVec a)) s t =
      1 / 2 * ((if s = 0 ∧ t = 0 then 1 else 0) + (if s = 1 ∧ t = 1 then 1 else 0)) := by
    intro s t
    rw [siteMarg_apply, Finset.sum_eq_add (0 : ∀ j : {j // j ≠ o}, ZMod (a j)) 1 hrest]
    · simp only [pureState, vecMulVec_apply, Pi.star_apply, ghzVec_split, hrest, hrest.symm,
        and_false, or_false, false_or, and_true]
      split_ifs <;> simp_all
    · intro x _ hx
      simp [pureState, vecMulVec_apply, ghzVec_split, hx.1, hx.2]
    · simp
    · simp
  ext s t
  rw [hentry, diagonal_apply]
  by_cases hst : s = t
  · subst hst
    by_cases hs0 : s = 0
    · subst hs0
      simp [hs]
    · by_cases hs1 : s = 1
      · subst hs1
        simp [hs.symm]
      · simp [hs0, hs1]
  · have h1 : ¬ (s = 0 ∧ t = 0) := fun h => hst (h.1.trans h.2.symm)
    have h2 : ¬ (s = 1 ∧ t = 1) := fun h => hst (h.1.trans h.2.symm)
    simp [h1, h2, hst]

/-- Each single-site GHZ marginal has entropy `log 2`. -/
theorem entropy_siteMarg_ghzVec (o : ι) (hrest : (0 : ∀ j : {j // j ≠ o}, ZMod (a j)) ≠ 1)
    (hs : (0 : ZMod (a o)) ≠ 1) (hρ : (siteMarg o (pureState (ghzVec a))).IsHermitian) :
    entropy hρ = Real.log 2 := by
  revert hρ
  rw [siteMarg_pureState_ghzVec a o hrest hs]
  intro hρ
  rw [entropy_diagonal, Finset.sum_eq_add (0 : ZMod (a o)) 1 hs]
  · simp only [true_or, or_true, ite_true]
    rw [Real.negMulLog, one_div, Real.log_inv]
    ring
  · intro x _ hx
    simp [hx.1, hx.2]
  · simp
  · simp

/-- **GHZ multi-information**: with every `a_i > 1` and at least two sites, `ΔI = |O| log 2`. -/
theorem multiInfo_ghzVec (ha : ∀ i, 1 < a i) (hcard : 1 < Fintype.card ι)
    (h : IsDensityMatrix (pureState (ghzVec a))) :
    multiInfo h = Fintype.card ι * Real.log 2 := by
  obtain ⟨i₀⟩ : Nonempty ι := Fintype.card_pos_iff.1 (by omega)
  have hS : entropy h.isHermitian = 0 :=
    entropy_pureState (dotProduct_ghzVec a (pi_zero_ne_one i₀ (zmod_zero_ne_one (ha i₀))))
  have hm : ∀ o, entropy (h.siteMarg o).isHermitian = Real.log 2 := by
    intro o
    obtain ⟨j, hj⟩ := Fintype.exists_ne_of_one_lt_card hcard o
    exact entropy_siteMarg_ghzVec a o
      (pi_zero_ne_one (β := fun j : {j // j ≠ o} => ZMod (a j)) ⟨j, hj⟩
        (zmod_zero_ne_one (ha j))) (zmod_zero_ne_one (ha o)) _
  simp [multiInfo, hS, hm]

/-- **GHZ gain rate** `e = log 2`. -/
theorem gainRate_ghzVec (ha : ∀ i, 1 < a i) (hcard : 1 < Fintype.card ι)
    (h : IsDensityMatrix (pureState (ghzVec a))) : gainRate h = Real.log 2 := by
  have : (Fintype.card ι : ℝ) ≠ 0 := by
    have : 0 < Fintype.card ι := by omega
    positivity
  rw [gainRate, multiInfo_ghzVec a ha hcard h]
  field_simp

end GHZ

/-- **Main model, GHZ**: for `n ≥ 3` the gain rate is `log 2`, independent of `m = n#`. -/
theorem gainRate_ghzVec_primeMod {n : ℕ} (hn : 3 ≤ n)
    (h : IsDensityMatrix (pureState (ghzVec (primeMod n)))) : gainRate h = Real.log 2 :=
  gainRate_ghzVec (primeMod n) primeMod_one_lt
    (Fintype.one_lt_card_iff.2 ⟨⟨2, two_mem_primesLE hn⟩, ⟨3, three_mem_primesLE hn⟩, by simp⟩) h

end ATNP
