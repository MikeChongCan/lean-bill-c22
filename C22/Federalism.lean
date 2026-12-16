import C22.SectionEight

namespace C22

/-- Characterization after considering purpose and effects. The provincial case
means property and civil rights alone, excluding an independent federal aspect. -/
inductive Substance where
  | procedure
  | criminal (prohibition penalty publicPurpose : Prop)
  | propertyAndCivilRights
  | otherFederal

structure Division where
  substance : Measure → Substance
  validFederalScheme : Measure → Prop
  /-- The court assesses integration at the level required by the encroachment. -/
  sufficientlyIntegrated : Measure → Prop

/-- Authority.genetic 66-67 and Authority.lacombe 42-43. Selected routes only.
Section 91(27) includes criminal procedure. Section 92(13) is provincial. -/
def Division.Valid (d : Division) (m : Measure) : Prop :=
  match d.substance m with
  | .procedure => m.part = .one
  | .criminal ban penalty purpose => ban ∧ penalty ∧ purpose
  | .propertyAndCivilRights =>
      m.part = .two ∧ d.validFederalScheme m ∧ d.sufficientlyIntegrated m
  | .otherFederal => True

theorem subscriber_procedure (d : Division) (h : d.substance .subscriberOrder = .procedure) :
    d.Valid .subscriberOrder := by
  unfold Division.Valid
  rw [h]
  exact rfl

theorem ancillary_retention (d : Division)
    (h : d.substance .metadataRetention = .propertyAndCivilRights) :
    d.Valid .metadataRetention ↔
      d.validFederalScheme .metadataRetention ∧ d.sufficientlyIntegrated .metadataRetention := by
  simp [Division.Valid, h, Measure.part]

/-- SAAIA 14 and 41. Assume the court identifies this prohibition and its
summary penalty as the substance of the impugned law. -/
theorem secrecy_criminal (d : Division) (a : Disclosure) (ban : a.Barred) (purpose : Prop)
    (h : d.substance .orderSecrecy =
      .criminal a.Barred (Proceeding.prosecution41.summaryConviction = true) purpose) :
    d.Valid .orderSecrecy ↔ purpose := by
  simp [Division.Valid, h, ban, Proceeding.summaryConviction]

end C22
