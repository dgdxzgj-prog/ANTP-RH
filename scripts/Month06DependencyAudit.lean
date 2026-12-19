import ATNP

/-! Month-06 dependency audit. Run: `lake env lean scripts/Month06DependencyAudit.lean`.

1. **Dependency closure.** For every constant declared in the zeta-free Month-06 modules (all
   Month-06 modules except the bridge `BostConnesZeta`), the transitive closure of constants
   occurring in its type and value must contain no `ζ` / L-series constant (exact names, the
   `LSeries` / `riemannZeta` prefixes, and any constant whose name contains `zeta` or `lseries`
   case-insensitively), no constant from a Mathlib `NumberTheory.LSeries` / `ZetaAsymp` /
   `ZetaValues` / `EulerProduct` module, no Month-05 finite partition function or Gibbs state,
   and nothing from the `ATNP.Weil` modules (zero sums, explicit-formula candidates).
2. **Module whitelist.** Every `ATNP` module contributing a constant to that closure is on an
   explicit list (printed).
3. **Zeta bridge isolation.** No constant of `ATNP.Physics.BostConnesZeta` lies in the closure
   above; the closure of `ATNP.bcPartition` contains no `riemannZeta`; the closure of the bridge
   theorem `ATNP.ofReal_bcPartition_eq_riemannZeta` does (positive control).
4. **Structure fields.** The fields of `ATNP.BCRep` are exactly the reviewed Week-01 list; the
   fields of `ATNP.StronglyContinuousUnitaryGroup` are the Month-04 list.
5. **Uses of `bcIso_mul_bcPhase_mul_adjoint`.** Lists the Month-06 constants whose closure
   contains this relation (record requested by the Week-01 review).

Fails (non-zero exit) on any violation. -/

open Lean Elab Command

#eval show CommandElabM Unit from do
  let env ← getEnv
  let mods : Array Name :=
    #[`ATNP.Physics.BostConnesAlgebra, `ATNP.Physics.BostConnesDynamics,
      `ATNP.Physics.ArithmeticSelfAdjoint, `ATNP.Physics.BostConnesKMS]
  let bridge : Name := `ATNP.Physics.BostConnesZeta
  for m in mods.push bridge do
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
  let forbidden (c : Name) : Bool :=
    forbiddenNames.contains c ||
    (`LSeries).isPrefixOf c || (`riemannZeta).isPrefixOf c || nameHit c ||
    (match modOf c with
      | some m => (`ATNP.Weil).isPrefixOf m || m == bridge ||
          badMathlib.any (·.isPrefixOf m)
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
        let deps := ci.type.getUsedConstants ++ (ci.value?.map (·.getUsedConstants)).getD #[]
        for d in deps do
          unless seen.contains d do stack := stack.push d
    return seen
  let roots : Array Name := env.constants.toList.toArray.filterMap fun (c, _) =>
    match modOf c with
    | some m => if mods.contains m then some c else none
    | none => none
  let seen := closure roots
  let bad := seen.toArray.filter forbidden
  logInfo m!"Month 06 constants: {roots.size}; dependency closure size: {seen.size}; \
    forbidden in closure: {bad.size}"
  unless bad.isEmpty do
    throwError "forbidden constants in the dependency closure: {bad}"
  -- ATNP module whitelist
  let whitelist : Array Name :=
    #[`ATNP.Physics.StoneGenerator, `ATNP.Physics.BostConnes,
      `ATNP.Physics.ArithmeticHamiltonian] ++ mods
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
  -- zeta bridge isolation (positive and negative controls)
  let bridgeThm := `ATNP.ofReal_bcPartition_eq_riemannZeta
  unless (modOf bridgeThm) == some bridge do
    throwError "bridge theorem not found in {bridge}"
  let partZeta := (closure #[`ATNP.bcPartition]).contains `riemannZeta
  let bridgeZeta := (closure #[bridgeThm]).contains `riemannZeta
  let isolated := !partZeta && bridgeZeta && !(seen.toArray.any (modOf · == some bridge))
  logInfo m!"riemannZeta in closure of bcPartition: {partZeta}; of {bridgeThm}: {bridgeZeta}"
  logInfo m!"zeta bridge isolated: {isolated}"
  unless isolated do
    throwError "zeta bridge not isolated"
  -- BCRep fields
  let expected : Array Name :=
    #[`e, `μ, `e_zero, `e_add, `adjoint_e, `adjoint_μ_mul_μ, `μ_mul, `μ_mul_adjoint_comm,
      `adjoint_μ_mul_e_mul_μ, `μ_mul_e_mul_adjoint]
  let fields := getStructureFields env `ATNP.BCRep
  logInfo m!"BCRep fields ({fields.size}): {fields}"
  unless fields == expected do
    throwError "BCRep fields differ from the reviewed list {expected}"
  let expectedU : Array Name := #[`op, `map_zero, `map_add, `inner_map, `continuous_apply]
  let fieldsU := getStructureFields env `ATNP.StronglyContinuousUnitaryGroup
  logInfo m!"StronglyContinuousUnitaryGroup fields ({fieldsU.size}): {fieldsU}"
  unless fieldsU == expectedU do
    throwError "StronglyContinuousUnitaryGroup fields differ from {expectedU}"
  -- uses of the key relation (per-root closure)
  let key := `ATNP.bcIso_mul_bcPhase_mul_adjoint
  let mut users : Array Name := #[]
  for r in roots do
    if r == key then continue
    let mut s : Std.HashSet Name := {}
    let mut st : Array Name := #[r]
    let mut found := false
    while !st.isEmpty && !found do
      let c := st.back!
      st := st.pop
      if s.contains c then continue
      s := s.insert c
      if c == key then found := true
      else if let some ci := env.find? c then
        if (modOf c).any (mods.contains ·) || c == r then
          let deps := ci.type.getUsedConstants ++ (ci.value?.map (·.getUsedConstants)).getD #[]
          for d in deps do
            unless s.contains d do st := st.push d
    if found then users := users.push r
  let sorted := users.qsort (·.toString < ·.toString)
  logInfo m!"constants depending on {key}: {sorted.size}: {sorted}"
