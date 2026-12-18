import ATNP

/-! Month-04 audit: collect the axioms of **every** constant declared in the eight Month-04
modules (not only the declarations listed in `Month04Axioms.lean`).
Run: `lake env lean scripts/Month04AxiomsAll.lean`. -/

open Lean Elab Command

#eval show CommandElabM Unit from do
  let env ← getEnv
  let mods : Array Name := #[`ATNP.Physics.Padic, `ATNP.Physics.Adeles,
    `ATNP.Physics.AdelicMeasure, `ATNP.Physics.UnitaryDilation, `ATNP.Physics.StrongContinuity,
    `ATNP.Physics.StoneGenerator, `ATNP.Physics.MellinDynamics, `ATNP.Physics.AdelicScaling]
  let std : Array Name := #[`propext, `Classical.choice, `Quot.sound]
  let mut total : Nat := 0
  let mut bad : Array (Name × Array Name) := #[]
  for (c, _) in env.constants.toList do
    if let some idx := env.getModuleIdxFor? c then
      if mods.contains env.header.moduleNames[idx.toNat]! then
        total := total + 1
        let axs ← liftCoreM (collectAxioms c)
        if axs.any (fun a => !std.contains a) then
          bad := bad.push (c, axs)
  for (c, axs) in bad do
    logInfo m!"NONSTANDARD {c}: {axs}"
  logInfo m!"constants scanned: {total}; with non-standard axioms: {bad.size}"
