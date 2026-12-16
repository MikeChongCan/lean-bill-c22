import C22.Analysis

/-!
# Audit

The build fails if a theorem listed in the README starts to use `sorry` or a custom axiom.
`propext` and `Quot.sound` are standard Lean axioms.
-/

/-- info: 'C22.post_claim_does_not_follow' depends on axioms: [propext] -/
#guard_msgs in
#print axioms C22.post_claim_does_not_follow

/-- info: 'C22.retention_by_day_180_is_possible' does not depend on any axioms -/
#guard_msgs in
#print axioms C22.retention_by_day_180_is_possible

/-- info: 'C22.expired_order_requires_nothing' does not depend on any axioms -/
#guard_msgs in
#print axioms C22.expired_order_requires_nothing

/-- info: 'C22.government_must_justify_iff' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms C22.government_must_justify_iff

/-- info: 'C22.retention_turns_on_section_eight' does not depend on any axioms -/
#guard_msgs in
#print axioms C22.retention_turns_on_section_eight

/-- info: 'C22.secrecy_turns_on_section_one' does not depend on any axioms -/
#guard_msgs in
#print axioms C22.secrecy_turns_on_section_one

/-- info: 'C22.premises_do_not_decide' depends on axioms: [propext] -/
#guard_msgs in
#print axioms C22.premises_do_not_decide

/-- info: 'C22.no_declaration_before_assent' does not depend on any axioms -/
#guard_msgs in
#print axioms C22.no_declaration_before_assent

/-- info: 'C22.part_one_not_in_federal_court_review' depends on axioms: [propext] -/
#guard_msgs in
#print axioms C22.part_one_not_in_federal_court_review

/-- info: 'C22.one_path_to_win' does not depend on any axioms -/
#guard_msgs in
#print axioms C22.one_path_to_win
