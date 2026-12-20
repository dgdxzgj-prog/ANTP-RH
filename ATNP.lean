module

import ATNP.Basic.LeanBasics
import ATNP.Basic.Definitions
import ATNP.Basic.RHStatement
import ATNP.Analysis.ZetaBasics
import ATNP.Analysis.CompletedZeta
import ATNP.Physics.HilbertSpace
import ATNP.Physics.UnitaryFlow
import ATNP.Physics.Padic
import ATNP.Physics.Adeles
import ATNP.Physics.AdelicMeasure
import ATNP.Physics.UnitaryDilation
import ATNP.Physics.StrongContinuity
import ATNP.Physics.StoneGenerator
import ATNP.Physics.MellinDynamics
import ATNP.Physics.AdelicScaling
import ATNP.Physics.BostConnes
import ATNP.Physics.ArithmeticHamiltonian
import ATNP.Physics.LocalScattering
import ATNP.Physics.PrimeScattering
import ATNP.Physics.GlobalScattering
import ATNP.Physics.ArchimedeanChannel
import ATNP.Physics.BostConnesAlgebra
import ATNP.Physics.BostConnesDynamics
import ATNP.Physics.ArithmeticSelfAdjoint
import ATNP.Physics.BostConnesKMS
import ATNP.Physics.BostConnesZeta
import ATNP.Physics.ScatteringRouteAudit
import ATNP.Tensor.DensityMatrix
import ATNP.Physics.BostConnesTruncation
import ATNP.Physics.ArithmeticResolvent
import ATNP.Tensor.ArithmeticTensorModel
import ATNP.Tensor.ArithmeticDivisibility
import ATNP.Tensor.SharedIndexNetwork
import ATNP.Tensor.InformationGain
import ATNP.Tensor.InformationLowerBound
import ATNP.Tensor.MainModelObstruction
import ATNP.Tensor.ArithmeticTensorSpectrum
import ATNP.NumberTheory.PrimeExcess
import ATNP.Tensor.ArithmeticGain
import ATNP.Tensor.GainContradiction
import ATNP.NumberTheory.FrobeniusStructure
import ATNP.NumberTheory.DworkDivisibility
import ATNP.Weil.TestFunctions
import ATNP.Weil.MellinTransform
import ATNP.Weil.QuadraticForm
import ATNP.Weil.ZeroSum
import ATNP.Weil.ZeroSumConvergence
import ATNP.Weil.ZeroSymmetry
import ATNP.Weil.ExplicitFormula
import ATNP.Weil.WeilQuadraticForm
import ATNP.Weil.Positivity
import ATNP.Weil.HilbertRepresentation
import ATNP.Weil.MulConvolution
import ATNP.Tensor.TensorMultiplicity
import ATNP.Weil.RestrictedGram
import ATNP.Tensor.KroneckerRank
import ATNP.Tensor.LocalGlobalGain
import ATNP.Weil.GramExpansion

/-!
# ATNP

Root import for the month-1–9 library.
The Weil imports do not assert positivity, the Riemann Hypothesis, or the explicit formula.
The Month 04 adelic imports do not define the adele class space `𝔸_ℚ / ℚ^×` or any measure on it;
the unitary dilation group lives on `L²((0, ∞), dx/x)` only.
The Month 05 `BostConnes` import is the algebraic layer only: it does not construct the
Bost–Connes C*-algebra, a crossed product, or KMS states. `ArithmeticHamiltonian` has the
truncated Hamiltonian, `Z_N(β) → ζ(β)` for real `β > 1` only, and a bounded unitary group on
`ℓ²(ℕ+)`; no unbounded Hamiltonian and nothing about zeros of `ζ`.
`LocalScattering` / `PrimeScattering` are finite-dimensional: local `2 × 2` Cayley channels built
from `log p` (no Euler factor), a scalar channel that *inputs* local Euler factors (labelled), and
two finite combinations (ordered product on one space; tensor product). No `ζ`, `ξ`, zeros or
infinite products. `GlobalScattering` has the ordered-product convergence theorem and the proof
that the Week 3 Cayley product diverges on the critical line; `ArchimedeanChannel` computes the
Gaussian local integral to `Γ_ℝ` (the Gaussian is an input). No regularized determinant.
The Month 06 `BostConnesAlgebra` import has the star structure on `ℂ[ℚ/ℤ]` and the Bost–Connes
relations in the regular representation on `ℓ²(ℕ+)` only: not the universal C*-algebra,
faithfulness not stated, no time evolution or KMS state.

The Month 06 `BostConnesDynamics` import adds `σ_t = Ad U_t` (`U_t` the Month 05 diagonal
unitary), its action on the generators, the abstract twist of `BCRep`, norm continuity on the
closure of the generated `⋆`-subalgebra, and one KMS state `ω_β` (`β > 1`) with
`Z(β) = ∑ n^{-β}` defined as a series: same regular representation, no `ζ`, no classification
of KMS states, no phase transition.

The Month 06 Week 03 imports: `ArithmeticSelfAdjoint` has the unbounded multiplication operator
`H f(n) = log n · f(n)` on its maximal domain (dense; self-adjoint, proved with the
`LinearPMap` adjoint) and shows that the generator of the Month 05 diagonal unitary group is
`-H` in the Month 04 convention; eigenvalues are exactly `log n`. It does not prove the general
Stone theorem and does not compute the full spectrum or the resolvent. `BostConnesKMS` has the
monomial description of `bcAlg`, entire analytic extensions of its elements, the KMS condition
`ω_β(a σ_{iβ}(b)) = ω_β(b a)` in analytic-element form, and the C*-dynamical system on the norm
closure of `bcAlg` with the restricted state (no uniqueness, classification or phase transition;
not the universal C*-algebra). `BostConnesZeta` alone imports `riemannZeta` and proves
`Z(β) = ζ(β)` for real `β > 1` after the fact; no other Month 06 module depends on it.

The Month 06 Week 04 imports: `ScatteringRouteAudit` proves the Scheme B determinant formula
(P25) and `det = 1` for the Cayley model (no arithmetic information; P26–P28 stay open).
`DensityMatrix` is finite-dimensional: density matrices, partial trace, reduced states, von
Neumann entropy with `S ≥ 0`, `S(pure) = 0`, `S(I/d) = log d` (no subadditivity, no infinite
tensor product). `BostConnesTruncation` relates the Month 05 finite Gibbs state to the truncated
states `ω_N` of `B(ℓ²(ℕ+))`, bounds `‖ω_N - ω_β‖ ≤ 2 (1 - Z_N/Z)` and proves `ω_N(a) → ω_β(a)`
for `β > 1`; the `ω_N` are not KMS, and the finite entropy `S(ρ_N)` is not an entropy of `ω_β`.
`ArithmeticResolvent` proves that `(H - i)^{-1}` is compact; it computes no spectrum and says
nothing about `ζ`.

The Month 07 Week 01 import `ArithmeticTensorModel` is finite-dimensional: the CRT identification
`ℓ²(ℤ/M) ≅ ⨂_i ℓ²(ℤ/a_i)` for pairwise coprime `a_i` (main model `a_p = p`, `p ≤ n`, `M = n#`;
control model `a_i = 2`), product and entangled (GHZ) examples, and reduced states with entropy
`0` and `log 2`. No `ζ`, no Euler factors, no infinite tensor product.

The Month 07 Week 02 imports `ArithmeticDivisibility` and `SharedIndexNetwork` are
finite-dimensional: the vector-level quotient maps `r_{a ← b}` (functorial; under the CRT the
fixed-vector contraction `id ⊗ ⟨1|`), their exact comparison with the partial trace at the operator
level (equal only when the off-diagonal sums in the traced factor vanish; a `c = 2` counterexample
with trace `0`), the obstruction `ℤ/p² ≇ ℤ/p × ℤ/p`, and the divisibility graph `G_N` with the
instance `N = 12` and `gcd` shared indices. The quotient map is not a partial trace.

The Month 07 Week 03 imports `InformationGain` and `InformationLowerBound` are finite-dimensional:
the multi-information `ΔI = ∑_o S(ρ_o) − S(ρ)` of a density matrix on `⨂_o ℂ^{d_o}` (entropies
only, single-site partial traces; no relative entropy, no quotient map), `ΔI ≥ 0`,
`ΔI ≤ ∑_o log d_o`, the gain rate `e = ΔI / |O| ≤ max_o log d_o`, hence no lower bound
`e ≥ c √(log m)` for uniformly bounded local dimension; `ΔI = 0` for product states and
`ΔI = |O| log 2` for GHZ. No `ζ`, no Euler factors, no infinite tensor product.

The Month 07 Week 04 import `MainModelObstruction` proves the same obstruction in the main model
(prime sites `p ≤ n`, unbounded local dimension, `m = n#`): `e ≤ log n` while `log n# = θ(n)`
grows linearly (Mathlib's elementary Chebyshev bound, no L-series), so there is no lower bound
`e ≥ c √(log n#)` for large `n`.

The Month 08 Week 02 import `ArithmeticTensorSpectrum` is a finite model of order-three tensors:
Strassen restriction as a preorder, unit tensors `⟨r⟩`, ordinary tensor rank and the three
flattening ranks (monotone, `⟨r⟩ ↦ r`, `flatRank ≤ R`), a simple tensor, the GHZ tensor `⟨2⟩` and
`W` with `2 ≤ R(W) ≤ 3`. The flattening ranks satisfy only part of the spectral-point axioms
(multiplicativity and direct-sum additivity are not proven); nothing there is a Strassen spectral
point, its logarithm, or the asymptotic spectrum. No `ζ`, no external code. Since the Week 02
review, `tensorRank` and `flatRank₁/₂/₃` require finite index types.

The Month 08 Week 03 import `PrimeExcess` (number-theory layer, `K = ℚ`) proves no prime excess
unconditionally: it proves that prime powers are negligible above exponent `1/2`
(`ψ`-excess ⇒ `θ`-excess), that a frequent excess rules out `O(x^α)`, and bounds for the weight
`(p - 1) / p² · log p`; the Landau–Ingham oscillation theorem is the unproven `Prop`
`LandauOscillationStatement`, and `thetaOscillation_of_landau` is conditional on it.

The Month 08 Week 04 imports `ArithmeticGain` and `GainContradiction` (tensor layer, no `ζ`) are
logical interfaces: the normalized gain `(J - H - B) / n` (with `n = 0` giving `0`), and the
abstract comparison `UpperBound`, `LowerBound`, frequent excess ⇒ `False`, together with concrete
instances showing that weaker quantifier orders do not yield a contradiction. They construct no
price, no tensor, no upper bound and no lower bound; nothing there is an arithmetic statement.

The Month 09 Week 01 import `FrobeniusStructure` (number-theory layer, no `ζ`, no L-series, no
other `ATNP` module) is about Frobenius maps only: fixed points and orbit lengths of Frobenius
powers on finite fields, the failure of finite-field properties on `ℤ/p^r` (non-injective, not a
ring map, iterates stabilise after `r - 1` steps), the identity as an arithmetic Frobenius iff the
residue degree is `1`, and the existence of auxiliary primes `≡ 1` modulo `N`. Nothing there is
about tensors, and nothing there amplifies anything.

The Month 09 Week 02 import `DworkDivisibility` (number-theory layer, same restrictions) defines
the Artin–Hasse coefficients by their recurrence and proves their `p`-integrality only in finite
ranges (`n < 2p` for every prime, and `p = 2, 3` a little further); Dwork's lemma, hence
integrality of all coefficients, is not proved. Its divisibility weights on integer arrays and the
linear growth of congruence precision under iterated `p`-th powers do not mention the rank of any
tensor.

The Month 09 Week 02 import `MulConvolution` (Weil layer, main line B) only imports the earlier
Weil modules. It shows that multiplicative convolution and the involution `g̃(x) = x⁻¹ conj g(x⁻¹)`
preserve Weil test functions, proves `M(g * h̃)(s) = M g (s) · conj (M h (1 - conj s))`, and
evaluates the pole and prime-power terms of the explicit-formula side on `g * g̃` (the latter
vanishes for supports `[a, b]` with `b < 2a`). It proves no positivity, and the explicit
formula is neither proved nor assumed.

The Month 09 Week 03 import `TensorMultiplicity` (tensor layer, main line A) imports only
`ArithmeticTensorSpectrum` and Mathlib, not `ATNP.NumberTheory.*`. It defines minor
divisibility of integer matrices and flattenings, shows it survives integer restriction
(unsummed Cauchy–Binet), and proves that a flattening rank drops mod `p` iff `p` divides all
minors of size the rank over `ℚ`. That is a reduction statement; it does not go through Frobenius
or Dwork, and it is not a spectral point.

The Month 09 Week 03 import `RestrictedGram` (Weil layer, main line B) only imports
`MulConvolution`. It defines `weilGram g h = explicitFormulaRHS (g * h̃)`, proves it Hermitian,
and computes the diagonal pole and constant Archimedean terms. It proves no positivity, and the
explicit formula is neither proved nor assumed.

The Month 09 Week 04 import `KroneckerRank` (tensor layer, imports only `TensorMultiplicity`)
proves that flattening ranks of integer tensors are multiplicative under tensor products and
additive under direct sums over every field, and describes the rank drop mod `p` of both. The
minor weight of a Kronecker product is bounded by product-type minors; the naive additive formula
is false. Nothing there is a Strassen spectral point.

The Month 09 Week 04 import `LocalGlobalGain` (bridge, imports `DworkDivisibility` and
`KroneckerRank`) shows that Frobenius iteration raises the precision at which the `2 × 2` minors of
a two-row integer tensor vanish (exactly by `r` for odd `p`), while every field rank of that
tensor stays the same; and that primes of rank drop multiply to at most a nonzero minor. It is
not a gain inequality and does not use `ζ`.

The Month 09 Week 04 import `GramExpansion` (Weil layer, imports `RestrictedGram`) proves that
`explicitFormulaRHS` is linear and `W(g, h)` sesquilinear, so `W(∑ cᵢ gᵢ)` expands into the Gram
matrix, and `W ≥ 0` on a span iff that matrix is positive semidefinite. It proves no positivity,
and the explicit formula is neither proved nor assumed.
-/
