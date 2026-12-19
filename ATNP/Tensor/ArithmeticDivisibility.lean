module

public import ATNP.Tensor.ArithmeticTensorModel

@[expose] public section

/-!
# Quotient maps along divisibility (Month 07 · Week 02)

Everything is finite-dimensional. Two different statements are kept apart.

**Proposition A (vector level).** For `a ∣ b` the quotient map `r_{a ← b} : ℓ²(ℤ/b) → ℓ²(ℤ/a)`,
`|x⟩ ↦ |x mod a⟩` (`quotMatrix`, `quotMap`, `quotMap_single`), is functorial:
`r_{a ← b} ∘ r_{b ← c} = r_{a ← c}` (`quotMap_comp`) and `r_{a ← a} = id` (`quotMap_self`);
it is surjective (`quotMap_surjective`).
Under the CRT `ℤ/ac ≃ ℤ/a × ℤ/c` (`gcd(a, c) = 1`, Mathlib `ZMod.chineseRemainder`) it is the
**fixed-vector contraction** `id ⊗ ⟨1|` with the unnormalised all-ones functional `⟨1| = √c ⟨u|`
(`quotMatrix_eq_onesContract`, `quotMap_eq_sum_crt`). It is **not** a partial trace: it acts on
vectors, and it is not an isometry.

**Proposition B (operator level).** Conjugation `ρ ↦ R ρ R†` by `R = id ⊗ ⟨1|` (`conjReduce`;
`quotMatrix_conj` identifies it with conjugation by the quotient matrix) is compared with the
Month 06 partial trace `ptrace`. Both are fixed-vector reductions
(`vecContract`, `vecContract_conj_apply`): `R ρ R†` uses the single vector `1`, while
`Tr_c ρ = ∑_z (id ⊗ ⟨z|) ρ (id ⊗ |z⟩)` sums over the standard basis
(`ptrace_eq_sum_vecContract`). Hence
`R ρ R† = Tr_c ρ + (sum of the entries off the diagonal of the ℤ/c factor)`
(`conjReduce_apply_eq_ptrace_add`, `conjReduce_eq_ptrace_iff`), with equality for matrices
diagonal in the second factor (`conjReduce_eq_ptrace_of_diag`; no density-matrix
hypothesis). On a product state:
`R |φ⊗χ⟩⟨φ⊗χ| R† = |∑ χ|² |φ⟩⟨φ|` but `Tr_c = ⟨χ|χ⟩ |φ⟩⟨φ|`
(`conjReduce_pureState_tensorVec`, `ptrace_pureState_tensorVec`).

**Counterexample (kept).** For `c = 2`, `χ = (|0⟩ - |1⟩)/√2`: `R ρ R† = 0` but `Tr_2 ρ = |φ⟩⟨φ|`
(`conjReduce_pureState_minusVec`, `ptrace_pureState_minusVec`); there is a density matrix whose
conjugation reduction has trace `0` (`exists_conjReduce_trace_zero`). So the quotient map does not
induce the partial trace, and is not trace-preserving at the operator level.

**Obstruction (kept).** For a prime `p`, `ℤ/p²` is not ring-isomorphic to `ℤ/p × ℤ/p`
(`not_nonempty_ringEquiv_zmod_sq`): the CRT description of `r_{a ← b}` needs `gcd(a, b/a) = 1`.

**Week 01 review follow-ups.** `finrank_siteIdx` (vector-space dimension, not only index
cardinality); `entropy_reducedStateDep_ghzVec_of_density` (Hermitian-ness derived from the
density-matrix property, no `hρ` parameter).

**Provenance.** `ZMod.castHom`, `ZMod.chineseRemainder`, `RingHom.ext_zmod` are Mathlib; `ptrace`,
`pureState`, `entropy` are Month 06; the GHZ objects are Week 01. Everything else is new this week.

**Boundary.** No infinite tensor product, no limit, no `ζ`, no Euler factors, no `n^{-s}` weights,
no statement about the zeros of `ζ`.
-/

noncomputable section
namespace ATNP

open Matrix Finset Function

/-! ### Proposition A: the quotient maps `r_{a ← b}` (vector level) -/

section Quotient

variable {a b c : ℕ} [NeZero a] [NeZero b] [NeZero c]

/-- The matrix of `r_{a ← b} : ℓ²(ℤ/b) → ℓ²(ℤ/a)`, `|x⟩ ↦ |x mod a⟩`. -/
def quotMatrix (h : a ∣ b) : Matrix (ZMod a) (ZMod b) ℂ :=
  fun y x => if ZMod.castHom h (ZMod a) x = y then 1 else 0

/-- The quotient map `r_{a ← b}` on vectors: `(r ψ)(y) = ∑_{x ≡ y (mod a)} ψ(x)`. -/
def quotMap (h : a ∣ b) (ψ : ZMod b → ℂ) : ZMod a → ℂ := quotMatrix h *ᵥ ψ

omit [NeZero a] in
theorem quotMap_apply (h : a ∣ b) (ψ : ZMod b → ℂ) (y : ZMod a) :
    quotMap h ψ y = ∑ x, if ZMod.castHom h (ZMod a) x = y then ψ x else 0 := by
  simp only [quotMap, quotMatrix, mulVec, dotProduct]
  refine Finset.sum_congr rfl fun x _ => ?_
  split_ifs <;> simp

omit [NeZero a] in
/-- `r_{a ← b} |x⟩ = |x mod a⟩`. -/
theorem quotMap_single (h : a ∣ b) (x : ZMod b) :
    quotMap h (Pi.single x 1) = Pi.single (ZMod.castHom h (ZMod a) x) 1 := by
  ext y
  rw [quotMap_apply, Finset.sum_eq_single x]
  · simp [Pi.single_apply, eq_comm]
  · intro x' _ hx'
    simp [hx']
  · simp

omit [NeZero a] [NeZero b] [NeZero c] in
theorem castHom_comp (hab : a ∣ b) (hbc : b ∣ c) :
    (ZMod.castHom hab (ZMod a)).comp (ZMod.castHom hbc (ZMod b)) =
      ZMod.castHom (hab.trans hbc) (ZMod a) :=
  RingHom.ext_zmod _ _

omit [NeZero a] in
/-- **Functoriality** `r_{a ← b} ∘ r_{b ← c} = r_{a ← c}`. -/
theorem quotMap_comp (hab : a ∣ b) (hbc : b ∣ c) (ψ : ZMod c → ℂ) :
    quotMap hab (quotMap hbc ψ) = quotMap (hab.trans hbc) ψ := by
  ext y
  have hc : ∀ x, ZMod.castHom hab (ZMod a) (ZMod.castHom hbc (ZMod b) x) =
      ZMod.castHom (hab.trans hbc) (ZMod a) x := fun x =>
    RingHom.congr_fun (castHom_comp hab hbc) x
  simp only [quotMap_apply]
  calc (∑ x' : ZMod b, if ZMod.castHom hab (ZMod a) x' = y then
        ∑ x : ZMod c, (if ZMod.castHom hbc (ZMod b) x = x' then ψ x else 0) else 0)
      = ∑ x' : ZMod b, ∑ x : ZMod c, if ZMod.castHom hab (ZMod a) x' = y ∧
          ZMod.castHom hbc (ZMod b) x = x' then ψ x else 0 := by
        refine Finset.sum_congr rfl fun x' _ => ?_
        by_cases h1 : ZMod.castHom hab (ZMod a) x' = y
        · simp only [h1, true_and, ite_true]
        · simp only [h1, false_and, ite_false, Finset.sum_const_zero]
    _ = ∑ x : ZMod c, ∑ x' : ZMod b, if ZMod.castHom hab (ZMod a) x' = y ∧
          ZMod.castHom hbc (ZMod b) x = x' then ψ x else 0 := Finset.sum_comm
    _ = _ := by
        refine Finset.sum_congr rfl fun x _ => ?_
        rw [Finset.sum_eq_single (ZMod.castHom hbc (ZMod b) x)]
        · simp only [and_true]
          rw [hc]
        · intro x' _ hx'
          simp only [Ne.symm hx', and_false, ite_false]
        · simp

omit [NeZero c] in
/-- `r_{a ← b}` is surjective (lift `|y⟩` to `|y.val mod b⟩`). -/
theorem quotMap_surjective (h : a ∣ b) : Surjective (quotMap h) := by
  intro φ
  have hy : ∀ y : ZMod a, ZMod.castHom h (ZMod a) ((y.val : ℕ) : ZMod b) = y := fun y => by
    rw [map_natCast, ZMod.natCast_zmod_val]
  refine ⟨fun x => if ((ZMod.castHom h (ZMod a) x).val : ZMod b) = x then
    φ (ZMod.castHom h (ZMod a) x) else 0, ?_⟩
  ext y
  rw [quotMap_apply, Finset.sum_eq_single ((y.val : ℕ) : ZMod b)]
  · simp only [hy, ite_true]
  · intro x _ hx
    split_ifs with h1 h2
    · exact absurd (by rw [← h2, h1]) hx
    · rfl
    · rfl
  · simp

/-- `r_{a ← a} = id`. -/
theorem quotMap_self (ψ : ZMod a → ℂ) : quotMap (dvd_refl a) ψ = ψ := by
  ext y
  rw [quotMap_apply, Finset.sum_eq_single y]
  · simp
  · intro x _ hx
    simp [hx]
  · simp

end Quotient

/-! ### CRT compatibility: `r_{a ← ac} = id ⊗ ⟨1|` -/

section CRT

variable {a c : ℕ} [NeZero a] [NeZero c]

/-- The contraction `id ⊗ ⟨1|` on `ℓ²(ℤ/a) ⊗ ℓ²(ℤ/c)`, `⟨1| = ∑_z ⟨z|` the all-ones functional
(unnormalised: `⟨1| = √c ⟨u|`, `u` the uniform unit vector). -/
def onesContract (a c : ℕ) [NeZero a] [NeZero c] : Matrix (ZMod a) (ZMod a × ZMod c) ℂ :=
  fun y p => if p.1 = y then 1 else 0

omit [NeZero a] [NeZero c] in
theorem fst_chineseRemainder (h : a.Coprime c) (x : ZMod (a * c)) :
    (ZMod.chineseRemainder h x).1 = ZMod.castHom (dvd_mul_right a c) (ZMod a) x :=
  RingHom.congr_fun
    (RingHom.ext_zmod ((RingHom.fst (ZMod a) (ZMod c)).comp (ZMod.chineseRemainder h).toRingHom)
      (ZMod.castHom (dvd_mul_right a c) (ZMod a))) x

/-- **Under the CRT the quotient matrix is `id ⊗ ⟨1|`.** -/
theorem quotMatrix_eq_onesContract (h : a.Coprime c) :
    quotMatrix (dvd_mul_right a c) =
      (onesContract a c).submatrix id (ZMod.chineseRemainder h) := by
  ext y x
  simp only [quotMatrix, onesContract, submatrix_apply, id]
  rw [fst_chineseRemainder]

/-- Vector form: `(r_{a ← ac} ψ)(y) = ∑_z ψ(U⁻¹(y, z))`, a contraction with the all-ones vector
on the `ℤ/c` factor. -/
theorem quotMap_eq_sum_crt (h : a.Coprime c) (ψ : ZMod (a * c) → ℂ) (y : ZMod a) :
    quotMap (dvd_mul_right a c) ψ y =
      ∑ z : ZMod c, ψ ((ZMod.chineseRemainder h).symm (y, z)) := by
  rw [quotMap_apply]
  rw [← (ZMod.chineseRemainder h).symm.toEquiv.sum_comp]
  rw [Fintype.sum_prod_type]
  rw [Finset.sum_eq_single y]
  · refine Finset.sum_congr rfl fun z _ => ?_
    rw [← fst_chineseRemainder h]
    simp
  · intro y' _ hy'
    refine Finset.sum_eq_zero fun z _ => ?_
    rw [← fst_chineseRemainder h]
    simp [hy']
  · simp

end CRT

/-! ### Proposition B: conjugation by `id ⊗ ⟨1|` versus the partial trace (operator level) -/

section PropB

variable {a c : ℕ} [NeZero a] [NeZero c]

/-- The fixed-vector contraction `id ⊗ ⟨v| : ℓ²(ℤ/a) ⊗ ℓ²(ℤ/c) → ℓ²(ℤ/a)`. -/
def vecContract (a : ℕ) (v : ZMod c → ℂ) : Matrix (ZMod a) (ZMod a × ZMod c) ℂ :=
  fun y p => if p.1 = y then star (v p.2) else 0

theorem onesContract_eq_vecContract : onesContract a c = vecContract a 1 := by
  ext y p
  simp [onesContract, vecContract]

theorem vecContract_mul_apply {n : Type*} (v : ZMod c → ℂ) (X : Matrix (ZMod a × ZMod c) n ℂ)
    (y : ZMod a) (q : n) : (vecContract a v * X) y q = ∑ z, star (v z) * X (y, z) q := by
  rw [Matrix.mul_apply, Fintype.sum_prod_type, Finset.sum_eq_single y]
  · simp [vecContract]
  · intro x _ hx
    simp [vecContract, hx]
  · simp

theorem mul_vecContract_conjTranspose_apply {m : Type*} (v : ZMod c → ℂ)
    (X : Matrix m (ZMod a × ZMod c) ℂ) (p : m) (y' : ZMod a) :
    (X * (vecContract a v)ᴴ) p y' = ∑ z, X p (y', z) * v z := by
  rw [Matrix.mul_apply, Fintype.sum_prod_type, Finset.sum_eq_single y']
  · simp [vecContract]
  · intro x _ hx
    simp [vecContract, hx]
  · simp

/-- Entries of the fixed-vector reduction `(id ⊗ ⟨v|) ρ (id ⊗ |v⟩)`. -/
theorem vecContract_conj_apply (v : ZMod c → ℂ) (ρ : Matrix (ZMod a × ZMod c) (ZMod a × ZMod c) ℂ)
    (y y' : ZMod a) : (vecContract a v * ρ * (vecContract a v)ᴴ) y y' =
      ∑ z : ZMod c, ∑ z' : ZMod c, star (v z) * ρ (y, z) (y', z') * v z' := by
  rw [mul_vecContract_conjTranspose_apply]
  simp only [vecContract_mul_apply, Finset.sum_mul]
  exact Finset.sum_comm

/-- **The partial trace is a sum of fixed-vector reductions over the standard basis**:
`Tr_c ρ = ∑_z (id ⊗ ⟨z|) ρ (id ⊗ |z⟩)`. -/
theorem ptrace_eq_sum_vecContract (ρ : Matrix (ZMod a × ZMod c) (ZMod a × ZMod c) ℂ) :
    ptrace ρ = ∑ z : ZMod c, vecContract a (Pi.single z 1) * ρ *
      (vecContract a (Pi.single z 1))ᴴ := by
  ext y y'
  rw [ptrace_apply, Matrix.sum_apply]
  refine Finset.sum_congr rfl fun z _ => ?_
  rw [vecContract_conj_apply, Finset.sum_eq_single z]
  · rw [Finset.sum_eq_single z]
    · simp
    · intro z' _ hz'
      simp [hz']
    · simp
  · intro z' _ hz'
    simp [Pi.single_apply, hz']
  · simp

/-- The conjugation reduction `ρ ↦ R ρ R†`, `R = id ⊗ ⟨1|`. -/
def conjReduce (ρ : Matrix (ZMod a × ZMod c) (ZMod a × ZMod c) ℂ) : Matrix (ZMod a) (ZMod a) ℂ :=
  onesContract a c * ρ * (onesContract a c)ᴴ

theorem conjReduce_apply (ρ : Matrix (ZMod a × ZMod c) (ZMod a × ZMod c) ℂ) (y y' : ZMod a) :
    conjReduce ρ y y' = ∑ z : ZMod c, ∑ z' : ZMod c, ρ (y, z) (y', z') := by
  rw [conjReduce, onesContract_eq_vecContract, vecContract_conj_apply]
  simp

/-- **Under the CRT, conjugation by the quotient map is conjugation by `id ⊗ ⟨1|`.** -/
theorem quotMatrix_conj (h : a.Coprime c) (ρ : Matrix (ZMod (a * c)) (ZMod (a * c)) ℂ) :
    quotMatrix (dvd_mul_right a c) * ρ * (quotMatrix (dvd_mul_right a c))ᴴ =
      conjReduce (reindex (ZMod.chineseRemainder h).toEquiv
        (ZMod.chineseRemainder h).toEquiv ρ) := by
  set e := (ZMod.chineseRemainder h).toEquiv
  have hρ : ρ = (reindex e e ρ).submatrix e e := by ext; simp
  have hQ : quotMatrix (dvd_mul_right a c) = (onesContract a c).submatrix id e :=
    quotMatrix_eq_onesContract h
  rw [hQ, conjTranspose_submatrix, hρ, submatrix_mul_equiv, submatrix_mul_equiv]
  simp [conjReduce]

/-- `R ρ R† = Tr_c ρ + (sum of the entries off the diagonal of the `ℤ/c` factor)`. -/
theorem conjReduce_apply_eq_ptrace_add (ρ : Matrix (ZMod a × ZMod c) (ZMod a × ZMod c) ℂ)
    (y y' : ZMod a) : conjReduce ρ y y' = ptrace ρ y y' +
      ∑ z : ZMod c, ∑ z' : ZMod c, (if z = z' then 0 else ρ (y, z) (y', z')) := by
  rw [conjReduce_apply, ptrace_apply, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun z _ => ?_
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ z),
    ← Finset.add_sum_erase _ _ (Finset.mem_univ z)]
  simp only [ite_true]
  rw [zero_add]
  congr 1
  refine Finset.sum_congr rfl fun z' hz' => ?_
  simp only [Ne.symm (Finset.ne_of_mem_erase hz'), ite_false]

/-- **Exact comparison.** `R ρ R† = Tr_c ρ` iff the sums of the entries off the diagonal of the
`ℤ/c` factor vanish. -/
theorem conjReduce_eq_ptrace_iff (ρ : Matrix (ZMod a × ZMod c) (ZMod a × ZMod c) ℂ) :
    conjReduce ρ = ptrace ρ ↔ ∀ y y' : ZMod a,
      ∑ z : ZMod c, ∑ z' : ZMod c, (if z = z' then 0 else ρ (y, z) (y', z')) = 0 := by
  constructor
  · intro he y y'
    have := conjReduce_apply_eq_ptrace_add ρ y y'
    rw [he] at this
    linear_combination -this
  · intro h0
    ext y y'
    rw [conjReduce_apply_eq_ptrace_add, h0, add_zero]

/-- **Matrices diagonal in the second factor** (`ρ_{(y,z),(y',z')} = 0` for `z ≠ z'`; any matrix,
not necessarily a density matrix): conjugation reduction = partial trace. -/
theorem conjReduce_eq_ptrace_of_diag (ρ : Matrix (ZMod a × ZMod c) (ZMod a × ZMod c) ℂ)
    (hρ : ∀ y y' z z', z ≠ z' → ρ (y, z) (y', z') = 0) : conjReduce ρ = ptrace ρ := by
  rw [conjReduce_eq_ptrace_iff]
  intro y y'
  refine Finset.sum_eq_zero fun z _ => Finset.sum_eq_zero fun z' _ => ?_
  split_ifs with hz
  · rfl
  · exact hρ y y' z z' hz

/-- The product vector `φ ⊗ χ` on `ℤ/a × ℤ/c`. -/
def tensorVec (φ : ZMod a → ℂ) (χ : ZMod c → ℂ) : ZMod a × ZMod c → ℂ := fun p => φ p.1 * χ p.2

theorem dotProduct_tensorVec (φ : ZMod a → ℂ) (χ : ZMod c → ℂ) :
    star (tensorVec φ χ) ⬝ᵥ tensorVec φ χ = (star φ ⬝ᵥ φ) * (star χ ⬝ᵥ χ) := by
  simp only [dotProduct, tensorVec, Pi.star_apply, star_mul, Fintype.sum_prod_type]
  rw [Finset.sum_mul_sum]
  refine Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun z _ => ?_
  ring

/-- Conjugation reduction of a pure product state: `|⟨1|χ⟩|² |φ⟩⟨φ|`. -/
theorem conjReduce_pureState_tensorVec (φ : ZMod a → ℂ) (χ : ZMod c → ℂ) :
    conjReduce (pureState (tensorVec φ χ)) =
      ((∑ z, χ z) * star (∑ z, χ z)) • pureState φ := by
  ext y y'
  rw [conjReduce_apply, Matrix.smul_apply, smul_eq_mul]
  simp only [pureState, tensorVec, vecMulVec_apply, Pi.star_apply, star_mul, star_sum,
    Finset.sum_mul, Finset.mul_sum]
  conv_rhs => rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun z _ => Finset.sum_congr rfl fun z' _ => ?_
  ring

omit [NeZero a] in
/-- Partial trace of a pure product state: `⟨χ|χ⟩ |φ⟩⟨φ|`. -/
theorem ptrace_pureState_tensorVec (φ : ZMod a → ℂ) (χ : ZMod c → ℂ) :
    ptrace (pureState (tensorVec φ χ)) = (star χ ⬝ᵥ χ) • pureState φ := by
  ext y y'
  rw [ptrace_apply, Matrix.smul_apply, smul_eq_mul]
  simp only [pureState, tensorVec, vecMulVec_apply, Pi.star_apply, star_mul, dotProduct,
    Finset.sum_mul]
  refine Finset.sum_congr rfl fun z _ => ?_
  ring

end PropB

/-! ### Counterexample `c = 2`: conjugation by `id ⊗ ⟨1|` is not trace-preserving -/

section Counterexample

variable {a : ℕ} [NeZero a]

theorem univ_zmod_two : (Finset.univ : Finset (ZMod 2)) = {0, 1} := by decide

/-- The antisymmetric unit vector `(|0⟩ - |1⟩)/√2` on `ℤ/2`. -/
def minusVec : ZMod 2 → ℂ := fun z => if z = 0 then invSqrtTwo else -invSqrtTwo

theorem sum_minusVec : ∑ z, minusVec z = 0 := by
  rw [univ_zmod_two, Finset.sum_pair zero_ne_one]
  simp [minusVec]

theorem dotProduct_minusVec : star minusVec ⬝ᵥ minusVec = 1 := by
  rw [dotProduct, univ_zmod_two, Finset.sum_pair zero_ne_one]
  have h2 := star_invSqrtTwo_mul_self
  simp only [minusVec, Pi.star_apply, ite_true, one_ne_zero, ite_false, star_neg, neg_mul_neg, h2]
  norm_num

/-- On `φ ⊗ (|0⟩ - |1⟩)/√2` the conjugation reduction vanishes. -/
theorem conjReduce_pureState_minusVec (φ : ZMod a → ℂ) :
    conjReduce (pureState (tensorVec φ minusVec)) = 0 := by
  rw [conjReduce_pureState_tensorVec, sum_minusVec]
  simp

omit [NeZero a] in
/-- On `φ ⊗ (|0⟩ - |1⟩)/√2` the partial trace is `|φ⟩⟨φ|`. -/
theorem ptrace_pureState_minusVec (φ : ZMod a → ℂ) :
    ptrace (pureState (tensorVec φ minusVec)) = pureState φ := by
  rw [ptrace_pureState_tensorVec, dotProduct_minusVec, one_smul]

/-- **Counterexample.** There is a density matrix `ρ` on `ℤ/a × ℤ/2` with `Tr (R ρ R†) = 0` while
`Tr (Tr_2 ρ) = 1`; so `R ρ R†` is not a density matrix and differs from the partial trace. -/
theorem exists_conjReduce_trace_zero :
    ∃ ρ : Matrix (ZMod a × ZMod 2) (ZMod a × ZMod 2) ℂ, IsDensityMatrix ρ ∧
      (conjReduce ρ).trace = 0 ∧ (ptrace ρ).trace = 1 ∧ conjReduce ρ ≠ ptrace ρ := by
  have hφ : star (Pi.single (0 : ZMod a) (1 : ℂ)) ⬝ᵥ Pi.single 0 1 = 1 := by
    simp [dotProduct, Pi.single_apply]
  have hd : IsDensityMatrix (pureState (tensorVec (Pi.single (0 : ZMod a) (1 : ℂ)) minusVec)) :=
    isDensityMatrix_pureState (by rw [dotProduct_tensorVec, hφ, dotProduct_minusVec, one_mul])
  refine ⟨_, hd, ?_, ?_, ?_⟩
  · rw [conjReduce_pureState_minusVec, trace_zero]
  · rw [trace_ptrace, hd.trace_eq]
  · intro he
    have h1 := congrArg Matrix.trace he
    rw [conjReduce_pureState_minusVec, trace_zero, trace_ptrace, hd.trace_eq] at h1
    exact zero_ne_one h1

end Counterexample

/-! ### Obstruction: `ℤ/p²` has no CRT splitting -/

/-- **Obstruction.** For a prime `p`, `ℤ/p²` is not ring-isomorphic to `ℤ/p × ℤ/p`: `p = 0` in the
product but `p ≠ 0` in `ℤ/p²`. So `r_{p ← p²}` is not the projection to a CRT tensor factor. -/
theorem not_nonempty_ringEquiv_zmod_sq (p : ℕ) (hp : p.Prime) :
    ¬ Nonempty (ZMod (p ^ 2) ≃+* ZMod p × ZMod p) := by
  rintro ⟨e⟩
  have h1 : e (p : ZMod (p ^ 2)) = 0 := by
    rw [map_natCast]
    ext <;> simp
  have h2 : (p : ZMod (p ^ 2)) = 0 := by
    rw [← map_zero e] at h1
    exact e.injective h1
  rw [ZMod.natCast_eq_zero_iff] at h2
  have := Nat.le_of_dvd hp.pos h2
  have h3 : p < p ^ 2 := by
    have := hp.two_le
    nlinarith
  omega

/-! ### Review follow-ups (Week 01) -/

section FollowUps

variable {ι : Type*} [Fintype ι] (a : ι → ℕ) [∀ i, NeZero (a i)]

/-- **Vector-space dimension** (not only index cardinality): `dim_ℂ ℂ^{SiteIdx a} = ∏ a_i`. -/
theorem finrank_siteIdx : Module.finrank ℂ (SiteIdx a → ℂ) = ∏ i, a i := by
  classical
  rw [Module.finrank_pi, card_siteIdx]

variable [DecidableEq ι]

/-- **GHZ marginal entropy, Hermitian-ness derived** from the density-matrix property (no `hρ`). -/
theorem entropy_reducedStateDep_ghzVec_of_density (A : Set ι) [DecidablePred (· ∈ A)]
    (hrest : (0 : ∀ i : {i // i ∉ A}, ZMod (a i)) ≠ 1) (hA : (0 : ∀ i : A, ZMod (a i)) ≠ 1) :
    entropy (IsDensityMatrix.reducedStateDep A (isDensityMatrix_pureState
      (dotProduct_ghzVec a (fun h => hA (funext fun i => congrFun h i))))).isHermitian =
      Real.log 2 :=
  entropy_reducedStateDep_ghzVec a A hrest hA _

end FollowUps

end ATNP
