import ATNP

/-! Month-06 dependency audit. Run: `lake env lean scripts/Month06DependencyAudit.lean`.

1. **Dependency closure.** For every constant declared in the Month-06 modules, the transitive
   closure of constants occurring in its type and value must contain no `ζ` / L-series constant,
   no Month-05 finite partition function or Gibbs state, and nothing from the `ATNP.Weil` modules
   (zero sums, explicit-formula candidates).
2. **`BCRep` fields.** The structure fields of `ATNP.BCRep` are exactly the reviewed Week-01 list.
3. **Uses of `bcIso_mul_bcPhase_mul_adjoint`.** Lists the Month-06 constants whose closure
   contains this relation (record requested by the Week-01 review).

Fails (non-zero exit) on any violation. -/

open Lean Elab Command

#eval show CommandElabM Unit from do
  let env ← getEnv
  let mods : Array Name :=
    #[`ATNP.Physics.BostConnesAlgebra, `ATNP.Physics.BostConnesDynamics]
  for m in mods do
    unless env.header.moduleNames.contains m do
      throwError "module not loaded: {m}"
  let modOf (c : Name) : Option Name :=
    (env.getModuleIdxFor? c).map fun idx => env.header.moduleNames[idx.toNat]!
  let forbiddenNames : Array Name :=
    #[`riemannZeta, `completedRiemannZeta, `riemannCompletedZeta, `ATNP.partitionFn,
      `ATNP.gibbsState]
  let forbidden (c : Name) : Bool :=
    forbiddenNames.contains c ||
    (`LSeries).isPrefixOf c || (`riemannZeta).isPrefixOf c ||
    (match modOf c with
      | some m => (`ATNP.Weil).isPrefixOf m || (`Mathlib.NumberTheory.LSeries).isPrefixOf m ||
          (`Mathlib.NumberTheory.Harmonic.ZetaAsymp).isPrefixOf m
      | none => false)
  let roots : Array Name := env.constants.toList.toArray.filterMap fun (c, _) =>
    match modOf c with
    | some m => if mods.contains m then some c else none
    | none => none
  -- transitive closure over types and values
  let mut seen : Std.HashSet Name := {}
  let mut stack : Array Name := roots
  while !stack.isEmpty do
    let c := stack.back!
    stack := stack.pop
    if seen.contains c then continue
    seen := seen.insert c
    if let some ci := env.find? c then
      let deps := ci.type.getUsedConstants ++ (ci.value?.map (·.getUsedConstants)).getD #[]
      for d in deps do
        unless seen.contains d do stack := stack.push d
  let bad := seen.toArray.filter forbidden
  logInfo m!"Month 06 constants: {roots.size}; dependency closure size: {seen.size}; \
    forbidden in closure: {bad.size}"
  unless bad.isEmpty do
    throwError "forbidden constants in the dependency closure: {bad}"
  -- BCRep fields
  let expected : Array Name :=
    #[`e, `μ, `e_zero, `e_add, `adjoint_e, `adjoint_μ_mul_μ, `μ_mul, `μ_mul_adjoint_comm,
      `adjoint_μ_mul_e_mul_μ, `μ_mul_e_mul_adjoint]
  let fields := getStructureFields env `ATNP.BCRep
  logInfo m!"BCRep fields ({fields.size}): {fields}"
  unless fields == expected do
    throwError "BCRep fields differ from the reviewed list {expected}"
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
