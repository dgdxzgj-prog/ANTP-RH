module

public import ATNP.Tensor.TensorMultiplicity
public import Mathlib.LinearAlgebra.Matrix.Kronecker

@[expose] public section

/-!
# Kronecker products, direct sums and minor divisibility (Month 09 · Week 04, main line A)

Tensor layer. Imports only `ATNP.Tensor.TensorMultiplicity` (reviewed, unmodified) and Mathlib.
No `ATNP.NumberTheory.*`, no `ζ`, no Frobenius, no Dwork coefficients, no external code.

* **Ranks over a field.** Rank factorisation `A = C * R` (`exists_rank_factorization`);
  the rank of a Kronecker product is the product of the ranks (`rank_kronecker`); the rank of a
  block-diagonal matrix is the sum (`rank_fromBlocks_zero`). Columns outside an injective
  reindexing that are zero do not change the rank (`rank_eq_rank_submatrix_of_zero`).
* **Tensor products and direct sums.** For integer tensors `T ⊗ S` (`iTensorProd`) and `T ⊕ S`
  (`iTensorSum`), each of the three flattening ranks over any field is multiplicative,
  resp. additive (`flatRank₁_castT_iTensorProd`, …, `flatRank₃_castT_iTensorSum`). This settles
  the flattening part of P37; the Strassen spectral part is not touched.
* **Reduction mod `p`.** `T ⊗ S` drops rank mod `p` iff both factors have positive `ℚ`-rank and
  one of them drops (`flatRank₁_iTensorProd_drop_iff`, `minorDvd_iflat₁_iTensorProd_iff`); a
  rank-zero factor masks every drop (`flatRank₁_iTensorProd_not_drop_of_rank_zero`). The
  deficiency is `(r - s) r' + s (r' - s')` (`flatRank₁_iTensorProd_deficiency`). `T ⊕ S` drops
  iff a summand drops, with no positivity condition (`flatRank₁_iTensorSum_drop_iff`).
* **Minor weights of Kronecker products.** Product-type minors are exact:
  `det ((M ⊗ N)_{(f,f'),(g,g')}) = det (M_fg) ^ s * det (N_f'g') ^ r`
  (`det_kronecker_submatrix`). This gives an upper bound for the weight
  (`MinorDvd.dvd_of_kronecker`), a lower bound on product-type minors
  (`dvd_det_kronecker_submatrix`), entry level additivity (`MinorDvd.kronecker_one`) and a
  level-one lower bound at every size (`MinorDvd.kronecker_left`). The naive formula
  `w^{(rs)}(M ⊗ N) = s w^{(r)}(M) + r w^{(s)}(N)` is false
  (`minorDvd_two_diag`, `not_minorDvd_two_diag_kronecker_one`). Unimodular equivalence preserves
  minor divisibility (`minorDvd_mul_mul_iff`).

Nothing here is a Strassen spectral point, an asymptotic statement, or an entropy. No claim
about `ζ`, zeros, Weil positivity or RH.
-/

namespace ATNP

open Matrix
open scoped Kronecker

variable {m n m' n' : Type*}

theorem exists_rank_factorization {K : Type*} [Field K] [Finite m] [Finite n]
    (A : Matrix m n K) :
    ∃ (C : Matrix m (Fin A.rank) K) (R : Matrix (Fin A.rank) n K), A = C * R := by
  have := Fintype.ofFinite n
  obtain ⟨f, hf⟩ := exists_linearIndependent_rows A le_rfl
  set R := A.submatrix f id
  have hle : Submodule.span K (Set.range R.row) ≤ Submodule.span K (Set.range A.row) :=
    Submodule.span_mono (by rintro _ ⟨i, rfl⟩; exact ⟨f i, rfl⟩)
  have heq : Submodule.span K (Set.range R.row) = Submodule.span K (Set.range A.row) := by
    refine Submodule.eq_of_le_of_finrank_eq hle ?_
    rw [A.finrank_span_range_row, finrank_span_eq_card hf, Fintype.card_fin]
  have hmem : ∀ i, ∃ c : Fin A.rank → K, ∑ j, c j • R.row j = A.row i := fun i =>
    (Submodule.mem_span_range_iff_exists_fun K).mp (heq ▸ Submodule.subset_span ⟨i, rfl⟩)
  choose c hc using hmem
  refine ⟨Matrix.of c, R, ?_⟩
  ext i k
  have := congrFun (hc i) k
  simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Matrix.row] at this
  simp [Matrix.mul_apply, ← this]

theorem rank_kronecker {K : Type*} [Field K] [Finite m] [Finite n] [Finite m'] [Finite n']
    (A : Matrix m n K) (B : Matrix m' n' K) : (A ⊗ₖ B).rank = A.rank * B.rank := by
  classical
  have := Fintype.ofFinite n
  have := Fintype.ofFinite n'
  refine le_antisymm ?_ ?_
  · obtain ⟨C, R, hA⟩ := exists_rank_factorization A
    obtain ⟨C', R', hB⟩ := exists_rank_factorization B
    calc (A ⊗ₖ B).rank = ((C ⊗ₖ C') * (R ⊗ₖ R')).rank := by
          rw [← mul_kronecker_mul, ← hA, ← hB]
      _ ≤ (C ⊗ₖ C').rank := rank_mul_le_left _ _
      _ ≤ Fintype.card (Fin A.rank × Fin B.rank) := rank_le_card_width _
      _ = A.rank * B.rank := by simp
  · obtain ⟨f, g, hfg⟩ := (le_rank_iff_exists_det_ne_zero A A.rank).mp le_rfl
    obtain ⟨f', g', hfg'⟩ := (le_rank_iff_exists_det_ne_zero B B.rank).mp le_rfl
    have hdet : (A.submatrix f g ⊗ₖ B.submatrix f' g').det ≠ 0 := by
      rw [det_kronecker]
      exact mul_ne_zero (pow_ne_zero _ hfg) (pow_ne_zero _ hfg')
    have hu : IsUnit (A.submatrix f g ⊗ₖ B.submatrix f' g') :=
      (isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr hdet)
    have h1 := rank_of_isUnit _ hu
    rw [Fintype.card_prod, Fintype.card_fin, Fintype.card_fin] at h1
    rw [← h1, kroneckerMap_submatrix_submatrix]
    exact rank_submatrix_le _ _ _

theorem rank_fromBlocks_zero {K : Type*} [Field K] [Finite m] [Finite n] [Finite m']
    [Finite n'] (A : Matrix m n K) (D : Matrix m' n' K) :
    (fromBlocks A 0 0 D).rank = A.rank + D.rank := by
  classical
  have := Fintype.ofFinite n
  have := Fintype.ofFinite n'
  refine le_antisymm ?_ ?_
  · obtain ⟨C, R, hA⟩ := exists_rank_factorization A
    obtain ⟨C', R', hD⟩ := exists_rank_factorization D
    have hfac : fromBlocks A 0 0 D = fromBlocks C 0 0 C' * fromBlocks R 0 0 R' := by
      rw [fromBlocks_multiply, ← hA, ← hD]
      simp
    calc (fromBlocks A 0 0 D).rank = (fromBlocks C 0 0 C' * fromBlocks R 0 0 R').rank := by
          rw [hfac]
      _ ≤ (fromBlocks C 0 0 C').rank := rank_mul_le_left _ _
      _ ≤ Fintype.card (Fin A.rank ⊕ Fin D.rank) := rank_le_card_width _
      _ = A.rank + D.rank := by simp
  · obtain ⟨f, g, hfg⟩ := (le_rank_iff_exists_det_ne_zero A A.rank).mp le_rfl
    obtain ⟨f', g', hfg'⟩ := (le_rank_iff_exists_det_ne_zero D D.rank).mp le_rfl
    have hdet : (fromBlocks (A.submatrix f g) 0 0 (D.submatrix f' g')).det ≠ 0 := by
      rw [det_fromBlocks_zero₂₁]
      exact mul_ne_zero hfg hfg'
    have hu : IsUnit (fromBlocks (A.submatrix f g) 0 0 (D.submatrix f' g')) :=
      (isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr hdet)
    have h1 := rank_of_isUnit _ hu
    rw [Fintype.card_sum, Fintype.card_fin, Fintype.card_fin] at h1
    rw [← h1]
    convert rank_submatrix_le (fromBlocks A 0 0 D) (Sum.map f f') (Sum.map g g') using 2
    ext (i | i) (j | j) <;> rfl

/-- Product-type minors of a Kronecker product. -/
theorem det_kronecker_submatrix {R : Type*} [CommRing R] {r s : ℕ} (A : Matrix m n R)
    (B : Matrix m' n' R) (f : Fin r → m) (g : Fin r → n) (f' : Fin s → m') (g' : Fin s → n') :
    ((A ⊗ₖ B).submatrix (Prod.map f f' ∘ finProdFinEquiv.symm)
      (Prod.map g g' ∘ finProdFinEquiv.symm)).det =
      (A.submatrix f g).det ^ s * (B.submatrix f' g').det ^ r := by
  classical
  rw [← submatrix_submatrix, ← kroneckerMap_submatrix_submatrix,
    det_submatrix_equiv_self, det_kronecker, Fintype.card_fin, Fintype.card_fin]

theorem map_kronecker {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) (A : Matrix m n R)
    (B : Matrix m' n' R) : (A ⊗ₖ B).map φ = A.map φ ⊗ₖ B.map φ := by
  ext ⟨i, i'⟩ ⟨j, j'⟩
  simp

/-- Upper bound: a common divisor of all `(r * s)`-minors of `M ⊗ N` divides every
product-type minor `det (M_fg) ^ s * det (N_f'g') ^ r`. -/
theorem MinorDvd.dvd_of_kronecker {d : ℤ} {r s : ℕ} {M : Matrix m n ℤ} {N : Matrix m' n' ℤ}
    (h : MinorDvd d (r * s) (M ⊗ₖ N)) (f : Fin r → m) (g : Fin r → n) (f' : Fin s → m')
    (g' : Fin s → n') : d ∣ (M.submatrix f g).det ^ s * (N.submatrix f' g').det ^ r := by
  rw [← det_kronecker_submatrix]
  exact h _ _

/-- Lower bound on product-type minors. -/
theorem dvd_det_kronecker_submatrix {d e : ℤ} {r s : ℕ} {M : Matrix m n ℤ}
    {N : Matrix m' n' ℤ} (hM : MinorDvd d r M) (hN : MinorDvd e s N) (f : Fin r → m)
    (g : Fin r → n) (f' : Fin s → m') (g' : Fin s → n') :
    d ^ s * e ^ r ∣ (M.submatrix f g).det ^ s * (N.submatrix f' g').det ^ r :=
  mul_dvd_mul (pow_dvd_pow_of_dvd (hM f g) s) (pow_dvd_pow_of_dvd (hN f' g') r)

/-- Entry level (`r = 1`): entry divisibility of a factor passes to the Kronecker product. -/
theorem MinorDvd.kronecker_one {d e : ℤ} {M : Matrix m n ℤ} {N : Matrix m' n' ℤ}
    (hM : MinorDvd d 1 M) (hN : MinorDvd e 1 N) : MinorDvd (d * e) 1 (M ⊗ₖ N) := by
  intro f g
  have h1 := hM (fun i => (f i).1) (fun i => (g i).1)
  have h2 := hN (fun i => (f i).2) (fun i => (g i).2)
  simp only [det_unique, submatrix_apply] at h1 h2 ⊢
  exact mul_dvd_mul h1 h2

/-- Level-one lower bound at any size: if `p` divides every `r × r` minor of `M`, it divides
every minor of `M ⊗ N` of size `(r - 1) |m'| + 1`. -/
theorem MinorDvd.kronecker_left [Finite m] [Finite n] [Fintype m'] [Finite n'] {p : ℕ}
    [Fact p.Prime] {r : ℕ} {M : Matrix m n ℤ} (hM : MinorDvd p r M) (N : Matrix m' n' ℤ) :
    MinorDvd p ((r - 1) * Fintype.card m' + 1) (M ⊗ₖ N) := by
  rw [← rank_map_zmod_lt_iff] at hM ⊢
  rw [map_kronecker, rank_kronecker]
  have := rank_le_card_height (N.map (Int.castRingHom (ZMod p)))
  have h1 : (M.map (Int.castRingHom (ZMod p))).rank ≤ r - 1 := by omega
  have := Nat.mul_le_mul h1 this
  omega

/-- Unimodular equivalence preserves minor divisibility. -/
theorem minorDvd_mul_mul_iff [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n] {d : ℤ}
    {r : ℕ} {M : Matrix m n ℤ} {U U' : Matrix m m ℤ} {V V' : Matrix n n ℤ} (hU : U' * U = 1)
    (hV : V * V' = 1) :
    MinorDvd d r (U * M * V) ↔ MinorDvd d r M := by
  refine ⟨fun h => ?_, fun h => h.mul_mul U V⟩
  have e : U' * (U * M * V) * V' = M := by
    simp only [Matrix.mul_assoc]
    rw [hV, Matrix.mul_one, ← Matrix.mul_assoc, hU, Matrix.one_mul]
  exact e ▸ h.mul_mul U' V'

/-- **Counterexample to a product formula.** `M = diag(1, p)` has every `2 × 2` minor divisible
by `p`, but `M ⊗ I₂` has a `2 × 2` minor equal to `1`. -/
theorem minorDvd_two_diag (p : ℤ) : MinorDvd p 2 (Matrix.diagonal ![1, p]) := by
  intro f g
  rw [det_fin_two]
  simp only [submatrix_apply, diagonal_apply]
  generalize f 0 = a, f 1 = b, g 0 = c, g 1 = d
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases d <;> simp

theorem not_minorDvd_two_diag_kronecker_one {p : ℤ} (hp : ¬ p ∣ 1) :
    ¬ MinorDvd p 2 (Matrix.diagonal ![1, p] ⊗ₖ (1 : Matrix (Fin 2) (Fin 2) ℤ)) := by
  intro h
  refine hp ?_
  have := h ![(0, 0), (0, 1)] ![(0, 0), (0, 1)]
  rw [det_fin_two] at this
  simpa [det_fin_two, kronecker_apply, diagonal_apply, Matrix.one_apply] using this

/-! ## Tensor products and direct sums of integer tensors -/

variable {α β γ α' β' γ' : Type*}

/-- Tensor (Kronecker) product of integer tensors. -/
def iTensorProd (T : Tensor3 ℤ α β γ) (S : Tensor3 ℤ α' β' γ') :
    Tensor3 ℤ (α × α') (β × β') (γ × γ') :=
  fun a b c => T a.1 b.1 c.1 * S a.2 b.2 c.2

theorem iflat₁_iTensorProd (T : Tensor3 ℤ α β γ) (S : Tensor3 ℤ α' β' γ') :
    iflat₁ (iTensorProd T S) = (iflat₁ T ⊗ₖ iflat₁ S).submatrix (Equiv.refl _)
      (Equiv.prodProdProdComm β β' γ γ') := rfl

theorem iflat₂_iTensorProd (T : Tensor3 ℤ α β γ) (S : Tensor3 ℤ α' β' γ') :
    iflat₂ (iTensorProd T S) = (iflat₂ T ⊗ₖ iflat₂ S).submatrix (Equiv.refl _)
      (Equiv.prodProdProdComm γ γ' α α') := rfl

theorem iflat₃_iTensorProd (T : Tensor3 ℤ α β γ) (S : Tensor3 ℤ α' β' γ') :
    iflat₃ (iTensorProd T S) = (iflat₃ T ⊗ₖ iflat₃ S).submatrix (Equiv.refl _)
      (Equiv.prodProdProdComm α α' β β') := rfl

section Product

variable [Finite α] [Finite β] [Finite γ] [Finite α'] [Finite β'] [Finite γ']
  (K : Type*) [Field K] (T : Tensor3 ℤ α β γ) (S : Tensor3 ℤ α' β' γ')

theorem flatRank₁_castT_iTensorProd :
    flatRank₁ (castT K (iTensorProd T S)) = flatRank₁ (castT K T) * flatRank₁ (castT K S) := by
  rw [flatRank₁_castT, flatRank₁_castT, flatRank₁_castT, iflat₁_iTensorProd, ← submatrix_map,
    rank_submatrix, map_kronecker, rank_kronecker]

theorem flatRank₂_castT_iTensorProd :
    flatRank₂ (castT K (iTensorProd T S)) = flatRank₂ (castT K T) * flatRank₂ (castT K S) := by
  rw [flatRank₂_castT, flatRank₂_castT, flatRank₂_castT, iflat₂_iTensorProd, ← submatrix_map,
    rank_submatrix, map_kronecker, rank_kronecker]

theorem flatRank₃_castT_iTensorProd :
    flatRank₃ (castT K (iTensorProd T S)) = flatRank₃ (castT K T) * flatRank₃ (castT K S) := by
  rw [flatRank₃_castT, flatRank₃_castT, flatRank₃_castT, iflat₃_iTensorProd, ← submatrix_map,
    rank_submatrix, map_kronecker, rank_kronecker]

end Product

theorem nat_mul_lt_mul_iff {r r' s s' : ℕ} (hs : s ≤ r) (hs' : s' ≤ r') :
    s * s' < r * r' ↔ (0 < r ∧ 0 < r') ∧ (s < r ∨ s' < r') := by
  constructor
  · intro h
    refine ⟨⟨Nat.pos_of_ne_zero fun h0 => by simp [h0] at h,
      Nat.pos_of_ne_zero fun h0 => by simp [h0] at h⟩, ?_⟩
    by_contra hc
    push Not at hc
    have : s = r := le_antisymm hs hc.1
    have : s' = r' := le_antisymm hs' hc.2
    subst_vars
    exact lt_irrefl _ h
  · rintro ⟨⟨hr, hr'⟩, h | h⟩
    · calc s * s' ≤ s * r' := Nat.mul_le_mul_left _ hs'
        _ < r * r' := Nat.mul_lt_mul_of_pos_right h hr'
    · calc s * s' ≤ r * s' := Nat.mul_le_mul_right _ hs
        _ < r * r' := Nat.mul_lt_mul_of_pos_left h hr

section ProductDrop

variable [Finite α] [Finite β] [Finite γ] [Finite α'] [Finite β'] [Finite γ']
  (p : ℕ) [Fact p.Prime] (T : Tensor3 ℤ α β γ) (S : Tensor3 ℤ α' β' γ')

/-- **Rank drop of a tensor product.** The first flattening of `T ⊗ S` drops rank mod `p` iff
both factors have positive `ℚ`-rank and at least one of them drops. -/
theorem flatRank₁_iTensorProd_drop_iff :
    flatRank₁ (castT (ZMod p) (iTensorProd T S)) < flatRank₁ (castT ℚ (iTensorProd T S)) ↔
      (0 < flatRank₁ (castT ℚ T) ∧ 0 < flatRank₁ (castT ℚ S)) ∧
        (flatRank₁ (castT (ZMod p) T) < flatRank₁ (castT ℚ T) ∨
          flatRank₁ (castT (ZMod p) S) < flatRank₁ (castT ℚ S)) := by
  rw [flatRank₁_castT_iTensorProd, flatRank₁_castT_iTensorProd]
  exact nat_mul_lt_mul_iff (flatRank₁_castT_zmod_le p T) (flatRank₁_castT_zmod_le p S)

/-- The same statement as minor divisibility at the product rank. -/
theorem minorDvd_iflat₁_iTensorProd_iff :
    MinorDvd p (flatRank₁ (castT ℚ T) * flatRank₁ (castT ℚ S)) (iflat₁ (iTensorProd T S)) ↔
      (0 < flatRank₁ (castT ℚ T) ∧ 0 < flatRank₁ (castT ℚ S)) ∧
        (MinorDvd p (flatRank₁ (castT ℚ T)) (iflat₁ T) ∨
          MinorDvd p (flatRank₁ (castT ℚ S)) (iflat₁ S)) := by
  rw [← flatRank₁_castT_iTensorProd, ← flatRank₁_castT_zmod_lt_iff_minorDvd,
    ← flatRank₁_castT_zmod_lt_iff_minorDvd, ← flatRank₁_castT_zmod_lt_iff_minorDvd]
  exact flatRank₁_iTensorProd_drop_iff p T S

/-- **Deficiency of a tensor product.** `rr' - ss' = (r - s) r' + s (r' - s')`. -/
theorem flatRank₁_iTensorProd_deficiency :
    flatRank₁ (castT ℚ (iTensorProd T S)) - flatRank₁ (castT (ZMod p) (iTensorProd T S)) =
      (flatRank₁ (castT ℚ T) - flatRank₁ (castT (ZMod p) T)) * flatRank₁ (castT ℚ S) +
        flatRank₁ (castT (ZMod p) T) *
          (flatRank₁ (castT ℚ S) - flatRank₁ (castT (ZMod p) S)) := by
  rw [flatRank₁_castT_iTensorProd, flatRank₁_castT_iTensorProd]
  have h1 := flatRank₁_castT_zmod_le p T
  have h2 := flatRank₁_castT_zmod_le p S
  generalize flatRank₁ (castT ℚ T) = r at *
  generalize flatRank₁ (castT (ZMod p) T) = s at *
  generalize flatRank₁ (castT ℚ S) = r' at *
  generalize flatRank₁ (castT (ZMod p) S) = s' at *
  have h3 : s * s' ≤ r * r' := Nat.mul_le_mul h1 h2
  zify [h1, h2, h3]
  ring

/-- **Masking by a rank-zero factor.** If `S` has first flattening rank `0` over `ℚ`, the tensor
product never drops, whatever happens to `T`. -/
theorem flatRank₁_iTensorProd_not_drop_of_rank_zero (hS : flatRank₁ (castT ℚ S) = 0) :
    ¬ flatRank₁ (castT (ZMod p) (iTensorProd T S)) <
      flatRank₁ (castT ℚ (iTensorProd T S)) := by
  rw [flatRank₁_iTensorProd_drop_iff, hS]
  simp

end ProductDrop

theorem iTensorProd_zero_right (T : Tensor3 ℤ α β γ) :
    iTensorProd T (0 : Tensor3 ℤ α' β' γ') = 0 := by
  funext a b c
  simp [iTensorProd]

/-- Columns outside an injective reindexing are zero: the rank is that of the reindexed part. -/
theorem rank_eq_rank_submatrix_of_zero {K : Type*} [Field K] {o : Type*} [Finite m] [Finite n]
    [Finite o] (X : Matrix m n K) (φ : o → n) (hφ : Function.Injective φ)
    (h0 : ∀ i q, q ∉ Set.range φ → X i q = 0) : X.rank = (X.submatrix id φ).rank := by
  classical
  have := Fintype.ofFinite o
  refine le_antisymm ?_ (rank_submatrix_le _ _ _)
  have key : ∀ i q, ∑ z, X i (φ z) * (if φ z = q then (1 : K) else 0) = X i q := by
    intro i q
    by_cases hq : q ∈ Set.range φ
    · obtain ⟨z, rfl⟩ := hq
      rw [Finset.sum_eq_single z (fun y _ hy => by simp [hφ.ne hy]) (by simp)]
      simp
    · rw [h0 i q hq]
      refine Finset.sum_eq_zero fun y _ => ?_
      split_ifs with e
      · exact absurd ⟨y, e⟩ hq
      · exact mul_zero _
  set E : Matrix o n K := Matrix.of fun z q => if φ z = q then 1 else 0
  have hX : X = X.submatrix id φ * E := by
    ext i q
    exact (key i q).symm
  calc X.rank = (X.submatrix id φ * E).rank := by rw [← hX]
    _ ≤ (X.submatrix id φ).rank := rank_mul_le_left _ _

/-- Direct sum of integer tensors (block-diagonal). -/
def iTensorSum (T : Tensor3 ℤ α β γ) (S : Tensor3 ℤ α' β' γ') :
    Tensor3 ℤ (α ⊕ α') (β ⊕ β') (γ ⊕ γ')
  | .inl a, .inl b, .inl c => T a b c
  | .inr a, .inr b, .inr c => S a b c
  | _, _, _ => 0

/-- The diagonal column embedding `(β × γ) ⊕ (β' × γ') → (β ⊕ β') × (γ ⊕ γ')`. -/
def sumEmb (β γ β' γ' : Type*) : (β × γ) ⊕ (β' × γ') → (β ⊕ β') × (γ ⊕ γ') :=
  Sum.elim (Prod.map Sum.inl Sum.inl) (Prod.map Sum.inr Sum.inr)

theorem sumEmb_injective : Function.Injective (sumEmb β γ β' γ') := by
  rintro (⟨b, c⟩ | ⟨b, c⟩) (⟨b', c'⟩ | ⟨b', c'⟩) h <;> simp_all [sumEmb]

theorem mem_range_sumEmb_of {x : β ⊕ β'} {y : γ ⊕ γ'}
    (h : x.isLeft = y.isLeft) : (x, y) ∈ Set.range (sumEmb β γ β' γ') := by
  rcases x with b | b <;> rcases y with c | c <;> simp at h
  · exact ⟨Sum.inl (b, c), rfl⟩
  · exact ⟨Sum.inr (b, c), rfl⟩

section DirectSum

variable [Finite α] [Finite β] [Finite γ] [Finite α'] [Finite β'] [Finite γ']
  (K : Type*) [Field K] (T : Tensor3 ℤ α β γ) (S : Tensor3 ℤ α' β' γ')

theorem flatRank₁_castT_iTensorSum :
    flatRank₁ (castT K (iTensorSum T S)) = flatRank₁ (castT K T) + flatRank₁ (castT K S) := by
  rw [flatRank₁_castT, flatRank₁_castT, flatRank₁_castT,
    rank_eq_rank_submatrix_of_zero _ _ sumEmb_injective, ← rank_fromBlocks_zero]
  · congr 1
    ext (a | a) (⟨b, c⟩ | ⟨b, c⟩) <;> simp [iflat₁, iTensorSum, sumEmb]
  · rintro (a | a) ⟨b | b, c | c⟩ hq <;>
      first
      | exact (hq (mem_range_sumEmb_of rfl)).elim
      | simp [iflat₁, iTensorSum]

theorem flatRank₂_castT_iTensorSum :
    flatRank₂ (castT K (iTensorSum T S)) = flatRank₂ (castT K T) + flatRank₂ (castT K S) := by
  rw [flatRank₂_castT, flatRank₂_castT, flatRank₂_castT,
    rank_eq_rank_submatrix_of_zero _ _ sumEmb_injective, ← rank_fromBlocks_zero]
  · congr 1
    ext (b | b) (⟨c, a⟩ | ⟨c, a⟩) <;> simp [iflat₂, iTensorSum, sumEmb]
  · rintro (b | b) ⟨c | c, a | a⟩ hq <;>
      first
      | exact (hq (mem_range_sumEmb_of rfl)).elim
      | simp [iflat₂, iTensorSum]

theorem flatRank₃_castT_iTensorSum :
    flatRank₃ (castT K (iTensorSum T S)) = flatRank₃ (castT K T) + flatRank₃ (castT K S) := by
  rw [flatRank₃_castT, flatRank₃_castT, flatRank₃_castT,
    rank_eq_rank_submatrix_of_zero _ _ sumEmb_injective, ← rank_fromBlocks_zero]
  · congr 1
    ext (c | c) (⟨a, b⟩ | ⟨a, b⟩) <;> simp [iflat₃, iTensorSum, sumEmb]
  · rintro (c | c) ⟨a | a, b | b⟩ hq <;>
      first
      | exact (hq (mem_range_sumEmb_of rfl)).elim
      | simp [iflat₃, iTensorSum]

end DirectSum

section DirectSumDrop

variable [Finite α] [Finite β] [Finite γ] [Finite α'] [Finite β'] [Finite γ']
  (p : ℕ) [Fact p.Prime] (T : Tensor3 ℤ α β γ) (S : Tensor3 ℤ α' β' γ')

/-- **Rank drop of a direct sum**: iff one summand drops (no positivity condition). -/
theorem flatRank₁_iTensorSum_drop_iff :
    flatRank₁ (castT (ZMod p) (iTensorSum T S)) < flatRank₁ (castT ℚ (iTensorSum T S)) ↔
      flatRank₁ (castT (ZMod p) T) < flatRank₁ (castT ℚ T) ∨
        flatRank₁ (castT (ZMod p) S) < flatRank₁ (castT ℚ S) := by
  rw [flatRank₁_castT_iTensorSum, flatRank₁_castT_iTensorSum]
  have := flatRank₁_castT_zmod_le p T
  have := flatRank₁_castT_zmod_le p S
  omega

theorem minorDvd_iflat₁_iTensorSum_iff :
    MinorDvd p (flatRank₁ (castT ℚ T) + flatRank₁ (castT ℚ S)) (iflat₁ (iTensorSum T S)) ↔
      MinorDvd p (flatRank₁ (castT ℚ T)) (iflat₁ T) ∨
        MinorDvd p (flatRank₁ (castT ℚ S)) (iflat₁ S) := by
  rw [← flatRank₁_castT_iTensorSum, ← flatRank₁_castT_zmod_lt_iff_minorDvd,
    ← flatRank₁_castT_zmod_lt_iff_minorDvd, ← flatRank₁_castT_zmod_lt_iff_minorDvd]
  exact flatRank₁_iTensorSum_drop_iff p T S

end DirectSumDrop

end ATNP
