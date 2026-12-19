module

public import Mathlib.LinearAlgebra.Matrix.Rank

@[expose] public section

/-!
# Restriction, tensor rank and flattening ranks (Month 08 · Week 02)

Everything is a **finite model** of order-three tensors `T : α → β → γ → K` over a field `K`
with finite index types. `flatRank₁/₂/₃` and `tensorRank` take
`[Finite α] [Finite β] [Finite γ]` as arguments, so they are not defined for infinite index types.
It is not the asymptotic spectrum of tensors, and nothing here is a Strassen spectral point
(the flattening-rank axioms proven here are listed below).
No `ζ`, no L-series, no Euler factors, no entropy, no external code.

All definitions are new this week:

* `mode₁`, `mode₂`, `mode₃`: a linear map on one leg; `Restricts S T` (Strassen restriction
  `S ≤ T`): `S = (A ⊗ B ⊗ C) T` for some matrices `A, B, C`. It is a preorder
  (`Restricts.refl`, `Restricts.trans`).
* `unitTensor K ι` (`⟨r⟩` for `ι = Fin r`), `simpleTensor u v w`, `wTensor K`.
* `tensorRank T`: the least `r` with `T ≤ ⟨r⟩` (ordinary tensor rank; not border rank, not
  asymptotic rank).
* `flatRank₁/₂/₃ T`: the matrix rank of a flattening.

Proven: tensor rank and each flattening rank are monotone under restriction
(`tensorRank_le_of_restricts`, `flatRank₁_le_of_restricts`), both vanish on `0`
(`tensorRank_zero`, `flatRank₁_zero`), `flatRank ⟨ι⟩ = |ι|`,
`flatRankᵢ ≤ tensorRank`, `⟨r⟩ ≤ ⟨s⟩ ↔ r ≤ s` and `R(⟨r⟩) = r`; a simple tensor has
`R ≤ 1` and `flatRank₁ ≤ 1` and does not restrict to `⟨2⟩`; `W` has all flattening ranks `2` and
`2 ≤ R(W) ≤ 3`.

Each flattening rank is therefore only a **function satisfying part of the spectral-point
axioms** (monotone, `⟨r⟩ ↦ r`, zero on the zero tensor). Multiplicativity under the tensor
product and additivity under the direct sum are not proven here. Tensor rank is not a spectral
point. `R(W) = 3` is not proven here.
-/

namespace ATNP

open Matrix

variable {K : Type*} [Field K]

/-- Order-three coordinate tensor in `K^α ⊗ K^β ⊗ K^γ`. -/
abbrev Tensor3 (K : Type*) (α β γ : Type*) := α → β → γ → K

variable {α β γ α' β' γ' α'' β'' γ'' ι κ : Type*}

/-! ## Local linear maps and restriction -/

/-- Apply a linear map to the first leg. -/
def mode₁ [Fintype α] (A : Matrix α' α K) (T : Tensor3 K α β γ) : Tensor3 K α' β γ :=
  fun i b c => ∑ a, A i a * T a b c

/-- Apply a linear map to the second leg. -/
def mode₂ [Fintype β] (B : Matrix β' β K) (T : Tensor3 K α β γ) : Tensor3 K α β' γ :=
  fun a j c => ∑ b, B j b * T a b c

/-- Apply a linear map to the third leg. -/
def mode₃ [Fintype γ] (C : Matrix γ' γ K) (T : Tensor3 K α β γ) : Tensor3 K α β γ' :=
  fun a b k => ∑ c, C k c * T a b c

theorem mode₁_mode₁ [Fintype α] [Fintype α'] (A : Matrix α'' α' K) (A' : Matrix α' α K)
    (T : Tensor3 K α β γ) : mode₁ A (mode₁ A' T) = mode₁ (A * A') T := by
  funext i b c
  simp only [mode₁, Matrix.mul_apply, Finset.mul_sum, Finset.sum_mul, mul_assoc]
  exact Finset.sum_comm

theorem mode₂_mode₂ [Fintype β] [Fintype β'] (B : Matrix β'' β' K) (B' : Matrix β' β K)
    (T : Tensor3 K α β γ) : mode₂ B (mode₂ B' T) = mode₂ (B * B') T := by
  funext a j c
  simp only [mode₂, Matrix.mul_apply, Finset.mul_sum, Finset.sum_mul, mul_assoc]
  exact Finset.sum_comm

theorem mode₃_mode₃ [Fintype γ] [Fintype γ'] (C : Matrix γ'' γ' K) (C' : Matrix γ' γ K)
    (T : Tensor3 K α β γ) : mode₃ C (mode₃ C' T) = mode₃ (C * C') T := by
  funext a b k
  simp only [mode₃, Matrix.mul_apply, Finset.mul_sum, Finset.sum_mul, mul_assoc]
  exact Finset.sum_comm

theorem mode₂_mode₁ [Fintype α] [Fintype β] (B : Matrix β' β K) (A : Matrix α' α K)
    (T : Tensor3 K α β γ) : mode₂ B (mode₁ A T) = mode₁ A (mode₂ B T) := by
  funext i j c
  simp only [mode₁, mode₂, Finset.mul_sum, mul_left_comm]
  exact Finset.sum_comm

theorem mode₃_mode₁ [Fintype α] [Fintype γ] (C : Matrix γ' γ K) (A : Matrix α' α K)
    (T : Tensor3 K α β γ) : mode₃ C (mode₁ A T) = mode₁ A (mode₃ C T) := by
  funext i b k
  simp only [mode₁, mode₃, Finset.mul_sum, mul_left_comm]
  exact Finset.sum_comm

theorem mode₃_mode₂ [Fintype β] [Fintype γ] (C : Matrix γ' γ K) (B : Matrix β' β K)
    (T : Tensor3 K α β γ) : mode₃ C (mode₂ B T) = mode₂ B (mode₃ C T) := by
  funext a j k
  simp only [mode₂, mode₃, Finset.mul_sum, mul_left_comm]
  exact Finset.sum_comm

theorem mode₁_one [Fintype α] [DecidableEq α] (T : Tensor3 K α β γ) :
    mode₁ (1 : Matrix α α K) T = T := by
  funext i b c
  simp [mode₁, Matrix.one_apply]

theorem mode₂_one [Fintype β] [DecidableEq β] (T : Tensor3 K α β γ) :
    mode₂ (1 : Matrix β β K) T = T := by
  funext a j c
  simp [mode₂, Matrix.one_apply]

theorem mode₃_one [Fintype γ] [DecidableEq γ] (T : Tensor3 K α β γ) :
    mode₃ (1 : Matrix γ γ K) T = T := by
  funext a b k
  simp [mode₃, Matrix.one_apply]

/-- Restriction `S ≤ T` (Strassen): `S = (A ⊗ B ⊗ C) T` for linear maps on the three legs. -/
def Restricts [Fintype α] [Fintype β] [Fintype γ]
    (S : Tensor3 K α' β' γ') (T : Tensor3 K α β γ) : Prop :=
  ∃ (A : Matrix α' α K) (B : Matrix β' β K) (C : Matrix γ' γ K),
    S = mode₁ A (mode₂ B (mode₃ C T))

theorem Restricts.refl [Fintype α] [Fintype β] [Fintype γ] (T : Tensor3 K α β γ) :
    Restricts T T := by
  classical
  exact ⟨1, 1, 1, by rw [mode₃_one, mode₂_one, mode₁_one]⟩

theorem Restricts.mode₁ [Fintype α] [Fintype α''] [Fintype β''] [Fintype γ'']
    {T : Tensor3 K α β γ} {U : Tensor3 K α'' β'' γ''}
    (h : Restricts T U) (A : Matrix α' α K) : Restricts (mode₁ A T) U := by
  obtain ⟨A', B', C', rfl⟩ := h
  exact ⟨A * A', B', C', mode₁_mode₁ ..⟩

theorem Restricts.mode₂ [Fintype β] [Fintype α''] [Fintype β''] [Fintype γ'']
    {T : Tensor3 K α β γ} {U : Tensor3 K α'' β'' γ''}
    (h : Restricts T U) (B : Matrix β' β K) : Restricts (mode₂ B T) U := by
  obtain ⟨A', B', C', rfl⟩ := h
  exact ⟨A', B * B', C', by rw [mode₂_mode₁, mode₂_mode₂]⟩

theorem Restricts.mode₃ [Fintype γ] [Fintype α''] [Fintype β''] [Fintype γ'']
    {T : Tensor3 K α β γ} {U : Tensor3 K α'' β'' γ''}
    (h : Restricts T U) (C : Matrix γ' γ K) : Restricts (mode₃ C T) U := by
  obtain ⟨A', B', C', rfl⟩ := h
  exact ⟨A', B', C * C', by rw [mode₃_mode₁, mode₃_mode₂, mode₃_mode₃]⟩

/-- Restriction is transitive. -/
theorem Restricts.trans [Fintype α] [Fintype β] [Fintype γ] [Fintype α''] [Fintype β'']
    [Fintype γ''] {S : Tensor3 K α' β' γ'} {T : Tensor3 K α β γ} {U : Tensor3 K α'' β'' γ''}
    (h₁ : Restricts S T) (h₂ : Restricts T U) : Restricts S U := by
  obtain ⟨A, B, C, rfl⟩ := h₁
  exact ((h₂.mode₃ C).mode₂ B).mode₁ A

/-! ## Cyclic relabelling of the legs -/

/-- Cyclic relabelling: the second leg becomes the first. -/
def rotate (T : Tensor3 K α β γ) : Tensor3 K β γ α := fun b c a => T a b c

theorem rotate_mode₁ [Fintype α] (A : Matrix α' α K) (T : Tensor3 K α β γ) :
    rotate (mode₁ A T) = mode₃ A (rotate T) := rfl

theorem rotate_mode₂ [Fintype β] (B : Matrix β' β K) (T : Tensor3 K α β γ) :
    rotate (mode₂ B T) = mode₁ B (rotate T) := rfl

theorem rotate_mode₃ [Fintype γ] (C : Matrix γ' γ K) (T : Tensor3 K α β γ) :
    rotate (mode₃ C T) = mode₂ C (rotate T) := rfl

theorem Restricts.rotate [Fintype α] [Fintype β] [Fintype γ]
    {S : Tensor3 K α' β' γ'} {T : Tensor3 K α β γ} (h : Restricts S T) :
    Restricts (rotate S) (rotate T) := by
  obtain ⟨A, B, C, rfl⟩ := h
  rw [rotate_mode₁, rotate_mode₂, rotate_mode₃]
  exact (((Restricts.refl (ATNP.rotate T)).mode₂ C).mode₁ B).mode₃ A

/-! ## Flattenings -/

/-- First flattening: the matrix `α × (β × γ)`. -/
def flat₁ (T : Tensor3 K α β γ) : Matrix α (β × γ) K := Matrix.of fun a p => T a p.1 p.2

/-- Second-leg map lifted to `β × γ`. -/
def liftMode₂ [DecidableEq γ] (B : Matrix β' β K) : Matrix (β × γ) (β' × γ) K :=
  Matrix.of fun p q => B q.1 p.1 * if p.2 = q.2 then 1 else 0

/-- Third-leg map lifted to `β' × γ`. -/
def liftMode₃ [DecidableEq β'] (C : Matrix γ' γ K) : Matrix (β' × γ) (β' × γ') K :=
  Matrix.of fun p q => C q.2 p.2 * if p.1 = q.1 then 1 else 0

theorem flat₁_mode₁ [Fintype α] (A : Matrix α' α K)
    (T : Tensor3 K α β γ) : flat₁ (mode₁ A T) = A * flat₁ T := by
  ext i p
  simp [flat₁, mode₁, Matrix.mul_apply]

theorem flat₁_mode₂ [Fintype β] [Fintype γ] [DecidableEq γ] (B : Matrix β' β K)
    (T : Tensor3 K α β γ) : flat₁ (mode₂ B T) = flat₁ T * liftMode₂ B := by
  ext a ⟨j, c⟩
  simp [flat₁, mode₂, liftMode₂, Matrix.mul_apply, Fintype.sum_prod_type, mul_comm]

theorem flat₁_mode₃ [Fintype β] [Fintype γ] [DecidableEq β] (C : Matrix γ' γ K)
    (T : Tensor3 K α β γ) : flat₁ (mode₃ C T) = flat₁ T * liftMode₃ C := by
  ext a ⟨b, k⟩
  simp [flat₁, mode₃, liftMode₃, Matrix.mul_apply, Fintype.sum_prod_type, mul_comm]

/-- Rank of the first flattening. Defined only for finite index types. -/
noncomputable def flatRank₁ [Finite α] [Finite β] [Finite γ] (T : Tensor3 K α β γ) : ℕ :=
  (flat₁ T).rank

/-- Rank of the second flattening `β × (γ × α)`. -/
noncomputable def flatRank₂ [Finite α] [Finite β] [Finite γ] (T : Tensor3 K α β γ) : ℕ :=
  flatRank₁ (rotate T)

/-- Rank of the third flattening `γ × (α × β)`. -/
noncomputable def flatRank₃ [Finite α] [Finite β] [Finite γ] (T : Tensor3 K α β γ) : ℕ :=
  flatRank₁ (rotate (rotate T))

theorem flatRank₁_zero [Finite α] [Finite β] [Finite γ] : flatRank₁ (0 : Tensor3 K α β γ) = 0 := by
  have : flat₁ (0 : Tensor3 K α β γ) = 0 := by ext a p; simp [flat₁]
  rw [flatRank₁, this, rank_zero]

theorem flatRank₂_zero [Finite α] [Finite β] [Finite γ] : flatRank₂ (0 : Tensor3 K α β γ) = 0 :=
  flatRank₁_zero

theorem flatRank₃_zero [Finite α] [Finite β] [Finite γ] : flatRank₃ (0 : Tensor3 K α β γ) = 0 :=
  flatRank₁_zero

/-- The first flattening rank does not increase under restriction. -/
theorem flatRank₁_le_of_restricts [Fintype α] [Fintype β] [Fintype γ] [Finite α'] [Finite β']
    [Finite γ']
    {S : Tensor3 K α' β' γ'} {T : Tensor3 K α β γ}
    (h : Restricts S T) : flatRank₁ S ≤ flatRank₁ T := by
  classical
  have := Fintype.ofFinite γ'
  obtain ⟨A, B, C, rfl⟩ := h
  unfold flatRank₁
  rw [flat₁_mode₁, flat₁_mode₂, flat₁_mode₃]
  exact (rank_mul_le_right _ _).trans ((rank_mul_le_left _ _).trans (rank_mul_le_left _ _))

/-- The second flattening rank does not increase under restriction. -/
theorem flatRank₂_le_of_restricts [Fintype α] [Fintype β] [Fintype γ] [Finite α'] [Finite β']
    [Finite γ']
    {S : Tensor3 K α' β' γ'} {T : Tensor3 K α β γ}
    (h : Restricts S T) : flatRank₂ S ≤ flatRank₂ T :=
  flatRank₁_le_of_restricts h.rotate

/-- The third flattening rank does not increase under restriction. -/
theorem flatRank₃_le_of_restricts [Fintype α] [Fintype β] [Fintype γ] [Finite α'] [Finite β']
    [Finite γ']
    {S : Tensor3 K α' β' γ'} {T : Tensor3 K α β γ}
    (h : Restricts S T) : flatRank₃ S ≤ flatRank₃ T :=
  flatRank₁_le_of_restricts h.rotate.rotate

/-! ## Unit tensors -/

/-- The unit tensor `⟨ι⟩ = ∑_{i ∈ ι} e_i ⊗ e_i ⊗ e_i`; `⟨r⟩` is `unitTensor (Fin r)`. -/
def unitTensor (K : Type*) [Field K] (ι : Type*) [DecidableEq ι] : Tensor3 K ι ι ι :=
  fun a b c => if b = a ∧ c = a then 1 else 0

/-- A restriction of `⟨ι⟩` is a sum of `|ι|` simple tensors, with the columns of `A, B, C` as
factors. -/
theorem mode_unitTensor [Fintype ι] [DecidableEq ι] (A : Matrix α ι K) (B : Matrix β ι K)
    (C : Matrix γ ι K) :
    mode₁ A (mode₂ B (mode₃ C (unitTensor K ι))) = fun a b c => ∑ l, A a l * B b l * C c l := by
  funext a b c
  have h₃ (x y : ι) : mode₃ C (unitTensor K ι) x y c = if y = x then C c x else 0 := by
    simp [mode₃, unitTensor, ite_and]
  simp [mode₁, mode₂, h₃, mul_assoc]

theorem rotate_unitTensor [DecidableEq ι] :
    rotate (unitTensor K ι) = unitTensor K ι := by
  funext a b c
  simp only [rotate, unitTensor]
  by_cases h₁ : b = a <;> by_cases h₂ : c = a <;> simp_all [eq_comm]

theorem flatRank₁_unitTensor [Fintype ι] [DecidableEq ι] :
    flatRank₁ (unitTensor K ι) = Fintype.card ι := by
  let M : Matrix (ι × ι) ι K := Matrix.of fun p i => if p.1 = i ∧ p.2 = i then 1 else 0
  have hM : flat₁ (unitTensor K ι) * M = 1 := by
    ext a i
    simp only [flat₁, unitTensor, M, Matrix.mul_apply, Fintype.sum_prod_type, Matrix.of_apply,
      Matrix.one_apply]
    rcases eq_or_ne a i with rfl | h <;> simp [ite_and, *, Ne.symm]
  apply le_antisymm (rank_le_card_height _)
  calc Fintype.card ι = (1 : Matrix ι ι K).rank := rank_one.symm
    _ = (flat₁ (unitTensor K ι) * M).rank := by rw [hM]
    _ ≤ flatRank₁ (unitTensor K ι) := rank_mul_le_left _ _

theorem flatRank₂_unitTensor [Fintype ι] [DecidableEq ι] :
    flatRank₂ (unitTensor K ι) = Fintype.card ι := by
  rw [flatRank₂, rotate_unitTensor, flatRank₁_unitTensor]

theorem flatRank₃_unitTensor [Fintype ι] [DecidableEq ι] :
    flatRank₃ (unitTensor K ι) = Fintype.card ι := by
  rw [flatRank₃, rotate_unitTensor, rotate_unitTensor, flatRank₁_unitTensor]

/-- An injection `ι ↪ κ` gives `⟨ι⟩ ≤ ⟨κ⟩`. -/
theorem restricts_unitTensor_of_injective [Fintype κ] [DecidableEq ι] [DecidableEq κ]
    {f : ι → κ} (hf : Function.Injective f) :
    Restricts (unitTensor K ι) (unitTensor K κ) := by
  let A : Matrix ι κ K := Matrix.of fun i k => if f i = k then 1 else 0
  refine ⟨A, A, A, ?_⟩
  rw [mode_unitTensor]
  funext a b c
  simp only [unitTensor, A, Matrix.of_apply, mul_ite, mul_one, mul_zero]
  by_cases hb : b = a <;> by_cases hc : c = a <;> simp_all [hf.eq_iff, eq_comm]

/-! ## Tensor rank -/

/-- Every tensor is a restriction of the unit tensor on `α × β × γ`. -/
theorem restricts_unitTensor_prod [Fintype α] [Fintype β] [Fintype γ]
    [DecidableEq α] [DecidableEq β] [DecidableEq γ] (T : Tensor3 K α β γ) :
    Restricts T (unitTensor K (α × β × γ)) := by
  let A : Matrix α (α × β × γ) K := Matrix.of fun a l => if a = l.1 then T l.1 l.2.1 l.2.2 else 0
  let B : Matrix β (α × β × γ) K := Matrix.of fun b l => if b = l.2.1 then 1 else 0
  let C : Matrix γ (α × β × γ) K := Matrix.of fun c l => if c = l.2.2 then 1 else 0
  refine ⟨A, B, C, ?_⟩
  rw [mode_unitTensor]
  funext a b c
  simp [A, B, C, Fintype.sum_prod_type]

/-- Every tensor is a restriction of some `⟨r⟩`. -/
theorem exists_restricts_unitTensor [Finite α] [Finite β] [Finite γ] (T : Tensor3 K α β γ) :
    ∃ r, Restricts T (unitTensor K (Fin r)) := by
  classical
  have := Fintype.ofFinite α
  have := Fintype.ofFinite β
  have := Fintype.ofFinite γ
  exact ⟨_, (restricts_unitTensor_prod T).trans
    (restricts_unitTensor_of_injective (Fintype.equivFin (α × β × γ)).injective)⟩

/-- Tensor rank: the least `r` with `T ≤ ⟨r⟩`, i.e. the least number of simple summands.
Defined only for finite index types, where the set is nonempty (`exists_restricts_unitTensor`). -/
noncomputable def tensorRank [Finite α] [Finite β] [Finite γ] (T : Tensor3 K α β γ) : ℕ :=
  sInf {r | Restricts T (unitTensor K (Fin r))}

theorem restricts_unitTensor_tensorRank [Finite α] [Finite β] [Finite γ] (T : Tensor3 K α β γ) :
    Restricts T (unitTensor K (Fin (tensorRank T))) := by
  obtain ⟨r, hr⟩ := exists_restricts_unitTensor T
  exact Nat.sInf_mem (s := {r | Restricts T (unitTensor K (Fin r))}) ⟨r, hr⟩

theorem tensorRank_le [Finite α] [Finite β] [Finite γ] {T : Tensor3 K α β γ} {r : ℕ}
    (h : Restricts T (unitTensor K (Fin r))) : tensorRank T ≤ r :=
  Nat.sInf_le h

/-- Each flattening rank is a lower bound for the tensor rank. -/
theorem flatRank₁_le_tensorRank [Finite α] [Finite β] [Finite γ] (T : Tensor3 K α β γ) :
    flatRank₁ T ≤ tensorRank T := by
  simpa [flatRank₁_unitTensor] using flatRank₁_le_of_restricts (restricts_unitTensor_tensorRank T)

theorem flatRank₂_le_tensorRank [Finite α] [Finite β] [Finite γ] (T : Tensor3 K α β γ) :
    flatRank₂ T ≤ tensorRank T := by
  simpa [flatRank₂_unitTensor] using flatRank₂_le_of_restricts (restricts_unitTensor_tensorRank T)

theorem flatRank₃_le_tensorRank [Finite α] [Finite β] [Finite γ] (T : Tensor3 K α β γ) :
    flatRank₃ T ≤ tensorRank T := by
  simpa [flatRank₃_unitTensor] using flatRank₃_le_of_restricts (restricts_unitTensor_tensorRank T)

/-- Tensor rank does not increase under restriction. -/
theorem tensorRank_le_of_restricts [Fintype α] [Fintype β] [Fintype γ] [Finite α'] [Finite β']
    [Finite γ']
    {S : Tensor3 K α' β' γ'} {T : Tensor3 K α β γ} (h : Restricts S T) :
    tensorRank S ≤ tensorRank T :=
  tensorRank_le (h.trans (restricts_unitTensor_tensorRank T))

theorem tensorRank_zero [Finite α] [Finite β] [Finite γ] :
    tensorRank (0 : Tensor3 K α β γ) = 0 := by
  refine Nat.eq_zero_of_le_zero (tensorRank_le ⟨0, 0, 0, ?_⟩)
  funext a b c
  simp [mode₁]

/-- `⟨r⟩ ≤ ⟨s⟩ ↔ r ≤ s`. -/
theorem restricts_unitTensor_iff {r s : ℕ} :
    Restricts (unitTensor K (Fin r)) (unitTensor K (Fin s)) ↔ r ≤ s := by
  constructor
  · intro h
    simpa [flatRank₁_unitTensor] using flatRank₁_le_of_restricts h
  · intro h
    exact restricts_unitTensor_of_injective (Fin.castLE_injective h)

/-- `R(⟨r⟩) = r`. -/
theorem tensorRank_unitTensor (r : ℕ) : tensorRank (unitTensor K (Fin r)) = r := by
  apply le_antisymm (tensorRank_le (Restricts.refl _))
  simpa [flatRank₁_unitTensor] using flatRank₁_le_tensorRank (unitTensor K (Fin r))

/-! ## Simple tensors -/

/-- The simple tensor `u ⊗ v ⊗ w`. -/
def simpleTensor (u : α → K) (v : β → K) (w : γ → K) : Tensor3 K α β γ :=
  fun a b c => u a * v b * w c

/-- A simple tensor is a restriction of `⟨1⟩`. -/
theorem restricts_simpleTensor (u : α → K) (v : β → K) (w : γ → K) :
    Restricts (simpleTensor u v w) (unitTensor K (Fin 1)) := by
  refine ⟨Matrix.of fun a _ => u a, Matrix.of fun b _ => v b, Matrix.of fun c _ => w c, ?_⟩
  rw [mode_unitTensor]
  funext a b c
  simp [simpleTensor]

theorem tensorRank_simpleTensor_le [Finite α] [Finite β] [Finite γ]
    (u : α → K) (v : β → K) (w : γ → K) :
    tensorRank (simpleTensor u v w) ≤ 1 :=
  tensorRank_le (restricts_simpleTensor u v w)

theorem flatRank₁_simpleTensor_le [Finite α] [Finite β] [Finite γ]
    (u : α → K) (v : β → K) (w : γ → K) :
    flatRank₁ (simpleTensor u v w) ≤ 1 := by
  have : flat₁ (simpleTensor u v w) = Matrix.vecMulVec u (fun p : β × γ => v p.1 * w p.2) := by
    ext a p
    simp [flat₁, simpleTensor, Matrix.vecMulVec_apply, mul_assoc]
  rw [flatRank₁, this]
  exact rank_vecMulVec_le _ _

/-- `⟨2⟩` (the GHZ tensor) is not a restriction of any simple tensor. -/
theorem not_restricts_unitTensor_two_simpleTensor [Fintype α] [Fintype β] [Fintype γ]
    (u : α → K) (v : β → K) (w : γ → K) :
    ¬ Restricts (unitTensor K (Fin 2)) (simpleTensor u v w) := by
  intro h
  have h₁ := flatRank₁_le_of_restricts h
  rw [flatRank₁_unitTensor, Fintype.card_fin] at h₁
  have h₂ := flatRank₁_simpleTensor_le u v w
  omega

/-! ## The W tensor -/

/-- `W = e₁⊗e₀⊗e₀ + e₀⊗e₁⊗e₀ + e₀⊗e₀⊗e₁`. -/
def wTensor (K : Type*) [Field K] : Tensor3 K (Fin 2) (Fin 2) (Fin 2) :=
  fun a b c => if a.val + b.val + c.val = 1 then 1 else 0

theorem rotate_wTensor : rotate (wTensor K) = wTensor K := by
  funext a b c
  simp only [rotate, wTensor]
  congr 1
  apply propext
  omega

theorem flatRank₁_wTensor : flatRank₁ (wTensor K) = 2 := by
  let M : Matrix (Fin 2 × Fin 2) (Fin 2) K :=
    Matrix.of fun p i => if (p = (1, 0) ∧ i = 0) ∨ (p = (0, 0) ∧ i = 1) then 1 else 0
  have hM : flat₁ (wTensor K) * M = 1 := by
    ext a i
    fin_cases a <;> fin_cases i <;>
      simp [flat₁, wTensor, M, Matrix.mul_apply]
  apply le_antisymm (by simpa [flatRank₁] using rank_le_card_height (flat₁ (wTensor K)))
  calc 2 = (1 : Matrix (Fin 2) (Fin 2) K).rank := by simp
    _ = (flat₁ (wTensor K) * M).rank := by rw [hM]
    _ ≤ flatRank₁ (wTensor K) := rank_mul_le_left _ _

theorem flatRank₂_wTensor : flatRank₂ (wTensor K) = 2 := by
  rw [flatRank₂, rotate_wTensor, flatRank₁_wTensor]

theorem flatRank₃_wTensor : flatRank₃ (wTensor K) = 2 := by
  rw [flatRank₃, rotate_wTensor, rotate_wTensor, flatRank₁_wTensor]

/-- `W ≤ ⟨3⟩`: three simple summands. -/
theorem restricts_wTensor_unitTensor_three :
    Restricts (wTensor K) (unitTensor K (Fin 3)) := by
  let A : Matrix (Fin 2) (Fin 3) K := !![0, 1, 1; 1, 0, 0]
  let B : Matrix (Fin 2) (Fin 3) K := !![1, 0, 1; 0, 1, 0]
  let C : Matrix (Fin 2) (Fin 3) K := !![1, 1, 0; 0, 0, 1]
  refine ⟨A, B, C, ?_⟩
  rw [mode_unitTensor]
  funext a b c
  fin_cases a <;> fin_cases b <;> fin_cases c <;>
    simp [A, B, C, wTensor, Fin.sum_univ_succ]

/-- `2 ≤ R(W) ≤ 3`. -/
theorem two_le_tensorRank_wTensor : 2 ≤ tensorRank (wTensor K) := by
  simpa [flatRank₁_wTensor] using flatRank₁_le_tensorRank (wTensor K)

theorem tensorRank_wTensor_le_three : tensorRank (wTensor K) ≤ 3 :=
  tensorRank_le restricts_wTensor_unitTensor_three

end ATNP
