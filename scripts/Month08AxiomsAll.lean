import ATNP

/-! Month-08 audit: collect the axioms of **every** constant declared in the Month-08 modules
(Week 02: `ArithmeticTensorSpectrum`; Week 03: `PrimeExcess`; Week 04: `ArithmeticGain`,
`GainContradiction`), not only the declarations listed in `Month08Axioms.lean`.
Fails (non-zero exit) if a module is not loaded in the environment, if a loaded module contributes
no constants, or if any constant depends on an axiom other than the standard three.
Run: `lake env lean scripts/Month08AxiomsAll.lean`. -/

open Lean Elab Command

#eval show CommandElabM Unit from do
  let env ← getEnv
  let mods : Array Name :=
    #[`ATNP.Tensor.ArithmeticTensorSpectrum, `ATNP.NumberTheory.PrimeExcess,
      `ATNP.Tensor.ArithmeticGain, `ATNP.Tensor.GainContradiction]
  let std : Array Name := #[`propext, `Classical.choice, `Quot.sound]
  for m in mods do
    unless env.header.moduleNames.contains m do
      throwError "module not loaded: {m}"
  let mut counts : Std.HashMap Name Nat := {}
  let mut bad : Array (Name × Array Name) := #[]
  for (c, _) in env.constants.toList do
    if let some idx := env.getModuleIdxFor? c then
      let m := env.header.moduleNames[idx.toNat]!
      if mods.contains m then
        counts := counts.insert m (counts.getD m 0 + 1)
        let axs ← liftCoreM (collectAxioms c)
        if axs.any (fun a => !std.contains a) then
          bad := bad.push (c, axs)
  let mut total : Nat := 0
  for m in mods do
    let n := counts.getD m 0
    if n == 0 then
      throwError "module loaded but contributes no constants: {m}"
    logInfo m!"module {m}: {n} constants"
    total := total + n
  for (c, axs) in bad do
    logInfo m!"NONSTANDARD {c}: {axs}"
  logInfo m!"constants scanned: {total}; with non-standard axioms: {bad.size}"
  unless bad.isEmpty do
    throwError "non-standard axioms found"
