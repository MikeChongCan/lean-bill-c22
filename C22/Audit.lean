import Lean
import C22.Constitution
import C22.Analysis

open Lean in
run_cmd do
  let env ← getEnv
  let allowed := [``propext, ``Quot.sound, ``Classical.choice]
  for (name, info) in env.constants do
    if (`C22).isPrefixOf (privateToUserName name) && info.isTheorem then
      for dep in ← collectAxioms name do
        unless allowed.contains dep do
          throwError "{name} depends on forbidden axiom {dep}"
