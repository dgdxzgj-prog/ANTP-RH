import ATNP

/-! Month-09 dependency audit. Run: `lake env lean scripts/Month09DependencyAudit.lean`.

Week 01 audits the number-theory module `ATNP.NumberTheory.FrobeniusStructure`, Week 02 the module
`ATNP.NumberTheory.DworkDivisibility`. By the Month 09 plan (C8) both are held to a **stricter** rule than the V2.0 number-theory layer, so that the
Week 04 bridge may import it: no `ζ`, no L-series, no other `ATNP` module (in particular not
`ATNP.NumberTheory.PrimeExcess`). Three dependency layers are reported separately:

1. **File-import layer.** The transitive `import` closure. No other `ATNP` module; no Mathlib
   `NumberTheory.LSeries` / `ZetaAsymp` / `ZetaValues` / `EulerProduct` module.
2. **Declaration-call layer.** From every constant declared in the module, the transitive closure
   of constants occurring in types and definition values (theorem proofs not followed).
3. **Proof-dependency layer.** The same closure, also following theorem proofs (`.thmInfo`).

Forbidden on layers 2 and 3: any `ζ` / L-series constant (the `LSeries` / `riemannZeta` prefixes,
any name containing `zeta` or `lseries` case-insensitively), constants from the Mathlib modules
above, and constants of any other `ATNP` module.

**Positive controls** (layer 3). Week 01: `Function.IsPeriodicPt.gcd`, `ZMod.pow_totient`,
`RingHom.ext_zmod`, `Polynomial.card_le_degree_of_subset_roots`, `Nat.exists_prime_gt_modEq_one`,
`isConj_arithFrobAt`. Week 02: `ZMod.wilsons_lemma`, `PowerSeries.coeff_exp`, `Rat.add_den_dvd`,
`dvd_geom_sum₂_self`, `Int.emultiplicity_pow_sub_pow`, `multiplicity_factorial_lt_of_ne_zero`.

**Week 02, main line B.** `ATNP.Weil.MulConvolution` is a Weil-layer module. Its file imports
reach `ζ` through `ATNP.Weil.ExplicitFormula` → `ZeroSymmetry` → `ATNP.Analysis.CompletedZeta`;
this is tolerated on layer 1 (explicit whitelist of the nine `ATNP` modules in that closure).
On layers 2 and 3 the stricter rule applies: no `ζ` / L-series name, and no `ATNP` module other
than `TestFunctions`, `MellinTransform`, `ExplicitFormula`. Positive controls:
`HasCompactSupport.contDiff_convolution_left`, `MeasureTheory.integral_convolution`,
`MeasureTheory.support_convolution_subset`, `ATNP.testMellin_eq_logIntegral`.

**Week 03, main line A.** `ATNP.Tensor.TensorMultiplicity` is a tensor-layer module: no `ζ`, no
L-series, and the only other `ATNP` module allowed on any layer is the frozen
`ATNP.Tensor.ArithmeticTensorSpectrum` (in particular no `ATNP.NumberTheory.*`). Positive
controls: `Matrix.detRowAlternating`, `Matrix.rank_submatrix_le`, `ZMod.intCast_zmod_eq_zero_iff_dvd`,
`exists_linearIndependent'`, `ATNP.flatRank₁`.

**Week 03, main line B.** `ATNP.Weil.RestrictedGram` is audited like `MulConvolution`, with
`MulConvolution` added to both whitelists. Positive controls: `Complex.conj_tsum`,
`Real.one_half_lt_eulerMascheroniConstant`, `ATNP.primePowerContribution_mulConv_invol`,
`ATNP.testMellin_mulConv_invol`.

**Week 04, main line A.** `ATNP.Tensor.KroneckerRank` is a tensor-layer module audited like
`TensorMultiplicity`, with `TensorMultiplicity` added to the whitelist. Positive controls:
`Matrix.det_kronecker`, `Matrix.mul_kronecker_mul`, `Matrix.det_fromBlocks_zero₂₁`,
`Submodule.mem_span_range_iff_exists_fun`, `ATNP.le_rank_iff_exists_det_ne_zero`.
`ATNP.Tensor.LocalGlobalGain` is the bridge (plan C8): no `ζ`, no L-series, and the only other
`ATNP` modules allowed on any layer are `ArithmeticTensorSpectrum`, `TensorMultiplicity`,
`KroneckerRank` and `NumberTheory.DworkDivisibility` (in particular not `PrimeExcess`). The
positive controls require that the Week 02 congruence growth and its lifting-the-exponent
exactness are really used: `ATNP.pow_dvd_pow_pow_sub_pow_pow`,
`ATNP.not_pow_dvd_pow_pow_sub_pow_pow`, `ATNP.rank_map_zmod_lt_iff`,
`ATNP.minorDvd_iflat₁_iTensorProd_iff`, `Finset.prod_dvd_of_coprime`. Negative control: no
constant whose name contains `ahCoeff`, `IsPIntegral`, `isPIntegral` or `DivWeightGE` is in the
layer-3 closure (Artin–Hasse coefficients and Dwork's lemma do not enter the bridge, P57).

**Week 04, main line B.** `ATNP.Weil.GramExpansion` is audited like `RestrictedGram`, with
`RestrictedGram` added to both whitelists. Positive controls: `ATNP.archimedeanIntegrable`,
`ATNP.summable_primePowerTerm`, `ATNP.testMellin_add`, `ATNP.weilGram_swap`,
`LinearMap.mk₂'ₛₗ`.

Fails (non-zero exit) on any violation. -/

open Lean Elab Command

def closureOf (env : Environment) (rs : Array Name) (proofs : Bool) : Std.HashSet Name := Id.run do
  let mut seen : Std.HashSet Name := {}
  let mut stack : Array Name := rs
  while !stack.isEmpty do
    let c := stack.back!
    stack := stack.pop
    if seen.contains c then continue
    seen := seen.insert c
    if let some ci := env.find? c then
      let body : Array Name := match ci with
        | .thmInfo v => if proofs then v.value.getUsedConstants else #[]
        | _ => (ci.value?.map (·.getUsedConstants)).getD #[]
      let deps := ci.type.getUsedConstants ++ body
      for d in deps do
        unless seen.contains d do stack := stack.push d
  return seen

def badMathlib : Array Name :=
  #[`Mathlib.NumberTheory.LSeries, `Mathlib.NumberTheory.Harmonic.ZetaAsymp,
    `Mathlib.NumberTheory.ZetaValues, `Mathlib.NumberTheory.EulerProduct]

/-- Audit one module. `zetaFree`: forbid ζ / L-series names and modules. `allowed`: other
`ATNP` modules the module may depend on. `allowedFiles`: if given, the file-import layer is
checked against this list instead of `allowed`, and ζ / L-series *modules* are tolerated there
(declarations on layers 2 and 3 are still checked against `allowed` and, if `zetaFree`, against
ζ / L-series names). Returns the layer-3 closure. -/
def auditModule (label : String) (mod : Name) (zetaFree : Bool) (controls : Array Name)
    (allowed : Array Name := #[]) (allowedFiles : Option (Array Name) := none) :
    CommandElabM (Std.HashSet Name) := do
  let env ← getEnv
  unless env.header.moduleNames.contains mod do
    throwError "module not loaded: {mod}"
  let modOf (c : Name) : Option Name :=
    (env.getModuleIdxFor? c).map fun idx => env.header.moduleNames[idx.toNat]!
  -- Layer 1: file imports.
  let mut seenMods : Std.HashSet Name := {}
  let mut stackM : Array Name := #[mod]
  while !stackM.isEmpty do
    let m := stackM.back!
    stackM := stackM.pop
    if seenMods.contains m then continue
    seenMods := seenMods.insert m
    if let some i := env.header.moduleNames.idxOf? m then
      for imp in env.header.moduleData[i]!.imports do
        unless seenMods.contains imp.module do stackM := stackM.push imp.module
  let fileAllowed := allowedFiles.getD allowed
  let atnpImports := seenMods.toArray.filter fun m =>
    (`ATNP).isPrefixOf m && m != mod && !fileAllowed.contains m
  let zetaImports := seenMods.toArray.filter fun m => badMathlib.any (·.isPrefixOf m)
  let badImports := if zetaFree && allowedFiles.isNone then zetaImports else #[]
  let whiteImports := seenMods.toArray.filter fileAllowed.contains
  logInfo m!"{label} layer 1 (file imports): {seenMods.size} modules; other ATNP modules: \
    {atnpImports.size}; L-series/zeta modules: {zetaImports.size}\
    {if zetaFree && allowedFiles.isNone then "" else " (allowed)"}; whitelisted ATNP imports: \
    {whiteImports}"
  unless atnpImports.isEmpty && badImports.isEmpty do
    throwError "{label} layer 1 violation: {atnpImports} {badImports}"
  -- Layers 2 and 3.
  let nameHit (c : Name) : Bool :=
    let l := c.toString.toLower
    (l.splitOn "zeta").length > 1 || (l.splitOn "lseries").length > 1
  let forbidden (c : Name) : Bool :=
    (zetaFree && ((`LSeries).isPrefixOf c || (`riemannZeta).isPrefixOf c || nameHit c)) ||
    (match modOf c with
      | some m => ((`ATNP).isPrefixOf m && m != mod && !allowed.contains m) ||
          (zetaFree && badMathlib.any (·.isPrefixOf m))
      | none => false)
  let roots : Array Name := env.constants.toList.toArray.filterMap fun (c, _) =>
    if modOf c == some mod then some c else none
  let seen2 := closureOf env roots false
  let seen3 := closureOf env roots true
  let bad2 := seen2.toArray.filter forbidden
  let bad3 := seen3.toArray.filter forbidden
  logInfo m!"{label} constants: {roots.size}"
  logInfo m!"{label} layer 2 (declaration calls, proofs not followed): closure size \
    {seen2.size}; forbidden: {bad2.size}"
  logInfo m!"{label} layer 3 (proof dependencies): closure size {seen3.size}; forbidden: \
    {bad3.size}"
  unless bad2.isEmpty && bad3.isEmpty do
    throwError "{label} forbidden constants: {bad2} {bad3}"
  let mut atnpMods : Std.HashSet Name := {}
  for c in seen3 do
    if let some m := modOf c then
      if (`ATNP).isPrefixOf m then atnpMods := atnpMods.insert m
  let found := atnpMods.toArray.qsort (·.toString < ·.toString)
  let outside := found.filter fun m => m != mod && !allowed.contains m
  logInfo m!"{label} ATNP modules in the layer-3 closure ({found.size}): {found}"
  logInfo m!"{label} ATNP modules outside the whitelist: {outside.size}"
  unless outside.isEmpty do
    throwError "{label} ATNP modules outside the whitelist: {outside}"
  let used := controls.all seen3.contains
  logInfo m!"{label} positive controls {controls} in the layer-3 closure: {used}"
  unless used do
    throwError "{label} positive controls missing from the closure"
  return seen3

#eval show CommandElabM Unit from do
  let _ ← auditModule "Frobenius layer" `ATNP.NumberTheory.FrobeniusStructure true
    #[`Function.IsPeriodicPt.gcd, `ZMod.pow_totient, `RingHom.ext_zmod,
      `Polynomial.card_le_degree_of_subset_roots, `Nat.exists_prime_gt_modEq_one,
      `isConj_arithFrobAt]
#eval show CommandElabM Unit from do
  let _ ← auditModule "Dwork layer" `ATNP.NumberTheory.DworkDivisibility true
    #[`ZMod.wilsons_lemma, `PowerSeries.coeff_exp, `Rat.add_den_dvd, `dvd_geom_sum₂_self,
      `Int.emultiplicity_pow_sub_pow, `multiplicity_factorial_lt_of_ne_zero]
#eval show CommandElabM Unit from do
  let _ ← auditModule "Weil convolution" `ATNP.Weil.MulConvolution true
    #[`HasCompactSupport.contDiff_convolution_left, `MeasureTheory.integral_convolution,
      `MeasureTheory.support_convolution_subset, `ATNP.testMellin_eq_logIntegral]
    (allowed := #[`ATNP.Weil.TestFunctions, `ATNP.Weil.MellinTransform,
      `ATNP.Weil.ExplicitFormula])
    (allowedFiles := some #[`ATNP.Analysis.CompletedZeta, `ATNP.Basic.Definitions,
      `ATNP.Weil.ExplicitFormula, `ATNP.Weil.MellinTransform, `ATNP.Weil.QuadraticForm,
      `ATNP.Weil.TestFunctions, `ATNP.Weil.ZeroSum, `ATNP.Weil.ZeroSumConvergence,
      `ATNP.Weil.ZeroSymmetry])
#eval show CommandElabM Unit from do
  let _ ← auditModule "TensorMultiplicity layer" `ATNP.Tensor.TensorMultiplicity true
    #[`Matrix.detRowAlternating, `Matrix.rank_submatrix_le, `ZMod.intCast_zmod_eq_zero_iff_dvd,
      `exists_linearIndependent', `ATNP.flatRank₁]
    (allowed := #[`ATNP.Tensor.ArithmeticTensorSpectrum])
#eval show CommandElabM Unit from do
  let _ ← auditModule "Weil Gram" `ATNP.Weil.RestrictedGram true
    #[`Complex.conj_tsum, `Real.one_half_lt_eulerMascheroniConstant,
      `ATNP.primePowerContribution_mulConv_invol, `ATNP.testMellin_mulConv_invol]
    (allowed := #[`ATNP.Weil.TestFunctions, `ATNP.Weil.MellinTransform,
      `ATNP.Weil.ExplicitFormula, `ATNP.Weil.MulConvolution])
    (allowedFiles := some #[`ATNP.Analysis.CompletedZeta, `ATNP.Basic.Definitions,
      `ATNP.Weil.ExplicitFormula, `ATNP.Weil.MellinTransform, `ATNP.Weil.QuadraticForm,
      `ATNP.Weil.TestFunctions, `ATNP.Weil.ZeroSum, `ATNP.Weil.ZeroSumConvergence,
      `ATNP.Weil.ZeroSymmetry, `ATNP.Weil.MulConvolution])
#eval show CommandElabM Unit from do
  let _ ← auditModule "KroneckerRank layer" `ATNP.Tensor.KroneckerRank true
    #[`Matrix.det_kronecker, `Matrix.mul_kronecker_mul, `Matrix.det_fromBlocks_zero₂₁,
      `Submodule.mem_span_range_iff_exists_fun, `ATNP.le_rank_iff_exists_det_ne_zero]
    (allowed := #[`ATNP.Tensor.ArithmeticTensorSpectrum, `ATNP.Tensor.TensorMultiplicity])
#eval show CommandElabM Unit from do
  let seen ← auditModule "LocalGlobalGain bridge" `ATNP.Tensor.LocalGlobalGain true
    #[`ATNP.pow_dvd_pow_pow_sub_pow_pow, `ATNP.not_pow_dvd_pow_pow_sub_pow_pow,
      `ATNP.rank_map_zmod_lt_iff, `ATNP.minorDvd_iflat₁_iTensorProd_iff,
      `Finset.prod_dvd_of_coprime]
    (allowed := #[`ATNP.Tensor.ArithmeticTensorSpectrum, `ATNP.Tensor.TensorMultiplicity,
      `ATNP.Tensor.KroneckerRank, `ATNP.NumberTheory.DworkDivisibility])
  let dwork := seen.toArray.filter fun c =>
    let s := c.toString
    (s.splitOn "ahCoeff").length > 1 || (s.splitOn "IsPIntegral").length > 1 ||
      (s.splitOn "isPIntegral").length > 1 || (s.splitOn "DivWeightGE").length > 1
  logInfo m!"LocalGlobalGain bridge Artin–Hasse / p-integrality constants in the layer-3 \
    closure: {dwork.size}"
  unless dwork.isEmpty do
    throwError "LocalGlobalGain bridge uses Artin–Hasse constants: {dwork}"
#eval show CommandElabM Unit from do
  let _ ← auditModule "Weil Gram expansion" `ATNP.Weil.GramExpansion true
    #[`ATNP.archimedeanIntegrable, `ATNP.summable_primePowerTerm, `ATNP.testMellin_add,
      `ATNP.weilGram_swap, `LinearMap.mk₂'ₛₗ]
    (allowed := #[`ATNP.Weil.TestFunctions, `ATNP.Weil.MellinTransform,
      `ATNP.Weil.ExplicitFormula, `ATNP.Weil.MulConvolution, `ATNP.Weil.RestrictedGram])
    (allowedFiles := some #[`ATNP.Analysis.CompletedZeta, `ATNP.Basic.Definitions,
      `ATNP.Weil.ExplicitFormula, `ATNP.Weil.MellinTransform, `ATNP.Weil.QuadraticForm,
      `ATNP.Weil.TestFunctions, `ATNP.Weil.ZeroSum, `ATNP.Weil.ZeroSumConvergence,
      `ATNP.Weil.ZeroSymmetry, `ATNP.Weil.MulConvolution, `ATNP.Weil.RestrictedGram])
