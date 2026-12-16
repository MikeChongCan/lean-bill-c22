import C22.Constitution

/-!
# The court challenge: who can sue, and when
-/

namespace C22

/-- Ways to put the question before a court. -/
inductive Route
  /-- Cabinet asks the Supreme Court (*Supreme Court Act*, s. 53). It can ask about a draft law:
  *Reference re Same-Sex Marriage*, 2004 SCC 79. -/
  | federalReference
  /-- A person or group asks a court to declare the law invalid (section 52(1)). -/
  | declaration
  /-- A provider asks the Federal Court to review an order or decision (SAAIA 17). -/
  | judicialReview
  deriving DecidableEq, Repr

/-- Facts about the person or group that sues. -/
structure Claimant where
  /-- The law affects the claimant's own rights. -/
  directlyAffected : Prop
  /-- The three factors from *Downtown Eastside*, 2012 SCC 45, and *Council of Canadians with
  Disabilities*, 2022 SCC 27. -/
  seriousIssue : Prop
  genuineInterest : Prop
  reasonableAndEffective : Prop
  /-- The court weighs the three factors together and decides to grant standing. -/
  courtGrantsPublicInterest : Prop

/-- A claimant has standing in its own right, or because the court grants public interest standing.
The three factors inform the court's decision. They are not a checklist that forces it. -/
def Claimant.HasStanding (c : Claimant) : Prop :=
  c.directlyAffected ∨ c.courtGrantsPublicInterest

/-- Facts about one case on one day. -/
structure Case where
  timeline : Timeline
  today : Day
  claimant : Claimant
  measure : Measure
  /-- The court finds that the case is not too early or too hypothetical. -/
  ripe : Prop
  /-- Cabinet chooses to refer the question. -/
  cabinetRefers : Prop
  /-- The Minister made an order or decision about this claimant. -/
  decisionMade : Prop
  /-- SAAIA 17(1): the provider gave the Minister 15 days' notice. -/
  noticeGiven : Prop

/-- When a court can hear the case by each route. -/
def Case.CanBeHeard (c : Case) : Route → Prop
  | .federalReference => c.cabinetRefers
  | .declaration => c.timeline.Enacted c.today ∧ c.claimant.HasStanding ∧ c.ripe
  | .judicialReview =>
      c.timeline.PartTwoInForce c.today ∧ c.claimant.directlyAffected ∧
        c.decisionMade ∧ c.noticeGiven

/-- A claim for a declaration wins if the court can hear it and finds an inconsistency. -/
def Case.DeclarationWins (c : Case) (f : Findings) : Prop :=
  c.CanBeHeard .declaration ∧ f.Inconsistent c.measure

end C22
