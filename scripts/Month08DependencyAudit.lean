import ATNP

/-! Month-08 dependency audit. Run: `lake env lean scripts/Month08DependencyAudit.lean`.

Three layers are reported separately; none of them is called "the" dependency closure of another.

1. **File-import layer.** The transitive `import` closure of the Month-08 modules. It must contain
   no `ATNP` module other than the Month-08 modules themselves, and no Mathlib
   `NumberTheory.LSeries` / `ZetaAsymp` / `ZetaValues` / `EulerProduct` module.
2. **Declaration-call layer.** Starting from every constant declared in the Month-08 modules, the
   transitive closure of constants occurring in types and in definition values (theorem proofs
   are not followed).
3. **Proof-dependency layer.** The same closure, also following theorem proofs (read from
   `.thmInfo`, since `ConstantInfo.value?` omits them).

On layers 2 and 3: no `ζ` / L-series constant (exact names, the `LSeries` / `riemannZeta`
prefixes, any name containing `zeta` or `lseries` case-insensitively), no constant from the
Mathlib modules above, nothing from `ATNP.Weil`, `ATNP.Physics`, any `BostConnes*` module, or
the Month-06/07 tensor modules (density matrices, entropy, information gain, CRT model). The only
`ATNP` module contributing constants is `ATNP.Tensor.ArithmeticTensorSpectrum` (printed).

**Positive controls** (layer 3): `Matrix.rank_mul_le_left`, `Matrix.rank_mul_le_right`,
`Matrix.rank_one`, `Matrix.rank_vecMulVec_le`, `Nat.sInf_mem`, `Fin.castLE_injective`.

Fails (non-zero exit) on any violation. -/

open Lean Elab Command

#eval show CommandElabM Unit from do
  let env ← getEnv
  let mods : Array Name := #[`ATNP.Tensor.ArithmeticTensorSpectrum]
  for m in mods do
    unless env.header.moduleNames.contains m do
      throwError "module not loaded: {m}"
  let modIdx (m : Name) : Option Nat := env.header.moduleNames.idxOf? m
  let modOf (c : Name) : Option Name :=
    (env.getModuleIdxFor? c).map fun idx => env.header.moduleNames[idx.toNat]!
  let badMathlib : Array Name :=
    #[`Mathlib.NumberTheory.LSeries, `Mathlib.NumberTheory.Harmonic.ZetaAsymp,
      `Mathlib.NumberTheory.ZetaValues, `Mathlib.NumberTheory.EulerProduct]
  -- Layer 1: file imports.
  let mut seenMods : Std.HashSet Name := {}
  let mut stackM : Array Name := mods
  while !stackM.isEmpty do
    let m := stackM.back!
    stackM := stackM.pop
    if seenMods.contains m then continue
    seenMods := seenMods.insert m
    if let some i := modIdx m then
      for imp in env.header.moduleData[i]!.imports do
        unless seenMods.contains imp.module do stackM := stackM.push imp.module
  let atnpImports := seenMods.toArray.filter fun m => (`ATNP).isPrefixOf m && !mods.contains m
  let badImports := seenMods.toArray.filter fun m => badMathlib.any (·.isPrefixOf m)
  logInfo m!"layer 1 (file imports): {seenMods.size} modules; other ATNP modules: \
    {atnpImports.size}; L-series/zeta modules: {badImports.size}"
  unless atnpImports.isEmpty && badImports.isEmpty do
    throwError "layer 1 violation: {atnpImports} {badImports}"
  -- Layers 2 and 3: constants.
  let forbiddenNames : Array Name := #[`riemannZeta, `completedRiemannZeta, `riemannCompletedZeta]
  let nameHit (c : Name) : Bool :=
    let l := c.toString.toLower
    (l.splitOn "zeta").length > 1 || (l.splitOn "lseries").length > 1
  let forbidden (c : Name) : Bool :=
    forbiddenNames.contains c ||
    (`LSeries).isPrefixOf c || (`riemannZeta).isPrefixOf c || nameHit c ||
    (match modOf c with
      | some m => ((`ATNP).isPrefixOf m && !mods.contains m) || badMathlib.any (·.isPrefixOf m)
      | none => false)
  let closure (rs : Array Name) (proofs : Bool) : Std.HashSet Name := Id.run do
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
  let roots : Array Name := env.constants.toList.toArray.filterMap fun (c, _) =>
    match modOf c with
    | some m => if mods.contains m then some c else none
    | none => none
  let seen2 := closure roots false
  let seen3 := closure roots true
  let bad2 := seen2.toArray.filter forbidden
  let bad3 := seen3.toArray.filter forbidden
  logInfo m!"Month 08 constants: {roots.size}"
  logInfo m!"layer 2 (declaration calls, proofs not followed): closure size {seen2.size}; \
    forbidden: {bad2.size}"
  logInfo m!"layer 3 (proof dependencies): closure size {seen3.size}; forbidden: {bad3.size}"
  unless bad2.isEmpty && bad3.isEmpty do
    throwError "forbidden constants: {bad2} {bad3}"
  let mut atnpMods : Std.HashSet Name := {}
  for c in seen3 do
    if let some m := modOf c then
      if (`ATNP).isPrefixOf m then atnpMods := atnpMods.insert m
  let found := atnpMods.toArray.qsort (·.toString < ·.toString)
  let outside := found.filter (!mods.contains ·)
  logInfo m!"ATNP modules in the layer-3 closure ({found.size}): {found}"
  logInfo m!"ATNP modules outside the whitelist: {outside.size}"
  unless outside.isEmpty do
    throwError "ATNP modules outside the whitelist: {outside}"
  let controls : Array Name :=
    #[`Matrix.rank_mul_le_left, `Matrix.rank_mul_le_right, `Matrix.rank_one,
      `Matrix.rank_vecMulVec_le, `Nat.sInf_mem, `Fin.castLE_injective]
  let used := controls.all seen3.contains
  logInfo m!"positive controls {controls} in the layer-3 closure: {used}"
  unless used do
    throwError "positive controls missing from the closure"
