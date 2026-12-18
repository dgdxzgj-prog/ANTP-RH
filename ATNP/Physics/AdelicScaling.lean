module

public import ATNP.Physics.Adeles

@[expose] public section

/-!
# Scaling the archimedean component of `𝔸_ℚ` (Month 04 · Week 04)

The adelic layer of the dilation dynamics, kept in three separate layers.

1. **On `𝔸_ℚ` (constructed here).** `infiniteScale c = (c, 1, 1, …)` and
   `adeleScale c a = infiniteScale c * a`: multiply the real component by `c`, leave every
   `p`-adic component unchanged (`adeleScale_fst`, `adeleScale_snd`). It is a monoid action of
   `(ℝ, ·)` (`adeleScale_one`, `adeleScale_mul`).
2. **Compatibility with the diagonal `ℚ^×` action (proved here, no quotient built).**
   `adeleScale_smul`: scaling commutes with `a ↦ q • a`, so it maps `ℚ^×`-orbits to `ℚ^×`-orbits
   (`adeleScale_orbit`). This is exactly what is needed for the action to descend to the set
   `𝔸_ℚ / ℚ^×`; that set, its topology, and any measure or Hilbert space on it are **not**
   constructed (`Research/OpenProblems.md` P14, P17).
3. **Measure / `L²` on the quotient: not done.** Nothing here is a measure on `𝔸_ℚ`, on the
   adele class space, or on the idele class group, and nothing relates `adeleScale` to the
   unitary group `dilation` on `L²((0, ∞), dx/x)` beyond the shared formula `x ↦ c x` on the
   real component.
-/

namespace ATNP

open NumberField

/-- The adele `(c, 1, 1, …)`: real component `c`, every finite component `1`. -/
noncomputable def infiniteScale (c : ℝ) : RatAdele :=
  (ratInfiniteAdeleEquivReal.symm c, 1)

theorem infiniteScale_one : infiniteScale 1 = 1 :=
  Prod.ext (map_one _) rfl

theorem infiniteScale_mul (c d : ℝ) :
    infiniteScale (c * d) = infiniteScale c * infiniteScale d :=
  Prod.ext (map_mul _ c d) (mul_one 1).symm

/-- Scaling of the real component of an adele by `c`. -/
noncomputable def adeleScale (c : ℝ) (a : RatAdele) : RatAdele := infiniteScale c * a

theorem adeleScale_fst (c : ℝ) (a : RatAdele) :
    ratInfiniteAdeleEquivReal (adeleScale c a).1 = c * ratInfiniteAdeleEquivReal a.1 := by
  change ratInfiniteAdeleEquivReal (ratInfiniteAdeleEquivReal.symm c * a.1) = _
  rw [map_mul, RingEquiv.apply_symm_apply]

theorem adeleScale_snd (c : ℝ) (a : RatAdele) : (adeleScale c a).2 = a.2 :=
  one_mul a.2

theorem adeleScale_one (a : RatAdele) : adeleScale 1 a = a := by
  rw [adeleScale, infiniteScale_one, one_mul]

theorem adeleScale_mul (c d : ℝ) (a : RatAdele) :
    adeleScale (c * d) a = adeleScale c (adeleScale d a) := by
  rw [adeleScale, adeleScale, adeleScale, infiniteScale_mul, mul_assoc]

/-- Scaling commutes with the diagonal action of `ℚ`. -/
theorem adeleScale_smul (c : ℝ) (q : ℚ) (a : RatAdele) :
    adeleScale c (q • a) = q • adeleScale c a :=
  mul_smul_comm q (infiniteScale c) a

/-- Scaling maps `ℚ^×`-orbits to `ℚ^×`-orbits. -/
theorem adeleScale_orbit (c : ℝ) {a b : RatAdele} (h : ∃ q : ℚˣ, b = q • a) :
    ∃ q : ℚˣ, adeleScale c b = q • adeleScale c a := by
  obtain ⟨q, rfl⟩ := h
  exact ⟨q, adeleScale_smul c q a⟩

/-! ## Checks -/

/-- Check: the scaling factor is read off the real component of `infiniteScale c`. -/
theorem infiniteScale_fst (c : ℝ) : ratInfiniteAdeleEquivReal (infiniteScale c).1 = c :=
  RingEquiv.apply_symm_apply _ c

/-- Check: scaling a diagonal element `q` gives real component `c q`; its `p`-adic components stay
`q` by `adeleScale_snd`. -/
theorem adeleScale_algebraMap_fst (c : ℝ) (q : ℚ) :
    ratInfiniteAdeleEquivReal (adeleScale c (algebraMap ℚ RatAdele q)).1 = c * q := by
  rw [adeleScale_fst]
  exact congrArg _ (ratInfiniteAdeleEquivReal_algebraMap q)

end ATNP
