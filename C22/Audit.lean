import C22.Analysis

/-!
# Audit

The build fails if a main result starts to use `sorry` or a custom axiom. `propext` and
`Quot.sound` are standard Lean axioms.
-/

/-- info: 'C22.post_claim_does_not_follow' depends on axioms: [propext] -/
#guard_msgs in
#print axioms C22.post_claim_does_not_follow

/-- info: 'C22.legality_is_open' depends on axioms: [propext] -/
#guard_msgs in
#print axioms C22.legality_is_open

/-- info: 'C22.retention_can_fall_alone' depends on axioms: [propext] -/
#guard_msgs in
#print axioms C22.retention_can_fall_alone

/-- info: 'C22.path_to_win' does not depend on any axioms -/
#guard_msgs in
#print axioms C22.path_to_win

/-- info: 'C22.presumed_unreasonable_iff' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms C22.presumed_unreasonable_iff

/-- info: 'C22.secrecy_turns_on_section_one' does not depend on any axioms -/
#guard_msgs in
#print axioms C22.secrecy_turns_on_section_one
