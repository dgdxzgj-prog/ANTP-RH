import ATNP

/-! Month-07 dependency audit. Run: `lake env lean scripts/Month07DependencyAudit.lean`.

1. **Dependency closure.** For every constant declared in the Month-07 modules, the transitive
   closure of constants occurring in its type and value (including theorem proofs, read from
   `.thmInfo`: `ConstantInfo.value?` omits them; added in Week 03) must contain no `ζ` / L-series constant
   (exact names, the `LSeries` / `riemannZeta` prefixes, and any constant whose name contains
   `zeta` or `lseries` case-insensitively), no constant from a Mathlib `NumberTheory.LSeries` /
   `ZetaAsymp` / `ZetaValues` / `EulerProduct` module, no Month-05 finite partition function or
   Gibbs state, nothing from the `ATNP.Weil` modules and nothing from any `BostConnes*` module.
2. **Module whitelist.** The only `ATNP` modules contributing a constant to that closure are the
   Month-07 modules and `ATNP.Tensor.DensityMatrix` (printed).
3. **Positive control.** The closure contains `ZMod.prodEquivPi` and `ZMod.chineseRemainder`
   (the CRT is really used) and
   `ATNP.ptrace` / `ATNP.entropy` (the Month-06 density-matrix layer is really used).
4. **Week 03 separation.** The closure of the Week 03 constants alone (`InformationGain`,
   `InformationLowerBound`) contains no Week 02 quotient-layer constant (`quotMap`, `quotMatrix`,
   `conjReduce`, `onesContract`, `vecContract`), and it contains `ATNP.ptrace`, `ATNP.entropy`,
   `ATNP.multiInfo` and `Real.concaveOn_negMulLog` (controls).
5. **Week 04 control.** The closure of `ATNP.not_sqrt_log_lower_bound_primeMod` contains
   `Chebyshev.theta_ge`, `Chebyshev.theta_eq_log_primorial` and `ATNP.gainRate_le_log` (the
   Chebyshev bound and the Week 03 dimension bound are really used); items 1–2 cover it.

Fails (non-zero exit) on any violation. -/

open Lean Elab Command

#eval show CommandElabM Unit from do
  let env ← getEnv
  let mods : Array Name :=
    #[`ATNP.Tensor.ArithmeticTensorModel, `ATNP.Tensor.ArithmeticDivisibility,
      `ATNP.Tensor.SharedIndexNetwork, `ATNP.Tensor.InformationGain,
      `ATNP.Tensor.InformationLowerBound, `ATNP.Tensor.MainModelObstruction]
  for m in mods do
    unless env.header.moduleNames.contains m do
      throwError "module not loaded: {m}"
  let modOf (c : Name) : Option Name :=
    (env.getModuleIdxFor? c).map fun idx => env.header.moduleNames[idx.toNat]!
  let forbiddenNames : Array Name :=
    #[`riemannZeta, `completedRiemannZeta, `riemannCompletedZeta, `ATNP.partitionFn,
      `ATNP.gibbsState]
  let badMathlib : Array Name :=
    #[`Mathlib.NumberTheory.LSeries, `Mathlib.NumberTheory.Harmonic.ZetaAsymp,
      `Mathlib.NumberTheory.ZetaValues, `Mathlib.NumberTheory.EulerProduct]
  let nameHit (c : Name) : Bool :=
    let l := c.toString.toLower
    (l.splitOn "zeta").length > 1 || (l.splitOn "lseries").length > 1
  let isBostConnes (m : Name) : Bool :=
    (m.toString.splitOn "BostConnes").length > 1
  let forbidden (c : Name) : Bool :=
    forbiddenNames.contains c ||
    (`LSeries).isPrefixOf c || (`riemannZeta).isPrefixOf c || nameHit c ||
    (match modOf c with
      | some m => (`ATNP.Weil).isPrefixOf m || isBostConnes m || badMathlib.any (·.isPrefixOf m)
      | none => false)
  let closure (rs : Array Name) : Std.HashSet Name := Id.run do
    let mut seen : Std.HashSet Name := {}
    let mut stack : Array Name := rs
    while !stack.isEmpty do
      let c := stack.back!
      stack := stack.pop
      if seen.contains c then continue
      seen := seen.insert c
      if let some ci := env.find? c then
        let body : Array Name := match ci with
          | .thmInfo v => v.value.getUsedConstants
          | _ => (ci.value?.map (·.getUsedConstants)).getD #[]
        let deps := ci.type.getUsedConstants ++ body
        for d in deps do
          unless seen.contains d do stack := stack.push d
    return seen
  let roots : Array Name := env.constants.toList.toArray.filterMap fun (c, _) =>
    match modOf c with
    | some m => if mods.contains m then some c else none
    | none => none
  let seen := closure roots
  let bad := seen.toArray.filter forbidden
  logInfo m!"Month 07 constants: {roots.size}; dependency closure size: {seen.size}; \
    forbidden in closure: {bad.size}"
  unless bad.isEmpty do
    throwError "forbidden constants in the dependency closure: {bad}"
  let whitelist : Array Name := #[`ATNP.Tensor.DensityMatrix] ++ mods
  let mut atnpMods : Std.HashSet Name := {}
  for c in seen do
    if let some m := modOf c then
      if (`ATNP).isPrefixOf m then atnpMods := atnpMods.insert m
  let found := atnpMods.toArray.qsort (·.toString < ·.toString)
  let outside := found.filter (!whitelist.contains ·)
  logInfo m!"ATNP modules in the closure ({found.size}): {found}"
  logInfo m!"ATNP modules outside the whitelist: {outside.size}"
  unless outside.isEmpty do
    throwError "ATNP modules outside the whitelist: {outside}"
  let controls : Array Name :=
    #[`ZMod.prodEquivPi, `ZMod.chineseRemainder, `ATNP.ptrace, `ATNP.entropy]
  let used := controls.all seen.contains
  logInfo m!"positive controls {controls} in the closure: {used}"
  unless used do
    throwError "positive controls missing from the closure"
  let w3 : Array Name := #[`ATNP.Tensor.InformationGain, `ATNP.Tensor.InformationLowerBound]
  let roots3 : Array Name := env.constants.toList.toArray.filterMap fun (c, _) =>
    match modOf c with
    | some m => if w3.contains m then some c else none
    | none => none
  let seen3 := closure roots3
  let quotLayer : Array Name :=
    #[`ATNP.quotMap, `ATNP.quotMatrix, `ATNP.conjReduce, `ATNP.onesContract, `ATNP.vecContract]
  let hits := quotLayer.filter seen3.contains
  logInfo m!"Week 03 constants: {roots3.size}; Week 03 closure: quotient-layer constants: \
    {hits.size}"
  unless hits.isEmpty do
    throwError "Week 03 depends on the quotient layer: {hits}"
  let controls3 : Array Name :=
    #[`ATNP.ptrace, `ATNP.entropy, `ATNP.multiInfo, `Real.concaveOn_negMulLog]
  let used3 := controls3.all seen3.contains
  logInfo m!"Week 03 positive controls {controls3} in the closure: {used3}"
  unless used3 do
    throwError "Week 03 positive controls missing from the closure"
  let seen4 := closure #[`ATNP.not_sqrt_log_lower_bound_primeMod]
  let controls4 : Array Name :=
    #[`Chebyshev.theta_ge, `Chebyshev.theta_eq_log_primorial, `ATNP.gainRate_le_log]
  let used4 := controls4.all seen4.contains
  logInfo m!"Week 04 positive controls {controls4} in the closure: {used4}"
  unless used4 do
    throwError "Week 04 positive controls missing from the closure"
