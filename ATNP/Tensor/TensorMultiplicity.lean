module

public import ATNP.Tensor.ArithmeticTensorSpectrum
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.Algebra.BigOperators.Fin

@[expose] public section

/-!
# Minor divisibility of integer tensors (Month 09 · Week 03, main line A, P56)

Tensor layer. Imports only `ATNP.Tensor.ArithmeticTensorSpectrum` (frozen, unmodified) and
Mathlib. No `ATNP.NumberTheory.*`, no `ζ`, no Frobenius, no Dwork / Artin–Hasse coefficients,
no external code.

* **Minor weight.** `MinorDvd d r M`: `d` divides every `r × r` minor of an integer matrix.
  With `d = p ^ k` this is `w_p^{(r)}(M) ≥ k`, where `w_p^{(r)}(M) = min v_p(det)` over the
  `r × r` minors; the value `∞` (all minors zero) is `MinorDvd 0 r M`
  (`minorDvd_zero_iff_forall_pow`). Degenerate sizes: `r = 0` gives `d ∣ 1`
  (`minorDvd_size_zero_iff`); `r > |rows|` is vacuous (`minorDvd_of_card_lt`). It passes to
  submatrices and from `r` to `r + 1` (`MinorDvd.submatrix`, `MinorDvd.mono`), and relabelling
  rows and columns does not change it (`minorDvd_submatrix_equiv_iff`).
* **Cauchy–Binet (unsummed).** `det (X * Y)` is a combination of `r × r` minors of `X`
  (`det_mul_eq_sum_fun`); hence minor divisibility survives integer multiplication on both
  sides (`MinorDvd.mul_mul`) and integer restriction of tensors on all three flattenings
  (`IntRestricts.minorDvd₁/₂/₃`). Entry divisibility by `d` gives minor divisibility by
  `d ^ r` (`minorDvd_pow_of_dvd_entries`); the converse fails (`minorDvd_zero_ones`).
* **What it measures.** Over a field, `rank < r` iff every `r × r` minor vanishes
  (`rank_lt_iff_det_eq_zero`). Hence the rank mod `p` is below the rank over `ℚ` iff `p`
  divides all minors of size the `ℚ`-rank (`rank_map_zmod_lt_rank_map_rat_iff`), and the same
  for the three flattening ranks (`flatRank₁_castT_zmod_lt_iff_minorDvd`, …). This is a
  reduction-and-rank-drop statement; it does not go through Frobenius or Dwork.
* **Counterexamples.** An entry divisible by `p` with no change of flattening rank
  (`flatRank₁_localDvdTensor_eq`); entrywise `p`-th powers do not change the reduction
  (`castT_zmod_pow`); `p · T` keeps the `ℚ`-rank and reduces to `0`.
* **Labels.** Base-`p` digits as a label space (`digitEncode`), injective; without the
  digit bound the map collides (`digit_collision`).

Nothing here is a Strassen spectral point, an asymptotic statement, or an entropy. No claim
about `ζ`, zeros, Weil positivity or RH.
-/

namespace ATNP

open Matrix

variable {m n o q : Type*}

/-! ## Cauchy–Binet expansion (unsummed) -/

theorem det_mul_eq_sum_fun {R : Type*} [CommRing R] [Fintype n] {r : ℕ}
    (X : Matrix (Fin r) n R) (Y : Matrix n (Fin r) R) :
    (X * Y).det = ∑ f : Fin r → n, (∏ i, Y (f i) i) * (X.submatrix id f).det := by
  classical
  set v : Fin r → n → (Fin r → R) := fun i k => Y k i • fun j => X j k with hv
  have hrow : ((X * Y)ᵀ : Fin r → Fin r → R) = fun i => ∑ k, v i k := by
    funext i j
    simp [hv, Matrix.mul_apply, Finset.sum_apply, mul_comm]
  have h1 : (X * Y).det = detRowAlternating (fun i => ∑ k, v i k) := by
    rw [← det_transpose, ← hrow]
    rfl
  have h2 := (detRowAlternating (n := Fin r) (R := R)).toMultilinearMap.map_sum v
  rw [h1]
  refine h2.trans (Finset.sum_congr rfl fun f _ => ?_)
  have h3 := (detRowAlternating (n := Fin r) (R := R)).toMultilinearMap.map_smul_univ
    (fun i => Y (f i) i) (fun i j => X j (f i))
  refine h3.trans ?_
  rw [smul_eq_mul, ← det_transpose (X.submatrix id f)]
  rfl

/-! ## Minor divisibility -/

/-- `d` divides every `r × r` minor of `M` (rows `f`, columns `g`, repetitions allowed). -/
def MinorDvd (d : ℤ) (r : ℕ) (M : Matrix m n ℤ) : Prop :=
  ∀ (f : Fin r → m) (g : Fin r → n), d ∣ (M.submatrix f g).det

theorem minorDvd_zero_iff {r : ℕ} {M : Matrix m n ℤ} :
    MinorDvd 0 r M ↔ ∀ (f : Fin r → m) (g : Fin r → n), (M.submatrix f g).det = 0 := by
  simp [MinorDvd]

theorem minorDvd_size_zero_iff {d : ℤ} {M : Matrix m n ℤ} : MinorDvd d 0 M ↔ d ∣ 1 := by
  simp [MinorDvd]

theorem minorDvd_of_card_lt [Fintype m] {d : ℤ} {r : ℕ} {M : Matrix m n ℤ}
    (hr : Fintype.card m < r) : MinorDvd d r M := by
  intro f g
  have hf : ¬ Function.Injective f := fun hinj => by
    have := Fintype.card_le_of_injective f hinj
    simp at this
    omega
  simp only [Function.Injective, not_forall] at hf
  obtain ⟨i, j, hij, hne⟩ := hf
  rw [det_zero_of_row_eq hne (by ext k; simp [hij])]
  exact dvd_zero d

theorem MinorDvd.dvd {d e : ℤ} {r : ℕ} {M : Matrix m n ℤ} (h : MinorDvd d r M) (hed : e ∣ d) :
    MinorDvd e r M := fun f g => hed.trans (h f g)

/-- Minor divisibility passes to any submatrix (rows `e₁`, columns `e₂`). -/
theorem MinorDvd.submatrix {m' n' : Type*} {d : ℤ} {r : ℕ} {M : Matrix m n ℤ}
    (h : MinorDvd d r M) (e₁ : m' → m) (e₂ : n' → n) : MinorDvd d r (M.submatrix e₁ e₂) :=
  fun f g => h (e₁ ∘ f) (e₂ ∘ g)

/-- Relabelling rows and columns does not change minor divisibility. -/
theorem minorDvd_submatrix_equiv_iff {m' n' : Type*} {d : ℤ} {r : ℕ} {M : Matrix m n ℤ}
    (e₁ : m' ≃ m) (e₂ : n' ≃ n) : MinorDvd d r (M.submatrix e₁ e₂) ↔ MinorDvd d r M := by
  refine ⟨fun h => ?_, fun h => h.submatrix e₁ e₂⟩
  have := h.submatrix e₁.symm e₂.symm
  simpa [submatrix_submatrix] using this

/-- Laplace expansion: divisibility of all `r × r` minors gives it for `(r + 1) × (r + 1)`. -/
theorem MinorDvd.succ {d : ℤ} {r : ℕ} {M : Matrix m n ℤ} (h : MinorDvd d r M) :
    MinorDvd d (r + 1) M := by
  intro f g
  rw [det_succ_row_zero]
  refine Finset.dvd_sum fun j _ => dvd_mul_of_dvd_right ?_ _
  exact h (f ∘ Fin.succ) (g ∘ j.succAbove)

theorem MinorDvd.mono {d : ℤ} {r s : ℕ} {M : Matrix m n ℤ} (h : MinorDvd d r M) (hrs : r ≤ s) :
    MinorDvd d s M := by
  induction hrs with
  | refl => exact h
  | step _ ih => exact ih.succ

/-- The degenerate weight `∞`: all minors vanish iff they are divisible by every `p ^ k`. -/
theorem minorDvd_zero_iff_forall_pow {p : ℕ} (hp : 1 < p) {r : ℕ} {M : Matrix m n ℤ} :
    MinorDvd 0 r M ↔ ∀ k : ℕ, MinorDvd ((p : ℤ) ^ k) r M := by
  refine ⟨fun h k => h.dvd (dvd_zero _), fun h f g => ?_⟩
  set x := (M.submatrix f g).det
  have hx := h x.natAbs f g
  rw [zero_dvd_iff]
  refine Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hx ?_
  rw [Int.natAbs_pow, Int.natAbs_natCast]
  exact Nat.lt_pow_self hp

theorem submatrix_mul_submatrix [Fintype n] (X : Matrix m n ℤ) (Y : Matrix n o ℤ)
    {r : ℕ} (f : Fin r → m) (g : Fin r → o) :
    (X * Y).submatrix f g = X.submatrix f id * Y.submatrix id g := by
  ext i j
  simp [Matrix.mul_apply]

theorem MinorDvd.mul_right [Fintype n] {d : ℤ} {r : ℕ} {X : Matrix m n ℤ}
    (h : MinorDvd d r X) (Y : Matrix n o ℤ) : MinorDvd d r (X * Y) := by
  intro f g
  rw [submatrix_mul_submatrix, det_mul_eq_sum_fun]
  exact Finset.dvd_sum fun k _ => dvd_mul_of_dvd_right (h f k) _

theorem MinorDvd.transpose {d : ℤ} {r : ℕ} {M : Matrix m n ℤ} (h : MinorDvd d r M) :
    MinorDvd d r Mᵀ := by
  intro f g
  have : Mᵀ.submatrix f g = (M.submatrix g f)ᵀ := by ext; rfl
  rw [this, det_transpose]
  exact h g f

theorem MinorDvd.mul_left [Fintype n] {d : ℤ} {r : ℕ} {Y : Matrix n o ℤ}
    (h : MinorDvd d r Y) (X : Matrix m n ℤ) : MinorDvd d r (X * Y) := by
  have := (h.transpose.mul_right Xᵀ).transpose
  rwa [← transpose_mul, transpose_transpose] at this

theorem MinorDvd.mul_mul [Fintype n] [Fintype o] {d : ℤ} {r : ℕ} {M : Matrix n o ℤ}
    (h : MinorDvd d r M) (X : Matrix m n ℤ) (Y : Matrix o q ℤ) :
    MinorDvd d r (X * M * Y) :=
  (h.mul_left X).mul_right Y

/-- Entrywise divisibility by `d` gives divisibility of every `r × r` minor by `d ^ r`. -/
theorem minorDvd_pow_of_dvd_entries {d : ℤ} {M : Matrix m n ℤ} (h : ∀ i j, d ∣ M i j) (r : ℕ) :
    MinorDvd (d ^ r) r M := by
  intro f g
  rw [det_apply]
  refine Finset.dvd_sum fun σ _ => ?_
  rw [Units.smul_def, smul_eq_mul]
  refine dvd_mul_of_dvd_right ?_ _
  have : d ^ r = ∏ _i : Fin r, d := by simp
  rw [this]
  exact Finset.prod_dvd_prod_of_dvd _ _ fun i _ => h _ _

/-! ## Rank over a field and nonvanishing minors -/

theorem exists_linearIndependent_rows {K : Type*} [Field K] [Finite m] [Finite n]
    (A : Matrix m n K) {r : ℕ} (hr : r ≤ A.rank) :
    ∃ f : Fin r → m, LinearIndependent K (A.submatrix f id).row := by
  have := Fintype.ofFinite m
  have := Fintype.ofFinite n
  obtain ⟨κ, a, ha, hspan, hli⟩ := exists_linearIndependent' K A.row
  have : Finite κ := Finite.of_injective a ha
  let _ := Fintype.ofFinite κ
  have hcard : Fintype.card κ = A.rank := by
    rw [← A.finrank_span_range_row, ← hspan]
    exact linearIndependent_iff_card_eq_finrank_span.mp hli
  let e : Fin r ↪ κ :=
    (Fin.castLEEmb (hr.trans hcard.ge)).trans (Fintype.equivFin κ).symm.toEmbedding
  exact ⟨a ∘ e, hli.comp e e.injective⟩

theorem le_rank_iff_exists_det_ne_zero {K : Type*} [Field K] [Finite m] [Finite n]
    (A : Matrix m n K) (r : ℕ) :
    r ≤ A.rank ↔ ∃ (f : Fin r → m) (g : Fin r → n), (A.submatrix f g).det ≠ 0 := by
  have := Fintype.ofFinite m
  have := Fintype.ofFinite n
  constructor
  · intro hr
    obtain ⟨f, hf⟩ := exists_linearIndependent_rows A hr
    have hB : (A.submatrix f id)ᵀ.rank = r := by
      rw [rank_transpose, hf.rank_matrix, Fintype.card_fin]
    obtain ⟨g, hg⟩ := exists_linearIndependent_rows (A.submatrix f id)ᵀ hB.ge
    have hu := linearIndependent_row_iff_isUnit.mp hg
    have heq : ((A.submatrix f id)ᵀ.submatrix g id) = (A.submatrix f g)ᵀ := by ext; rfl
    rw [heq, isUnit_transpose, isUnit_iff_isUnit_det] at hu
    exact ⟨f, g, hu.ne_zero⟩
  · rintro ⟨f, g, h⟩
    have hu : IsUnit (A.submatrix f g) := (isUnit_iff_isUnit_det _).mpr (isUnit_iff_ne_zero.mpr h)
    have := rank_of_isUnit (A.submatrix f g) hu
    rw [Fintype.card_fin] at this
    exact this ▸ rank_submatrix_le A f g

theorem rank_lt_iff_det_eq_zero {K : Type*} [Field K] [Finite m] [Finite n]
    (A : Matrix m n K) (r : ℕ) :
    A.rank < r ↔ ∀ (f : Fin r → m) (g : Fin r → n), (A.submatrix f g).det = 0 := by
  rw [← not_le, le_rank_iff_exists_det_ne_zero]
  push Not
  rfl

/-! ## Reduction mod `p` and over `ℚ` -/

theorem rank_map_zmod_lt_iff [Finite m] [Finite n] (p : ℕ) [Fact p.Prime] (M : Matrix m n ℤ)
    (r : ℕ) : (M.map (Int.castRingHom (ZMod p))).rank < r ↔ MinorDvd p r M := by
  refine (rank_lt_iff_det_eq_zero (K := ZMod p) _ r).trans
    (forall_congr' fun f => forall_congr' fun g => ?_)
  have hd : ((M.submatrix f g).map (Int.castRingHom (ZMod p))).det =
      Int.castRingHom (ZMod p) (M.submatrix f g).det := (RingHom.map_det _ _).symm
  rw [submatrix_map, hd, eq_intCast, ZMod.intCast_zmod_eq_zero_iff_dvd]

theorem rank_map_rat_lt_iff [Finite m] [Finite n] (M : Matrix m n ℤ) (r : ℕ) :
    (M.map (Int.castRingHom ℚ)).rank < r ↔ MinorDvd 0 r M := by
  refine (rank_lt_iff_det_eq_zero (K := ℚ) _ r).trans ?_
  rw [minorDvd_zero_iff]
  refine forall_congr' fun f => forall_congr' fun g => ?_
  have hd : ((M.submatrix f g).map (Int.castRingHom ℚ)).det =
      Int.castRingHom ℚ (M.submatrix f g).det := (RingHom.map_det _ _).symm
  rw [submatrix_map, hd, eq_intCast, Int.cast_eq_zero]

/-- Reduction mod `p` never increases the rank. -/
theorem rank_map_zmod_le_rank_map_rat [Finite m] [Finite n] (p : ℕ) [Fact p.Prime]
    (M : Matrix m n ℤ) :
    (M.map (Int.castRingHom (ZMod p))).rank ≤ (M.map (Int.castRingHom ℚ)).rank := by
  have h := (rank_map_rat_lt_iff M ((M.map (Int.castRingHom ℚ)).rank + 1)).mp (Nat.lt_succ_self _)
  have := (rank_map_zmod_lt_iff p M _).mpr (h.dvd (dvd_zero _))
  omega

/-- **Local divisibility ⇔ rank drop.** With `r` the rank over `ℚ`, the rank mod `p` is strictly
smaller iff `p` divides every `r × r` minor. -/
theorem rank_map_zmod_lt_rank_map_rat_iff [Finite m] [Finite n] (p : ℕ) [Fact p.Prime]
    (M : Matrix m n ℤ) :
    (M.map (Int.castRingHom (ZMod p))).rank < (M.map (Int.castRingHom ℚ)).rank ↔
      MinorDvd p (M.map (Int.castRingHom ℚ)).rank M :=
  rank_map_zmod_lt_iff p M _

/-! ## Integer tensors -/

variable {α β γ α' β' γ' : Type*}

/-- First integer flattening `α × (β × γ)`. -/
def iflat₁ (T : Tensor3 ℤ α β γ) : Matrix α (β × γ) ℤ := Matrix.of fun a q => T a q.1 q.2

/-- Second integer flattening `β × (γ × α)` (the frozen `flatRank₂` convention). -/
def iflat₂ (T : Tensor3 ℤ α β γ) : Matrix β (γ × α) ℤ := Matrix.of fun b q => T q.2 b q.1

/-- Third integer flattening `γ × (α × β)` (the frozen `flatRank₃` convention). -/
def iflat₃ (T : Tensor3 ℤ α β γ) : Matrix γ (α × β) ℤ := Matrix.of fun c q => T q.1 q.2 c

/-- Entrywise cast of an integer tensor to a field. -/
def castT (K : Type*) [Field K] (T : Tensor3 ℤ α β γ) : Tensor3 K α β γ :=
  fun a b c => (T a b c : K)

theorem flatRank₁_castT (K : Type*) [Field K] [Finite α] [Finite β] [Finite γ]
    (T : Tensor3 ℤ α β γ) : flatRank₁ (castT K T) = ((iflat₁ T).map (Int.castRingHom K)).rank :=
  rfl

theorem flatRank₂_castT (K : Type*) [Field K] [Finite α] [Finite β] [Finite γ]
    (T : Tensor3 ℤ α β γ) : flatRank₂ (castT K T) = ((iflat₂ T).map (Int.castRingHom K)).rank :=
  rfl

theorem flatRank₃_castT (K : Type*) [Field K] [Finite α] [Finite β] [Finite γ]
    (T : Tensor3 ℤ α β γ) : flatRank₃ (castT K T) = ((iflat₃ T).map (Int.castRingHom K)).rank :=
  rfl

/-- Integer restriction `(A ⊗ B ⊗ C) T`. -/
def iRestrict [Fintype α] [Fintype β] [Fintype γ] (A : Matrix α' α ℤ) (B : Matrix β' β ℤ)
    (C : Matrix γ' γ ℤ) (T : Tensor3 ℤ α β γ) : Tensor3 ℤ α' β' γ' :=
  fun a' b' c' => ∑ a, ∑ b, ∑ c, A a' a * B b' b * C c' c * T a b c

/-- `S` is an integer restriction of `T`. -/
def IntRestricts [Fintype α] [Fintype β] [Fintype γ] (S : Tensor3 ℤ α' β' γ')
    (T : Tensor3 ℤ α β γ) : Prop :=
  ∃ (A : Matrix α' α ℤ) (B : Matrix β' β ℤ) (C : Matrix γ' γ ℤ), S = iRestrict A B C T

theorem iflat₁_iRestrict [Fintype α] [Fintype β] [Fintype γ] (A : Matrix α' α ℤ)
    (B : Matrix β' β ℤ) (C : Matrix γ' γ ℤ) (T : Tensor3 ℤ α β γ) :
    iflat₁ (iRestrict A B C T) =
      A * iflat₁ T * Matrix.of fun (q : β × γ) (q' : β' × γ') => B q'.1 q.1 * C q'.2 q.2 := by
  ext a' ⟨b', c'⟩
  simp only [iflat₁, iRestrict, Matrix.of_apply, Matrix.mul_apply, Fintype.sum_prod_type,
    Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun a _ => ?_
  ring

theorem iflat₂_iRestrict [Fintype α] [Fintype β] [Fintype γ] (A : Matrix α' α ℤ)
    (B : Matrix β' β ℤ) (C : Matrix γ' γ ℤ) (T : Tensor3 ℤ α β γ) :
    iflat₂ (iRestrict A B C T) =
      B * iflat₂ T * Matrix.of fun (q : γ × α) (q' : γ' × α') => C q'.1 q.1 * A q'.2 q.2 := by
  ext b' ⟨c', a'⟩
  simp only [iflat₂, iRestrict, Matrix.of_apply, Matrix.mul_apply, Fintype.sum_prod_type,
    Finset.sum_mul]
  have e : ∀ a, ∑ b, ∑ c, A a' a * B b' b * C c' c * T a b c =
      ∑ c, ∑ b, B b' b * T a b c * (C c' c * A a' a) := fun a => by
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun b _ => by ring
  simp only [e]
  rw [Finset.sum_comm]

theorem iflat₃_iRestrict [Fintype α] [Fintype β] [Fintype γ] (A : Matrix α' α ℤ)
    (B : Matrix β' β ℤ) (C : Matrix γ' γ ℤ) (T : Tensor3 ℤ α β γ) :
    iflat₃ (iRestrict A B C T) =
      C * iflat₃ T * Matrix.of fun (q : α × β) (q' : α' × β') => A q'.1 q.1 * B q'.2 q.2 := by
  ext c' ⟨a', b'⟩
  simp only [iflat₃, iRestrict, Matrix.of_apply, Matrix.mul_apply, Fintype.sum_prod_type,
    Finset.sum_mul]
  exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ =>
    Finset.sum_congr rfl fun c _ => by ring

theorem IntRestricts.minorDvd₁ [Fintype α] [Fintype β] [Fintype γ]
    {S : Tensor3 ℤ α' β' γ'} {T : Tensor3 ℤ α β γ}
    (h : IntRestricts S T) {d : ℤ} {r : ℕ} (hT : MinorDvd d r (iflat₁ T)) :
    MinorDvd d r (iflat₁ S) := by
  obtain ⟨A, B, C, rfl⟩ := h
  rw [iflat₁_iRestrict]
  exact hT.mul_mul _ _

theorem IntRestricts.minorDvd₂ [Fintype α] [Fintype β] [Fintype γ]
    {S : Tensor3 ℤ α' β' γ'} {T : Tensor3 ℤ α β γ}
    (h : IntRestricts S T) {d : ℤ} {r : ℕ} (hT : MinorDvd d r (iflat₂ T)) :
    MinorDvd d r (iflat₂ S) := by
  obtain ⟨A, B, C, rfl⟩ := h
  rw [iflat₂_iRestrict]
  exact hT.mul_mul _ _

theorem IntRestricts.minorDvd₃ [Fintype α] [Fintype β] [Fintype γ]
    {S : Tensor3 ℤ α' β' γ'} {T : Tensor3 ℤ α β γ}
    (h : IntRestricts S T) {d : ℤ} {r : ℕ} (hT : MinorDvd d r (iflat₃ T)) :
    MinorDvd d r (iflat₃ S) := by
  obtain ⟨A, B, C, rfl⟩ := h
  rw [iflat₃_iRestrict]
  exact hT.mul_mul _ _

/-! ## Flattening ranks: reduction mod `p` against `ℚ` -/

section Reduction

variable [Finite α] [Finite β] [Finite γ] (p : ℕ) [Fact p.Prime] (T : Tensor3 ℤ α β γ)

theorem flatRank₁_castT_zmod_lt_iff (r : ℕ) :
    flatRank₁ (castT (ZMod p) T) < r ↔ MinorDvd p r (iflat₁ T) := by
  rw [flatRank₁_castT]
  exact rank_map_zmod_lt_iff p _ r

theorem flatRank₂_castT_zmod_lt_iff (r : ℕ) :
    flatRank₂ (castT (ZMod p) T) < r ↔ MinorDvd p r (iflat₂ T) := by
  rw [flatRank₂_castT]
  exact rank_map_zmod_lt_iff p _ r

theorem flatRank₃_castT_zmod_lt_iff (r : ℕ) :
    flatRank₃ (castT (ZMod p) T) < r ↔ MinorDvd p r (iflat₃ T) := by
  rw [flatRank₃_castT]
  exact rank_map_zmod_lt_iff p _ r

theorem flatRank₁_castT_zmod_le : flatRank₁ (castT (ZMod p) T) ≤ flatRank₁ (castT ℚ T) := by
  rw [flatRank₁_castT, flatRank₁_castT]
  exact rank_map_zmod_le_rank_map_rat p _

theorem flatRank₂_castT_zmod_le : flatRank₂ (castT (ZMod p) T) ≤ flatRank₂ (castT ℚ T) := by
  rw [flatRank₂_castT, flatRank₂_castT]
  exact rank_map_zmod_le_rank_map_rat p _

theorem flatRank₃_castT_zmod_le : flatRank₃ (castT (ZMod p) T) ≤ flatRank₃ (castT ℚ T) := by
  rw [flatRank₃_castT, flatRank₃_castT]
  exact rank_map_zmod_le_rank_map_rat p _

/-- **Local divisibility ⇔ flattening-rank drop.** -/
theorem flatRank₁_castT_zmod_lt_iff_minorDvd :
    flatRank₁ (castT (ZMod p) T) < flatRank₁ (castT ℚ T) ↔
      MinorDvd p (flatRank₁ (castT ℚ T)) (iflat₁ T) :=
  flatRank₁_castT_zmod_lt_iff p T _

theorem flatRank₂_castT_zmod_lt_iff_minorDvd :
    flatRank₂ (castT (ZMod p) T) < flatRank₂ (castT ℚ T) ↔
      MinorDvd p (flatRank₂ (castT ℚ T)) (iflat₂ T) :=
  flatRank₂_castT_zmod_lt_iff p T _

theorem flatRank₃_castT_zmod_lt_iff_minorDvd :
    flatRank₃ (castT (ZMod p) T) < flatRank₃ (castT ℚ T) ↔
      MinorDvd p (flatRank₃ (castT ℚ T)) (iflat₃ T) :=
  flatRank₃_castT_zmod_lt_iff p T _

end Reduction

/-! ## Degenerate cases and counterexamples -/

/-- Entrywise `p`-th powers do not change the reduction mod `p`. -/
theorem castT_zmod_pow (p : ℕ) [Fact p.Prime] (T : Tensor3 ℤ α β γ) :
    castT (ZMod p) (fun a b c => T a b c ^ p) = castT (ZMod p) T := by
  funext a b c
  simp [castT, ZMod.pow_card]

/-- Multiplying by `p` kills the reduction mod `p`. -/
theorem castT_zmod_natCast_mul (p : ℕ) [Fact p.Prime] (T : Tensor3 ℤ α β γ) :
    castT (ZMod p) (fun a b c => (p : ℤ) * T a b c) = 0 := by
  funext a b c
  simp [castT]

/-- Multiplying by a nonzero integer does not change the first flattening rank over `ℚ`. -/
theorem flatRank₁_castT_rat_mul [Finite α] [Finite β] [Finite γ] {k : ℤ}
    (hk : k ≠ 0) (T : Tensor3 ℤ α β γ) :
    flatRank₁ (castT ℚ (fun a b c => k * T a b c)) = flatRank₁ (castT ℚ T) := by
  classical
  have := Fintype.ofFinite α
  have h : flat₁ (castT ℚ (fun a b c => k * T a b c)) =
      ((k : ℚ) • (1 : Matrix α α ℚ)) * flat₁ (castT ℚ T) := by
    ext a q
    simp [flat₁, castT]
  rw [flatRank₁, flatRank₁, h]
  refine rank_mul_eq_right_of_det_ne_zero _ _ ?_
  rw [det_smul, det_one, mul_one]
  exact pow_ne_zero _ (by exact_mod_cast hk)

/-- All `r × r` minors (`r ≥ 2`) of the all-ones matrix vanish, while no entry is divisible by a
prime: minor divisibility is not entry divisibility. -/
theorem minorDvd_zero_ones {r : ℕ} (hr : 2 ≤ r) :
    MinorDvd 0 r (Matrix.of fun (_ : m) (_ : n) => (1 : ℤ)) := by
  intro f g
  rw [zero_dvd_iff]
  refine det_zero_of_row_eq (i := ⟨0, by omega⟩) (j := ⟨1, by omega⟩) (by simp) ?_
  ext k
  simp

theorem not_natCast_dvd_one {p : ℕ} (hp : p.Prime) : ¬ (p : ℤ) ∣ 1 := by
  intro h
  have := Int.eq_one_of_dvd_one (by positivity) h
  exact hp.one_lt.ne' (by exact_mod_cast this)

/-- The tensor `T₀ 0 0 0 = p`, `T₀ 0 0 1 = 1` on `1 × 1 × 2`: one entry is divisible by `p`. -/
def localDvdTensor (p : ℕ) : Tensor3 ℤ (Fin 1) (Fin 1) (Fin 2) := fun _ _ c => ![(p : ℤ), 1] c

theorem localDvdTensor_dvd (p : ℕ) : (p : ℤ) ∣ localDvdTensor p 0 0 0 := by
  simp [localDvdTensor]

theorem flatRank₁_castT_localDvdTensor (K : Type*) [Field K] (p : ℕ) :
    flatRank₁ (castT K (localDvdTensor p)) = 1 := by
  rw [flatRank₁_castT]
  refine le_antisymm ?_ ?_
  · simpa using rank_le_card_height ((iflat₁ (localDvdTensor p)).map (Int.castRingHom K))
  · refine (le_rank_iff_exists_det_ne_zero _ 1).mpr ⟨fun _ => 0, fun _ => (0, 1), ?_⟩
    simp [iflat₁, localDvdTensor]

/-- **Local divisibility without a change of measurement.** An entry of `T₀` is divisible by `p`,
yet the first flattening rank is the same mod `p` and over `ℚ`. -/
theorem flatRank₁_localDvdTensor_eq (p : ℕ) [Fact p.Prime] :
    flatRank₁ (castT (ZMod p) (localDvdTensor p)) = flatRank₁ (castT ℚ (localDvdTensor p)) := by
  rw [flatRank₁_castT_localDvdTensor, flatRank₁_castT_localDvdTensor]

/-! ## Digit encoding -/

/-- Base-`p` digits of length `r + 1` as a label space. -/
def digitEncode (p r : ℕ) : (Fin (r + 1) → Fin p) ≃ Fin (p ^ (r + 1)) := finFunctionFinEquiv

theorem digitEncode_val (p r : ℕ) (a : Fin (r + 1) → Fin p) :
    (digitEncode p r a : ℕ) = ∑ i, (a i : ℕ) * p ^ (i : ℕ) :=
  finFunctionFinEquiv_apply a

theorem digitEncode_injective (p r : ℕ) : Function.Injective (digitEncode p r) :=
  (digitEncode p r).injective

/-- Without the bound `aⱼ < p` the digit map collides: `p · 1 = 1 · p`. -/
theorem digit_collision (p : ℕ) :
    ∑ i : Fin 2, (![p, 0] i) * p ^ (i : ℕ) = ∑ i : Fin 2, (![0, 1] i) * p ^ (i : ℕ) := by
  simp [Fin.sum_univ_two]

end ATNP
