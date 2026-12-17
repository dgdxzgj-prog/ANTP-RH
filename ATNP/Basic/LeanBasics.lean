module

import Mathlib.Basic.Complex.Basic
import Mathlib.Data.Set.Basic

set_option linter.privateModule false

/-!
# Lean exercises

Week 1 drills. These theorems are not results about the Riemann hypothesis.
-/

namespace ATNP

theorem addition_comm (a b : Nat) : a + b = b + a := by
  omega

theorem identity_function (x : Nat) : (fun y => y) x = x := by
  rfl

theorem int_neg_neg (a : Int) : -(-a) = a :=
  Int.neg_neg a

theorem real_add_zero (x : ℝ) : x + 0 = x :=
  add_zero x

theorem complex_re_add (z w : ℂ) : (z + w).re = z.re + w.re := by
  simp [Complex.add_re]

theorem and_from_proofs (p q : Prop) (hp : p) (hq : q) : p ∧ q :=
  And.intro hp hq

theorem or_from_left (p q : Prop) (hp : p) : p ∨ q :=
  Or.inl hp

def double (n : ℕ) : ℕ :=
  n + n

theorem double_zero : double 0 = 0 :=
  rfl

/-- Even naturals, written with Mathlib's set-builder notation. -/
def evens : Set ℕ :=
  {n | ∃ k : ℕ, n = 2 * k}

theorem zero_mem_evens : 0 ∈ evens :=
  ⟨0, rfl⟩

theorem add_zero_forall : ∀ n : ℕ, n + 0 = n :=
  fun n => Nat.add_zero n

theorem exists_zero : ∃ n : ℕ, n = 0 :=
  ⟨0, rfl⟩

structure SamplePoint where
  x : ℤ
  y : ℤ

def origin : SamplePoint :=
  ⟨0, 0⟩

theorem origin_x : origin.x = 0 :=
  rfl

class HasLabel (α : Type) where
  label : String

instance : HasLabel SamplePoint where
  label := "point"

theorem samplePoint_label : HasLabel.label SamplePoint = "point" :=
  rfl

end ATNP
