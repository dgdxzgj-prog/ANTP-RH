import ATNP

/-! Month-07 mathematical dependency graph. Run: `lake env lean scripts/Month07DependencyGraph.lean`.

For each headline result of Month 07 (`roots` below) print the Month-07 declarations in its
transitive dependency closure, theorem proofs included (read from `.thmInfo`; `value?` omits them).
Auto-generated auxiliary constants (internal names, `eq_*`, `proof_*`, `match_*`) are not printed.
The output is the dependency table of `Audit/Month07.md`. Fails if a root is missing. -/

open Lean Elab Command

#eval show CommandElabM Unit from do
  let env ← getEnv
  let mods : Array Name :=
    #[`ATNP.Tensor.ArithmeticTensorModel, `ATNP.Tensor.ArithmeticDivisibility,
      `ATNP.Tensor.SharedIndexNetwork, `ATNP.Tensor.InformationGain,
      `ATNP.Tensor.InformationLowerBound, `ATNP.Tensor.MainModelObstruction]
  let modOf (c : Name) : Option Name :=
    (env.getModuleIdxFor? c).map fun idx => env.header.moduleNames[idx.toNat]!
  let isM7 (c : Name) : Bool := match modOf c with
    | some m => mods.contains m
    | none => false
  let aux (c : Name) : Bool :=
    let s := c.toString
    c.isInternal || (s.splitOn ".eq_").length > 1 || (s.splitOn "proof_").length > 1 ||
      (s.splitOn "match_").length > 1 || (s.splitOn "._").length > 1
  let closure (r : Name) : Std.HashSet Name := Id.run do
    let mut seen : Std.HashSet Name := {}
    let mut stack : Array Name := #[r]
    while !stack.isEmpty do
      let c := stack.back!
      stack := stack.pop
      if seen.contains c then continue
      seen := seen.insert c
      if let some ci := env.find? c then
        let body : Array Name := match ci with
          | .thmInfo v => v.value.getUsedConstants
          | _ => (ci.value?.map (·.getUsedConstants)).getD #[]
        for d in ci.type.getUsedConstants ++ body do
          unless seen.contains d do stack := stack.push d
    return seen
  let roots : Array Name :=
    #[`ATNP.not_isProductVec_ghzVec_primeMod, `ATNP.entropy_reducedStateDep_ghzVec_primeMod,
      `ATNP.crtVec_coprimeIndicator_primeMod, `ATNP.quotMap_comp, `ATNP.quotMap_eq_sum_crt,
      `ATNP.conjReduce_eq_ptrace_iff, `ATNP.exists_conjReduce_trace_zero,
      `ATNP.not_nonempty_ringEquiv_zmod_sq, `ATNP.dvd_iff_reflTransGen,
      `ATNP.factor_gcd_unique, `ATNP.multiInfo_nonneg, `ATNP.multiInfo_pureState_prodVec,
      `ATNP.gainRate_ghzVec_primeMod, `ATNP.multiInfo_le_sum_log_card,
      `ATNP.gainRate_le_log_max, `ATNP.not_sqrt_log_lower_bound_gainRate,
      `ATNP.frobenius_comp_eq, `ATNP.not_sqrt_log_lower_bound_primeMod]
  for r in roots do
    unless env.contains r do throwError "missing root {r}"
    let deps := (closure r).toArray.filter (fun c => c != r && isM7 c && !aux c)
    let deps := deps.qsort (·.toString < ·.toString)
    let short := deps.map fun c => (c.replacePrefix `ATNP .anonymous).toString
    logInfo m!"{r.replacePrefix `ATNP .anonymous} [{(modOf r).getD .anonymous}] \
      ({deps.size}): {String.intercalate ", " short.toList}"
  logInfo m!"graph roots: {roots.size}"
