import Mathlib
import ATNP

/-!
# Month 07 Mathlib survey (`#check` / `#synth` only, no new mathematics)

Names used by the Month 07 plan (`第七个月开发计划.md` §2), checked on Lean `v4.37.0` /
Mathlib `v4.37.0`.
-/

/- Month 05 / Month 06 entry points -/
#check @ATNP.piTensor
#check @ATNP.IsDensityMatrix
#check @ATNP.ptrace
#check @ATNP.ptrace_kronecker
#check @ATNP.pureState
#check @ATNP.reducedState
#check @ATNP.entropy
#check @ATNP.entropy_pureState
#check @ATNP.entropy_maxMixed

/- Ranks of flattenings (Schmidt rank) -/
#check @Matrix.rank
#check @Matrix.rank_mul_le
#check @Matrix.rank_le_card_width
#check @Matrix.rank_le_card_height
#check @Matrix.rank_vecMulVec
#check @Matrix.rank_conjTranspose_mul_self
#check @Matrix.kroneckerMap
#check @Matrix.det_kronecker

/- Index reshaping for subsystems -/
#check @Equiv.piEquivPiSubtypeProd
#check @Equiv.sumArrowEquivProdArrow
#check @Equiv.funSplitAt
#check @Matrix.reindex
#check @Fintype.card_pi
#check @Fintype.card_fun

/- Spectra and entropy -/
#check @Matrix.IsHermitian.eigenvalues
#check @Matrix.IsHermitian.rank_eq_card_non_zero_eigs
#check @Matrix.IsHermitian.spectral_theorem
#check @Real.negMulLog
#check @Real.negMulLog_nonneg
#check @Real.concaveOn_negMulLog
/- Mathlib has no finite Shannon bound `∑ negMulLog pᵢ ≤ log #supp`; it must come from Jensen. -/
#check @ConcaveOn.le_map_sum

/- Chinese remainder theorem: `ℤ/M ≃ Π_{p ∣ M} ℤ/p` for squarefree `M` (tensor factorisation of
`ℂ[ℤ/M]`). `ATNP.reducedState` only covers the uniform index type `ι → n`; a dependent version
`Π p, Fin (d p)` is new work (the frozen `DensityMatrix` is not modified). -/
#check @ZMod.prodEquivPi
#check @ZMod.chineseRemainder
#check @ZMod.castHom
#check @Equiv.piCongrRight

/- Divisibility structure and graphs -/
#check @Nat.divisors
#check @Nat.mem_divisors
#check @Nat.dvd_trans
#check @Nat.factorization
#check @Nat.primesBelow
#check @Nat.Coprime
#check @SimpleGraph
#check @SimpleGraph.fromRel
#check @SimpleGraph.Adj
#check @Digraph
#check @Finset.filter

/- Frobenius on finite fields (the `m = q^r` channel in `研发方案.md` §4.3) -/
#check @ZMod.pow_card
#check @FiniteField.pow_card
#check @ZMod.pow_card_sub_one_eq_one
