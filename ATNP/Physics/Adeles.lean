module

public import ATNP.Physics.Padic
public import Mathlib.NumberTheory.NumberField.AdeleRing
public import Mathlib.NumberTheory.NumberField.Completion.InfinitePlace
public import Mathlib.NumberTheory.NumberField.FiniteAdeleRing
public import Mathlib.NumberTheory.NumberField.InfiniteAdeleRing
public import Mathlib.NumberTheory.Ostrowski
public import Mathlib.NumberTheory.Padics.HeightOneSpectrum

@[expose] public section

/-!
# The adele ring of `ℚ` (Month 04 · Week 01)

Mathlib defines `NumberField.AdeleRing R K = InfiniteAdeleRing K × FiniteAdeleRing R K`, the
finite part being the restricted product of the `v`-adic completions over
`v : HeightOneSpectrum R` with respect to the `v`-adic integers. For `K = ℚ` we take `R = ℤ`.
Nothing is redefined here; this file indexes the finite part by primes `p` and identifies
each component with `ℚ_[p]`, through Mathlib's `Rat.HeightOneSpectrum.primesEquiv` and
`Padic.adicCompletionEquiv`.

## Results

* `ratAdele_algebraMap_injective`: the diagonal embedding `ℚ → 𝔸_ℚ` is injective.
* `finiteAdeleComponent a p : ℚ_[p]`: the `p`-component of a finite adele.
* `finiteAdeleComponent_algebraMap`: the `p`-component of the diagonal image of `q` is `q`.
* `eventually_norm_finiteAdeleComponent_le_one`: every finite adele has `‖a_p‖ ≤ 1`
  for all but finitely many `p` (the restricted-product condition, read in `ℚ_[p]`).
* `norm_finiteAdeleComponent_algebraMap`: on the diagonal the local norms are `padicNorm p q`,
  so the restricted condition for diagonal elements is `eventually_padicNorm_le_one`.
* `adicAbv_primeIdeal_eq_padic`: Mathlib's `v`-adic absolute value at `primeIdeal p`
  (normalised by `absNorm v = p`) is the `p`-adic absolute value of Ostrowski's theorem.
* `ratFiniteAdele_norm_algebraMap`: `|q| * ‖q‖_{𝔸_f} = 1` for `q ≠ 0`, using Mathlib's norm
  on `FiniteAdeleRing ℤ ℚ` (product of the local norms).
* `ratAdele_norm_algebraMap_eq_one`: `‖q‖_{𝔸_ℚ} = 1` for `q ≠ 0`, using Mathlib's norm on
  `AdeleRing ℤ ℚ`. Mathlib proves this only for `𝓞 K`; here it is reduced to
  `rat_product_formula`.
* `ratInfiniteAdeleEquivReal`: `InfiniteAdeleRing ℚ ≃+* ℝ` (ℚ has one infinite place, real),
  sending the diagonal image of `q` to `q`.

## Which norm

`‖·‖` on `RatFiniteAdele` and `RatAdele` is Mathlib's own `Norm` instance on
`FiniteAdeleRing` / `AdeleRing`: the product of the local norms for units, and `0` otherwise.
It is a function on `𝔸_ℚ`. It is not a measure, and it does not construct anything on the
adele class space `𝔸_ℚ / ℚ^×`; the product formula only says that this function is `1` on the
diagonal image of `ℚ^×`.

## Three different spaces

* `RatAdele` (`𝔸_ℚ`): a locally compact topological ring.
* The adele class space `𝔸_ℚ / ℚ^×` (orbits of `ℚ^×` acting multiplicatively on the additive
  adeles): not a group; not defined here, and no measure on it is asserted.
* `RatIdeleClassGroup` (`𝔸_ℚ^× / ℚ^×`): Mathlib's `NumberField.IdeleClassGroup ℤ ℚ`,
  a group. It is **not** the adele class space.
-/

namespace ATNP

open NumberField IsDedekindDomain

/-- The adele ring `𝔸_ℚ`, Mathlib's `AdeleRing ℤ ℚ`. -/
abbrev RatAdele := AdeleRing ℤ ℚ

/-- The finite adeles `𝔸_ℚ,f`, Mathlib's `FiniteAdeleRing ℤ ℚ`. -/
abbrev RatFiniteAdele := FiniteAdeleRing ℤ ℚ

/-- The idele class group `𝔸_ℚ^× / ℚ^×`. Not the adele class space `𝔸_ℚ / ℚ^×`. -/
abbrev RatIdeleClassGroup := IdeleClassGroup ℤ ℚ

theorem ratAdele_algebraMap_injective : Function.Injective (algebraMap ℚ RatAdele) :=
  AdeleRing.algebraMap_injective ℤ ℚ

/-- The height-one prime of `ℤ` corresponding to the prime `p`. -/
noncomputable def primeIdeal (p : Nat.Primes) : HeightOneSpectrum ℤ :=
  Rat.HeightOneSpectrum.primesEquiv.symm p

/-- The `p`-component of a finite adele of `ℚ`, as an element of `ℚ_[p]`. -/
noncomputable def finiteAdeleComponent (a : RatFiniteAdele) (p : Nat.Primes) : ℚ_[p] :=
  (Padic.adicCompletionEquiv ℤ p).symm (a (primeIdeal p))

theorem finiteAdeleComponent_algebraMap (q : ℚ) (p : Nat.Primes) :
    finiteAdeleComponent (algebraMap ℚ RatFiniteAdele q) p = (q : ℚ_[p]) := by
  rw [finiteAdeleComponent, FiniteAdeleRing.algebraMap_apply]
  exact (Padic.adicCompletionEquiv ℤ p).symm.toAlgEquiv.commutes q

theorem norm_finiteAdeleComponent_algebraMap (q : ℚ) (p : Nat.Primes) :
    ‖finiteAdeleComponent (algebraMap ℚ RatFiniteAdele q) p‖ = padicNorm p q := by
  rw [finiteAdeleComponent_algebraMap, Padic.eq_padicNorm]

theorem eventually_norm_finiteAdeleComponent_le_one (a : RatFiniteAdele) :
    ∀ᶠ p : Nat.Primes in Filter.cofinite, ‖finiteAdeleComponent a p‖ ≤ 1 := by
  have h : ∀ᶠ p : Nat.Primes in Filter.cofinite,
      a (primeIdeal p) ∈ (primeIdeal p).adicCompletionIntegers ℚ :=
    Rat.HeightOneSpectrum.primesEquiv.symm.injective.tendsto_cofinite.eventually
      a.cofinite_mem_adicCompletionIntegers
  refine h.mono fun p hp => ?_
  rw [finiteAdeleComponent,
    ← PadicInt.coe_adicCompletionIntegersEquiv_symm_apply ℤ p ⟨_, hp⟩]
  exact PadicInt.norm_le_one _

/-! ## Local norms at `primeIdeal p` -/

open HeightOneSpectrum in
theorem primeIdeal_asIdeal (p : Nat.Primes) :
    (primeIdeal p).asIdeal = Ideal.span {((p : ℕ) : ℤ)} := by
  have h := Rat.HeightOneSpectrum.span_natGenerator (primeIdeal p)
  have hg : Rat.HeightOneSpectrum.natGenerator (primeIdeal p) = p :=
    congrArg Subtype.val ((Rat.HeightOneSpectrum.primesEquiv (R := ℤ)).apply_symm_apply p)
  have hid : (Rat.IsIntegralClosure.intEquiv ℤ : ℤ →+* ℤ) = RingHom.id ℤ := RingHom.ext_int _ _
  rw [hg, hid, Ideal.map_id] at h
  exact h.symm

theorem absNorm_primeIdeal (p : Nat.Primes) :
    Ideal.absNorm (primeIdeal p).asIdeal = (p : ℕ) := by
  rw [primeIdeal_asIdeal, Ideal.absNorm_span_singleton, Algebra.norm_self]
  simp

theorem adicAbv_primeIdeal_natCast_prime (p : Nat.Primes) {ℓ : ℕ} (hℓ : ℓ.Prime) :
    NumberField.HeightOneSpectrum.adicAbv ℚ (primeIdeal p) (ℓ : ℚ) = padicNorm p (ℓ : ℚ) := by
  have : Fact (p : ℕ).Prime := ⟨p.property⟩
  have hcast : (ℓ : ℚ) = algebraMap ℤ ℚ (ℓ : ℤ) := by simp
  by_cases h : ℓ = p
  · subst h
    rw [padicNorm.padicNorm_p_of_prime, hcast, NumberField.HeightOneSpectrum.adicAbv_def,
      HeightOneSpectrum.valuation_of_algebraMap,
      HeightOneSpectrum.intValuation_singleton _ (by exact_mod_cast hℓ.ne_zero)
        (primeIdeal_asIdeal p), WithZeroMulInt.toNNReal_neg_apply _ (by simp)]
    simp [absNorm_primeIdeal]
  · have hne : padicNorm p (ℓ : ℚ) = 1 := by
      have : Fact ℓ.Prime := ⟨hℓ⟩
      exact padicNorm.padicNorm_of_prime_of_ne (Ne.symm h)
    rw [hne, hcast]
    have := (primeIdeal p).adicAbv_coe_eq_one_iff (K := ℚ)
      (NumberField.HeightOneSpectrum.one_lt_absNorm_nnreal (primeIdeal p)) (r := (ℓ : ℤ))
    refine Eq.trans (this.2 ?_) (by simp)
    rw [primeIdeal_asIdeal, Ideal.mem_span_singleton, Int.natCast_dvd_natCast]
    intro hd
    exact h ((Nat.prime_dvd_prime_iff_eq p.property hℓ).1 hd).symm

theorem adicAbv_primeIdeal_eq_padic (p : Nat.Primes) :
    NumberField.HeightOneSpectrum.adicAbv ℚ (primeIdeal p) = Rat.AbsoluteValue.padic p := by
  refine Rat.AbsoluteValue.eq_on_nat_iff_eq.1 fun n => ?_
  rw [Rat.AbsoluteValue.padic_eq_padicNorm]
  induction n using Nat.recOnMul with
  | zero => simp
  | one => simp
  | prime ℓ hℓ => exact adicAbv_primeIdeal_natCast_prime p hℓ
  | mul a b ha hb => push_cast; rw [map_mul, ha, hb, padicNorm.mul]; push_cast; ring

theorem norm_embedding_primeIdeal (p : Nat.Primes) (q : ℚ) :
    ‖FinitePlace.embedding (primeIdeal p) q‖ = padicNorm p q := by
  rw [FinitePlace.norm_embedding, adicAbv_primeIdeal_eq_padic,
    Rat.AbsoluteValue.padic_eq_padicNorm]

theorem norm_ratFiniteAdele_algebraMap_apply (q : ℚ) (v : HeightOneSpectrum ℤ) :
    ‖algebraMap ℚ RatFiniteAdele q v‖ = padicNorm (Rat.HeightOneSpectrum.primesEquiv v) q := by
  have h := norm_embedding_primeIdeal (Rat.HeightOneSpectrum.primesEquiv v) q
  rw [primeIdeal, Equiv.symm_apply_apply] at h
  exact h

/-! ## Product formula in adelic form -/

theorem ratFiniteAdele_norm_algebraMap {q : ℚ} (hq : q ≠ 0) :
    |(q : ℝ)| * ‖algebraMap ℚ RatFiniteAdele q‖ = 1 := by
  have hu : IsUnit (algebraMap ℚ RatFiniteAdele q) := (IsUnit.mk0 q hq).map _
  rw [FiniteAdeleRing.norm_eq_finprod_of_isUnit hu,
    finprod_congr (norm_ratFiniteAdele_algebraMap_apply q),
    finprod_comp_equiv Rat.HeightOneSpectrum.primesEquiv (f := fun p : Nat.Primes =>
      ((padicNorm p q : ℚ) : ℝ))]
  have hfin : (Function.mulSupport fun p : Nat.Primes => padicNorm p q).Finite :=
    finite_setOf_padicNorm_ne_one hq
  have h := congrArg (Rat.castHom ℝ) (rat_product_formula hq)
  rw [map_mul, map_finprod _ hfin] at h
  simpa using h

theorem ratAdele_norm_algebraMap_eq_one {q : ℚ} (hq : q ≠ 0) :
    ‖algebraMap ℚ RatAdele q‖ = 1 := by
  rw [AdeleRing.norm_def, AdeleRing.algebraMap_fst_def, AdeleRing.algebraMap_snd_def,
    InfiniteAdeleRing.coe_norm_eq_abs_norm, Algebra.norm_self, MonoidHom.id_apply]
  exact_mod_cast ratFiniteAdele_norm_algebraMap hq

/-! ## The infinite part -/

/-- `InfiniteAdeleRing ℚ ≃+* ℝ`: `ℚ` has a unique infinite place, and it is real. -/
noncomputable def ratInfiniteAdeleEquivReal : InfiniteAdeleRing ℚ ≃+* ℝ :=
  (RingEquiv.piUnique fun v : InfinitePlace ℚ => v.Completion).trans
    (InfinitePlace.Completion.ringEquivRealOfIsReal Rat.isReal_infinitePlace)

theorem ratInfiniteAdeleEquivReal_algebraMap (q : ℚ) :
    ratInfiniteAdeleEquivReal (algebraMap ℚ (InfiniteAdeleRing ℚ) q) = q := by
  change InfinitePlace.Completion.extensionEmbeddingOfIsReal Rat.isReal_infinitePlace
    (algebraMap ℚ (default : InfinitePlace ℚ).Completion q) = q
  rw [eq_ratCast, map_ratCast]

/-! ## Checks -/

example : ‖algebraMap ℚ RatAdele (12 / 35)‖ = 1 :=
  ratAdele_norm_algebraMap_eq_one (by norm_num)

example (p : Nat.Primes) :
    Ideal.absNorm (primeIdeal p).asIdeal = (p : ℕ) :=
  absNorm_primeIdeal p

example :
    ‖finiteAdeleComponent (algebraMap ℚ RatFiniteAdele (1 / 2)) (⟨2, Nat.prime_two⟩ : Nat.Primes)‖
      = 2 := by
  refine (norm_finiteAdeleComponent_algebraMap (1 / 2) ⟨2, Nat.prime_two⟩).trans ?_
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  change ((padicNorm 2 (1 / 2) : ℚ) : ℝ) = 2
  have h2 : padicNorm 2 (2 : ℚ) = 2⁻¹ := by
    simpa using padicNorm.padicNorm_p_of_prime (p := 2)
  rw [padicNorm.div, padicNorm.one, h2]
  norm_num

end ATNP
