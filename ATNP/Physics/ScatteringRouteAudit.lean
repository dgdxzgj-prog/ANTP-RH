module

public import ATNP.Physics.LocalScattering
public import ATNP.Physics.PrimeScattering

@[expose] public section

/-!
# Scattering route audit: the Scheme B determinant (Month 06 · Week 04)

Closes open problem P25 (Month 05 · Week 03) and records its consequence for the Cayley model.

1. **P25.** For a finite family `S : ι → Matrix n n ℂ`,
   `det (piTensor S) = ∏_p (det S_p)^{n^{|ι|-1}}` (`det_piTensor`). Proof: a single-site operator
   (`S_a` at `a`, `1` elsewhere) becomes `S_a ⊗ 1` after `Equiv.funSplitAt a`
   (`reindex_piTensor_update`), so `det_kronecker` gives `(det S_a)^{n^{|ι|-1}}`
   (`det_piTensor_update`); then induction on `Finset` with `piTensor_mul`.
2. **Consequence.** The Scheme B combination of the Cayley channels `localS` has
   `det = 1` on the critical line for every `N` and `t` (`det_localSchemeB`).

**Boundary.** Finite-dimensional only. `det ≡ 1` means the Scheme B determinant of the Cayley
model carries **no** arithmetic information; this is a negative result for that model, not
progress on P26 (a channel whose determinant carries arithmetic information without inputting
Euler factors), which stays open, as do P27 and P28.
-/

noncomputable section
namespace ATNP

open Matrix
open scoped Kronecker


section
variable {ι : Type*} [Fintype ι] [DecidableEq ι] {n : Type*} [Fintype n] [DecidableEq n]

omit [DecidableEq n] in
theorem card_subtype_ne_fun (a : ι) :
    Fintype.card ({q // q ≠ a} → n) = Fintype.card n ^ (Fintype.card ι - 1) := by
  rw [Fintype.card_fun, Fintype.card_subtype_compl, Fintype.card_subtype_eq]

omit [Fintype n] in
/-- The single-site operator `A` at `a`, identity elsewhere, is `A ⊗ 1` after splitting off `a`. -/
theorem reindex_piTensor_update (a : ι) (A : Matrix n n ℂ) :
    reindex (Equiv.funSplitAt a n) (Equiv.funSplitAt a n)
        (piTensor (Function.update (fun _ => (1 : Matrix n n ℂ)) a A)) =
      A ⊗ₖ (1 : Matrix ({q // q ≠ a} → n) ({q // q ≠ a} → n) ℂ) := by
  ext ⟨x, f⟩ ⟨y, g⟩
  rw [reindex_apply, submatrix_apply, kroneckerMap_apply, ← piTensor_one]
  simp only [piTensor, of_apply]
  rw [Fintype.prod_eq_mul_prod_subtype_ne _ a]
  congr 1
  · simp
  · refine Finset.prod_congr rfl fun q _ => ?_
    simp [q.property]

theorem det_piTensor_update (a : ι) (A : Matrix n n ℂ) :
    det (piTensor (Function.update (fun _ => (1 : Matrix n n ℂ)) a A)) =
      det A ^ Fintype.card n ^ (Fintype.card ι - 1) := by
  rw [← det_reindex_self (Equiv.funSplitAt a n), reindex_piTensor_update, det_kronecker,
    det_one, one_pow, mul_one, card_subtype_ne_fun]

/-- **P25.** `det (⨂_{p ∈ ι} S_p) = ∏_p (det S_p)^{n^{|ι|-1}}`. -/
theorem det_piTensor (S : ι → Matrix n n ℂ) :
    det (piTensor S) = ∏ p, det (S p) ^ Fintype.card n ^ (Fintype.card ι - 1) := by
  suffices h : ∀ s : Finset ι, det (piTensor fun p => if p ∈ s then S p else 1) =
      ∏ p ∈ s, det (S p) ^ Fintype.card n ^ (Fintype.card ι - 1) by
    simpa using h Finset.univ
  intro s
  induction s using Finset.induction_on with
  | empty => simp [piTensor_one]
  | insert a s ha ih =>
    have : (piTensor fun p => if p ∈ insert a s then S p else 1) =
        (piTensor fun p => if p ∈ s then S p else 1) *
          piTensor (Function.update (fun _ => (1 : Matrix n n ℂ)) a (S a)) := by
      rw [piTensor_mul]
      congr 1
      funext p
      by_cases hp : p = a
      · subst hp; simp [ha]
      · simp [hp]
    rw [this, det_mul, ih, det_piTensor_update, Finset.prod_insert ha, mul_comm]

end

/-- The finite Scheme B (tensor product) of the Week 3 Cayley channels has determinant `1` on
the critical line, for every `N` and `t`. -/
theorem det_localSchemeB (N : ℕ) (t : ℝ) : det (localSchemeB N (criticalLine t)) = 1 := by
  rw [localSchemeB, schemeB, det_piTensor]
  refine Finset.prod_eq_one fun p _ => ?_
  rw [det_localS p (localS_denom_ne_zero p t), one_pow]

end ATNP
