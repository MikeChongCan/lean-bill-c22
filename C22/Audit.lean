import Lean
import C22

/-! Lake builds this root after the import-only package root. Select by the
declaring module so private names and generated declarations count. An `example`
leaves no declaration, so `warningAsError` in the lakefile rejects `sorry` there. -/

open Lean in
run_cmd do
  let env ← getEnv
  for path in ← System.FilePath.walkDir "C22" do
    if path.extension == some "lean" then
      let mod := ((path.withExtension "").components.foldl Name.str .anonymous)
      unless mod == env.mainModule || env.header.moduleNames.contains mod do
        throwError "package module {mod} is missing from the C22 import graph"
  let allowed := [``propext, ``Quot.sound, ``Classical.choice]
  for (name, info) in env.constants do
    let owner := match env.getModuleIdxFor? name with
      | some idx => env.header.moduleNames[idx]!
      | none => env.mainModule
    if (`C22).isPrefixOf owner then
      if let .axiomInfo _ := info then
        throwError "local axiom {name} in {owner}"
      -- Lean generates an unsafe getObjTagNat implementation for each
      -- inductive’s safe ctorIdx. Check the compiler registration too.
      let generatedTag := name == name.getPrefix.str "_impl" &&
        (isCtorIdxCore? env name.getPrefix).isSome &&
        Compiler.getImplementedBy? env name.getPrefix == some name
      if (info.isUnsafe && !generatedTag) || info.isPartial then
        throwError "unsafe or partial declaration {name} in {owner}"
      if let .opaqueInfo _ := info then
        throwError "opaque declaration {name} in {owner}"
      for dep in ← collectAxioms name do
        unless allowed.contains dep do
          throwError "{owner} declaration {name} depends on forbidden axiom {dep}"
