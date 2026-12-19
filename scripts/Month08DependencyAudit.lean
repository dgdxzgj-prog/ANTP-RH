import ATNP

/-! Month-08 dependency audit. Run: `lake env lean scripts/Month08DependencyAudit.lean`.

Three layers of the project are audited separately: the **tensor layer** (Week 02,
`ATNP.Tensor.ArithmeticTensorSpectrum`), the **number-theory layer** (Week 03,
`ATNP.NumberTheory.PrimeExcess`) and the **gain layer** (Week 04, `ATNP.Tensor.ArithmeticGain`
and `ATNP.Tensor.GainContradiction`). For each module, three dependency layers are reported
separately; none of them is called "the" dependency closure of another.

1. **File-import layer.** The transitive `import` closure of the module. It must contain no
   other `ATNP` module outside the module's whitelist (empty, except `ATNP.Tensor.ArithmeticGain`
   for `ATNP.Tensor.GainContradiction`). For the tensor and gain layers it must also contain no
   Mathlib
   `NumberTheory.LSeries` / `ZetaAsymp` / `ZetaValues` / `EulerProduct` module.
2. **Declaration-call layer.** From every constant declared in the module, the transitive closure
   of constants occurring in types and in definition values (theorem proofs are not followed).
3. **Proof-dependency layer.** The same closure, also following theorem proofs (read from
   `.thmInfo`, since `ConstantInfo.value?` omits them).

Forbidden on layers 2 and 3:

* tensor and gain layers: any `ζ` / L-series constant (exact names, the `LSeries` / `riemannZeta`
  prefixes, any name containing `zeta` or `lseries` case-insensitively), constants from the
  Mathlib modules above, and every other `ATNP` module outside the whitelist (in particular the
  number-theory layer);
* number-theory layer: every other `ATNP` module (`ATNP.Weil`, `ATNP.Physics`, `BostConnes*`,
  `ATNP.Tensor`, earlier months). Mathlib's `riemannZeta` is allowed here.

**Conditional use.** The constants whose layer-3 closure contains
`ATNP.LandauOscillationStatement` are exactly that `Prop` and `ATNP.thetaOscillation_of_landau`.

**Positive controls** (layer 3): tensor layer `Matrix.rank_mul_le_left`,
`Matrix.rank_mul_le_right`, `Matrix.rank_one`, `Matrix.rank_vecMulVec_le`, `Nat.sInf_mem`,
`Fin.castLE_injective`; number-theory layer `Chebyshev.psi_sub_theta_le`,
`Chebyshev.theta_le_psi`, `isLittleO_log_rpow_atTop`, `tendsto_rpow_atTop`,
`riemannZeta`; gain layer `div_le_iff₀`, `le_div_iff₀`, `div_lt_iff₀` (`ArithmeticGain`) and
`Filter.Eventually.frequently`, `Filter.frequently_atTop`, `exists_nat_ge`,
`ATNP.normalizedGain` (`GainContradiction`).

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
`ATNP` modules the module may depend on. Returns the layer-3 closure. -/
def auditModule (label : String) (mod : Name) (zetaFree : Bool) (controls : Array Name)
    (allowed : Array Name := #[]) : CommandElabM (Std.HashSet Name) := do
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
  let atnpImports := seenMods.toArray.filter fun m =>
    (`ATNP).isPrefixOf m && m != mod && !allowed.contains m
  let zetaImports := seenMods.toArray.filter fun m => badMathlib.any (·.isPrefixOf m)
  let badImports := if zetaFree then zetaImports else #[]
  let whiteImports := seenMods.toArray.filter allowed.contains
  logInfo m!"{label} layer 1 (file imports): {seenMods.size} modules; other ATNP modules: \
    {atnpImports.size}; L-series/zeta modules: {zetaImports.size}\
    {if zetaFree then "" else " (allowed)"}; whitelisted ATNP imports: {whiteImports}"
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
  let _ ← auditModule "tensor layer" `ATNP.Tensor.ArithmeticTensorSpectrum true
    #[`Matrix.rank_mul_le_left, `Matrix.rank_mul_le_right, `Matrix.rank_one,
      `Matrix.rank_vecMulVec_le, `Nat.sInf_mem, `Fin.castLE_injective]
  let _ ← auditModule "number-theory layer" `ATNP.NumberTheory.PrimeExcess false
    #[`Chebyshev.psi_sub_theta_le, `Chebyshev.theta_le_psi, `isLittleO_log_rpow_atTop,
      `tendsto_rpow_atTop, `riemannZeta]
  let _ ← auditModule "gain layer (ArithmeticGain)" `ATNP.Tensor.ArithmeticGain true
    #[`div_le_iff₀, `le_div_iff₀, `div_lt_iff₀]
  let _ ← auditModule "gain layer (GainContradiction)" `ATNP.Tensor.GainContradiction true
    #[`Filter.Eventually.frequently, `Filter.frequently_atTop, `exists_nat_ge,
      `ATNP.normalizedGain] #[`ATNP.Tensor.ArithmeticGain]
  let env ← getEnv
  let mod : Name := `ATNP.NumberTheory.PrimeExcess
  let roots : Array Name := env.constants.toList.toArray.filterMap fun (c, _) =>
    match env.getModuleIdxFor? c with
    | some idx => if env.header.moduleNames[idx.toNat]! == mod then some c else none
    | none => none
  let users := roots.filter fun c =>
    (closureOf env #[c] true).contains `ATNP.LandauOscillationStatement
  let users := users.qsort (·.toString < ·.toString)
  logInfo m!"constants depending on ATNP.LandauOscillationStatement: {users}"
  unless users == #[`ATNP.LandauOscillationStatement, `ATNP.thetaOscillation_of_landau] do
    throwError "unexpected use of LandauOscillationStatement: {users}"
  logInfo m!"conditional use of LandauOscillationStatement: OK"
