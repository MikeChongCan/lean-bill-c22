import C22.SectionEight

namespace C22

/-- Characterization after considering purpose and effects. The provincial case
means property and civil rights alone, excluding an independent federal aspect. -/
inductive Substance where
  | procedure
  | criminal (prohibition penalty criminalLawPurpose : Prop)
  | propertyAndCivilRights
  | otherFederal

structure Division where
  substance : Measure → Substance
  validFederalScheme : Measure → Prop
  /-- The court assesses integration at the level required by the encroachment. -/
  sufficientlyIntegrated : Measure → Prop

/-- Authority.firearms 27 and Authority.lacombe 42-43. Selected routes only.
Section 91(27) includes criminal procedure. Section 92(13) is provincial. -/
def Division.Valid (d : Division) (m : Measure) : Prop :=
  match d.substance m with
  | .procedure => True
  | .criminal ban penalty purpose =>
      match m with
      | .orderSecrecy => Proceeding.prosecution41.summaryConviction = true ∧ purpose
      | _ => ban ∧ penalty ∧ purpose
  | .propertyAndCivilRights =>
      d.validFederalScheme m ∧ d.sufficientlyIntegrated m
  | .otherFederal => True

theorem criminal_procedure (d : Division) (m : Measure) (h : d.substance m = .procedure) :
    d.Valid m := by
  simp [Division.Valid, h]

theorem ancillary_validity (d : Division) (m : Measure)
    (h : d.substance m = .propertyAndCivilRights) :
    d.Valid m ↔ d.validFederalScheme m ∧ d.sufficientlyIntegrated m := by
  simp [Division.Valid, h]

/-- SAAIA 14 is a prohibition. Section 41 attaches a fine. Neither fact
depends on the decision about any particular proposed publication. -/
theorem secrecy_criminal (d : Division) (ban penalty purpose : Prop)
    (h : d.substance .orderSecrecy = .criminal ban penalty purpose) :
    d.Valid .orderSecrecy ↔ purpose := by
  simp [Division.Valid, h, Proceeding.summaryConviction]

end C22
