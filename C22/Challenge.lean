import C22.Constitution

/-!
# The court challenge: who can sue, and when
-/

namespace C22

/-- Ways to put the question before a court. -/
inductive Route
  /-- The federal cabinet asks the Supreme Court (*Supreme Court Act*, s. 53). It can ask about a
  draft law: *Reference re Same-Sex Marriage*, 2004 SCC 79. -/
  | federalReference
  /-- A provincial cabinet asks its court of appeal, as in *Reference re Impact Assessment Act*,
  2023 SCC 23. -/
  | provincialReference
  /-- A person or group asks a court, usually a provincial superior court, to declare the law
  invalid (section 52(1)). -/
  | declaration
  /-- Judicial review of a Part 2 regulation, order or decision in the Federal Court. -/
  | federalCourtReview
  /-- An accused person challenges the validity of a Part 1 power that produced evidence against
  them. To exclude evidence under section 24(2), the accused must also show a breach of their *own*
  rights (*R. v. Edwards*, [1996] 1 SCR 128). That step is not modelled. -/
  | criminalCase
  deriving DecidableEq, Repr

/-- The person or group that sues. -/
structure Claimant where
  /-- The law affects the claimant's own rights. A company cannot simply rely on the privacy rights
  of its customers. -/
  directlyAffected : Prop
  /-- The court grants public interest standing. It weighs three factors together: a serious issue,
  a genuine interest, and a reasonable and effective way to bring the case (*Downtown Eastside*,
  2012 SCC 45; *Council of Canadians with Disabilities*, 2022 SCC 27). The result is the court's
  decision, so the model takes it as one finding. -/
  publicInterestStanding : Prop
  isProvider : Prop

def Claimant.HasStanding (c : Claimant) : Prop :=
  c.directlyAffected ∨ c.publicInterestStanding

/-- Facts about one case on one day. -/
structure Case where
  timeline : Timeline
  today : Day
  claimant : Claimant
  measure : Measure
  /-- The court finds that the case is not too early or too hypothetical. -/
  ripe : Prop
  federalCabinetRefers : Prop
  provincialCabinetRefers : Prop
  /-- There is a Part 2 regulation, order or decision to review. -/
  actToReview : Prop
  /-- SAAIA 17(1): at least 15 days before it applies, the provider gave the Minister written
  notice with a copy of the notice of application. -/
  noticeGiven : Prop
  /-- *Federal Courts Act*, s. 18.1(2): the case meets the 30-day limit for decisions, has an
  extension, or the limit does not apply. -/
  inTime : Prop
  /-- The power produced evidence that is used against the claimant in a criminal case. -/
  evidenceUsedAgainstClaimant : Prop

/-- When a court can hear the case by each route. -/
def Case.CanBeHeard (c : Case) : Route → Prop
  | .federalReference => c.federalCabinetRefers
  | .provincialReference => c.provincialCabinetRefers
  | .declaration => c.timeline.Enacted c.today ∧ c.claimant.HasStanding ∧ c.ripe
  | .federalCourtReview =>
      c.measure.part = .two ∧ c.timeline.PartTwoInForce c.today ∧ c.actToReview ∧
        c.claimant.HasStanding ∧ c.ripe ∧ c.inTime ∧ (c.claimant.isProvider → c.noticeGiven)
  | .criminalCase =>
      c.measure.part = .one ∧ c.timeline.PartOneInForce c.today ∧ c.evidenceUsedAgainstClaimant

/-- A claim for a declaration wins if the court can hear it and finds an inconsistency. -/
def Case.DeclarationWins (c : Case) (f : Findings) : Prop :=
  c.CanBeHeard .declaration ∧ f.Inconsistent c.measure

end C22
