module

public import ATNP.Tensor.ArithmeticGain
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Order.Filter.AtTopBot.Basic

@[expose] public section

/-!
# Abstract gain comparison (Month 08 · Week 04)

Tensor layer. Imports `ATNP.Tensor.ArithmeticGain` and Mathlib only; no `ζ`, no L-series, no
prime counting, no external code. All definitions are new this week. This module is a **logical
interface**: it does not construct any upper bound, any lower bound, any price or any excess.
An abstract contradiction is not a concrete one.

Data: price pairs `x : P`, size parameters `c : C`, scales `s : S` with a filter `F`,
configurations `y : Y`, admissible sets `adm x c s`, a gain `G x y`, an excess predicate `E s`.

* `UpperBound F adm G E`: `∃ x, ∀ c, ∃ B, ∀ᶠ s in F, E s → ∀ y ∈ adm x c s, G x y ≤ B`.
* `LowerBound F adm G`: `∀ x, ∃ c, ∀ R, ∀ᶠ s in F, ∃ y ∈ adm x c s, R ≤ G x y`.
* `gain_contradiction`: `UpperBound`, `LowerBound` and `∃ᶠ s in F, E s` are inconsistent.
  Equivalently (`eventually_not_excess`), the two bounds force `∀ᶠ s in F, ¬ E s`. Both bounds
  are about the **same** `adm` and the **same** `G`; the lower bound is used at the price pair
  chosen by the upper bound, the upper bound at the size chosen by the lower bound.
* `gain_contradiction_configGain`: the same statement with `G x y` the `configGain` of the price
  pair `x = (H, J)`.

Condition review (each a concrete instance, so the corresponding weakening cannot yield a
contradiction): swapping `∃ c, ∀ R` to `∀ R, ∃ c` in the lower bound
(`swappedLower_consistent`); a lower bound holding only frequently
(`frequentLower_consistent`); bounds on different admissible sets
(`separateAdmissible_consistent`). An upper bound that does not use the excess is incompatible
with the lower bound on any nontrivial filter (`not_unconditionalUpper_and_lower`), and the two
bounds together are satisfiable when the excess never holds
(`upper_lower_consistent_without_excess`).
-/

namespace ATNP

open Filter

section Interface

variable {P C S Y : Type*}

/-- Upper bound: one price pair, for every size a bound `B`, eventually on excess scales. -/
def UpperBound (F : Filter S) (adm : P → C → S → Set Y) (G : P → Y → ℝ) (E : S → Prop) :
    Prop :=
  ∃ x, ∀ c, ∃ B : ℝ, ∀ᶠ s in F, E s → ∀ y ∈ adm x c s, G x y ≤ B

/-- Lower bound: for every price pair one size, for every level `R`, eventually a configuration
with gain at least `R`. -/
def LowerBound (F : Filter S) (adm : P → C → S → Set Y) (G : P → Y → ℝ) : Prop :=
  ∀ x, ∃ c, ∀ R : ℝ, ∀ᶠ s in F, ∃ y ∈ adm x c s, R ≤ G x y

/-- Lower bound with the order of `c` and `R` swapped (weaker). -/
def SwappedLowerBound (F : Filter S) (adm : P → C → S → Set Y) (G : P → Y → ℝ) : Prop :=
  ∀ x, ∀ R : ℝ, ∃ c, ∀ᶠ s in F, ∃ y ∈ adm x c s, R ≤ G x y

/-- Lower bound holding only frequently (weaker). -/
def FrequentLowerBound (F : Filter S) (adm : P → C → S → Set Y) (G : P → Y → ℝ) : Prop :=
  ∀ x, ∃ c, ∀ R : ℝ, ∃ᶠ s in F, ∃ y ∈ adm x c s, R ≤ G x y

/-- Upper bound that does not use the excess. -/
def UnconditionalUpperBound (F : Filter S) (adm : P → C → S → Set Y) (G : P → Y → ℝ) :
    Prop :=
  ∃ x, ∀ c, ∃ B : ℝ, ∀ᶠ s in F, ∀ y ∈ adm x c s, G x y ≤ B

theorem gain_contradiction_pointwise {g U L : ℝ} (hU : g ≤ U) (hL : L ≤ g) (h : U < L) :
    False := by
  linarith

/-- The two bounds force the excess to fail eventually. -/
theorem eventually_not_excess {F : Filter S} {adm : P → C → S → Set Y} {G : P → Y → ℝ}
    {E : S → Prop} (hU : UpperBound F adm G E) (hL : LowerBound F adm G) :
    ∀ᶠ s in F, ¬ E s := by
  obtain ⟨x, hx⟩ := hU
  obtain ⟨c, hc⟩ := hL x
  obtain ⟨B, hB⟩ := hx c
  filter_upwards [hB, hc (B + 1)] with s hs hlow hE
  obtain ⟨y, hy, hR⟩ := hlow
  exact gain_contradiction_pointwise (hs hE y hy) hR (by linarith)

/-- **Abstract comparison.** Upper bound, lower bound and frequent excess are inconsistent. -/
theorem gain_contradiction {F : Filter S} {adm : P → C → S → Set Y} {G : P → Y → ℝ}
    {E : S → Prop} (hU : UpperBound F adm G E) (hL : LowerBound F adm G)
    (hE : ∃ᶠ s in F, E s) : False :=
  hE (eventually_not_excess hU hL)

/-- An upper bound for every price pair gives `UpperBound` as soon as a price pair exists. -/
theorem UpperBound.of_forall [Nonempty P] {F : Filter S} {adm : P → C → S → Set Y}
    {G : P → Y → ℝ} {E : S → Prop}
    (h : ∀ x, ∀ c, ∃ B : ℝ, ∀ᶠ s in F, E s → ∀ y ∈ adm x c s, G x y ≤ B) :
    UpperBound F adm G E :=
  ⟨Classical.arbitrary P, h _⟩

/-- An upper bound not using the excess is incompatible with the lower bound. -/
theorem not_unconditionalUpper_and_lower {F : Filter S} [F.NeBot]
    {adm : P → C → S → Set Y} {G : P → Y → ℝ} (hU : UnconditionalUpperBound F adm G)
    (hL : LowerBound F adm G) : False := by
  obtain ⟨x, hx⟩ := hU
  refine gain_contradiction (E := fun _ => True) ⟨x, fun c => ?_⟩ hL
    (Filter.Eventually.frequently (Eventually.of_forall fun _ => trivial))
  obtain ⟨B, hB⟩ := hx c
  exact ⟨B, hB.mono fun s hs _ => hs⟩

end Interface

section ConfigGain

variable {X X' Y C S : Type*}

/-- The comparison with `G` the `configGain` of the price pair `x = (H, J)`. -/
theorem gain_contradiction_configGain {F : Filter S}
    {adm : (X → ℝ) × (X' → ℝ) → C → S → Set Y} {base : Y → X} {aug : Y → X'}
    {charge : Y → ℝ} {n : Y → ℕ} {E : S → Prop}
    (hU : UpperBound F adm (fun x => configGain x.1 x.2 base aug charge n) E)
    (hL : LowerBound F adm (fun x => configGain x.1 x.2 base aug charge n))
    (hE : ∃ᶠ s in F, E s) : False :=
  gain_contradiction hU hL hE

end ConfigGain

section Review

/-- Model for the condition review: one price pair, sizes and scales in `ℕ`, a configuration is
a real number, its gain is itself. -/
def reviewGain (_ : Unit) (y : ℝ) : ℝ := y

/-- Swapping `∃ c, ∀ R` to `∀ R, ∃ c` in the lower bound: all three hypotheses hold. -/
theorem swappedLower_consistent :
    let adm : Unit → ℕ → ℕ → Set ℝ := fun _ c _ => {(c : ℝ)}
    UpperBound (atTop : Filter ℕ) adm reviewGain (fun _ => True) ∧
      SwappedLowerBound (atTop : Filter ℕ) adm reviewGain ∧ ∃ᶠ _ in (atTop : Filter ℕ), True := by
  refine ⟨⟨(), fun c => ⟨c, Eventually.of_forall fun _ _ y hy => ?_⟩⟩,
    fun _ R => ?_, Filter.Eventually.frequently (Eventually.of_forall fun _ => trivial)⟩
  · rw [Set.mem_singleton_iff.1 hy]
    exact le_rfl
  · obtain ⟨c, hc⟩ := exists_nat_ge R
    exact ⟨c, Eventually.of_forall fun _ => ⟨(c : ℝ), rfl, hc⟩⟩

/-- A lower bound holding only frequently: all three hypotheses hold (excess on odd scales,
large gains only on even scales). -/
theorem frequentLower_consistent :
    let adm : Unit → ℕ → ℕ → Set ℝ := fun _ _ s => if Even s then Set.univ else {0}
    UpperBound (atTop : Filter ℕ) adm reviewGain (fun s => Odd s) ∧
      FrequentLowerBound (atTop : Filter ℕ) adm reviewGain ∧ ∃ᶠ s in (atTop : Filter ℕ), Odd s := by
  refine ⟨⟨(), fun _ => ⟨0, Eventually.of_forall fun s hs y hy => ?_⟩⟩,
    fun _ => ⟨0, fun R => Filter.frequently_atTop.2 fun a => ⟨2 * a, by omega, R, ?_, le_rfl⟩⟩,
    Filter.frequently_atTop.2 fun a => ⟨2 * a + 1, by omega, odd_two_mul_add_one a⟩⟩
  · have : ¬ Even s := Nat.not_even_iff_odd.2 hs
    simp only [this, ite_false, Set.mem_singleton_iff] at hy
    rw [hy]
    exact le_rfl
  · simp

/-- Bounds on different admissible sets: the upper bound is vacuous on the empty set. -/
theorem separateAdmissible_consistent :
    UpperBound (atTop : Filter ℕ) (fun _ (_ : ℕ) _ => (∅ : Set ℝ)) reviewGain
        (fun _ => True) ∧
      LowerBound (atTop : Filter ℕ) (fun _ (_ : ℕ) _ => (Set.univ : Set ℝ)) reviewGain ∧
      ∃ᶠ _ in (atTop : Filter ℕ), True :=
  ⟨⟨(), fun _ => ⟨0, Eventually.of_forall fun _ _ _ hy => hy.elim⟩⟩,
    fun _ => ⟨0, fun R => Eventually.of_forall fun _ => ⟨R, trivial, le_rfl⟩⟩,
    Filter.Eventually.frequently (Eventually.of_forall fun _ => trivial)⟩

/-- Without excess the two bounds are jointly satisfiable: `gain_contradiction` is not vacuous
in its hypotheses, only in their conjunction with frequent excess. -/
theorem upper_lower_consistent_without_excess :
    UpperBound (atTop : Filter ℕ) (fun _ (_ : ℕ) _ => (Set.univ : Set ℝ)) reviewGain
        (fun _ => False) ∧
      LowerBound (atTop : Filter ℕ) (fun _ (_ : ℕ) _ => (Set.univ : Set ℝ)) reviewGain :=
  ⟨⟨(), fun _ => ⟨0, Eventually.of_forall fun _ h => h.elim⟩⟩,
    fun _ => ⟨0, fun R => Eventually.of_forall fun _ => ⟨R, trivial, le_rfl⟩⟩⟩

end Review

end ATNP
