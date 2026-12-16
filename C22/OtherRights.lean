import C22.Expression

namespace C22

structure Deprivation where
  lifeLibertyOrSecurity : Prop
  sufficientCausalLink : Prop
  arbitrary : Prop
  overbroad : Prop
  grosslyDisproportionate : Prop

/-- Authority.bedford. Only three principles of fundamental justice are tested. -/
def Deprivation.SectionSeven (x : Deprivation) : Prop :=
  x.lifeLibertyOrSecurity ∧ x.sufficientCausalLink ∧
    (x.arbitrary ∨ x.overbroad ∨ x.grosslyDisproportionate)

structure Charge where
  process : Proceeding
  criminalInSubstance : Prop
  truePenalConsequence : Prop
  fairTrialDenied : Prop

/-- Authority.wigglesworth and Authority.guindon. Consider a person facing
proceedings. The administrative label does not settle their substance. -/
def Charge.SectionEleven (x : Charge) : Prop :=
  x.process.summaryConviction = true ∨ x.criminalInSubstance ∨ x.truePenalConsequence

theorem different_proceedings (x : Charge) (admin : ¬ x.criminalInSubstance)
    (penalty : ¬ x.truePenalConsequence) :
    { x with process := .prosecution41 }.SectionEleven ∧
    ¬ { x with process := .violation29 }.SectionEleven := by
  simp [Charge.SectionEleven, Proceeding.summaryConviction, admin, penalty]

end C22
