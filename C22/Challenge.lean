import C22.Bill
import C22.Authorities

/-!
# The court challenge: who can sue, and when
-/

namespace C22

/-- Ways to put the question before a court. -/
inductive Route
  /-- The federal cabinet asks the Supreme Court (*Supreme Court Act*, s. 53). It can ask about a
  draft law: Authority.marriage. -/
  | federalReference
  /-- A provincial cabinet asks its court of appeal, as in Authority.impact. -/
  | provincialReference
  /-- A person or group asks a court, usually a provincial superior court, to declare the law
  invalid (section 52(1)). -/
  | declaration
  /-- Judicial review of a Part 2 regulation, order or decision in the Federal Court. -/
  | federalCourtReview
  /-- An accused person challenges the validity of a Part 1 power that produced evidence against
  them. To exclude evidence under section 24(2), the accused must also show a breach of their *own*
  rights (Authority.edwards). See Remedy. -/
  | criminalCase
  deriving DecidableEq, Repr

/-- The person or group that sues. -/
structure Claimant where
  /-- The law affects the claimant's own rights. A company cannot simply rely on the privacy rights
  of its customers. -/
  directlyAffected : Prop
  /-- The court grants public interest standing. It weighs three factors together: a serious issue,
  a genuine interest, and a reasonable and effective way to bring the case (Authority.downtown and
  Authority.disabilities). The model takes the court decision as one finding. -/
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
  writtenNoticeWithCopy : Option Day
  /-- Section 17 names orders and decisions. Classification of regulations is open. -/
  noticeApplies : Prop
  /-- *Federal Courts Act*, s. 18.1(2): the case meets the 30-day limit for decisions, has an
  extension, or the limit does not apply. -/
  communicated : Option Day
  extendedOrExempt : Prop
  /-- The power produced evidence that is used against the claimant in a criminal case. -/
  evidenceUsedAgainstClaimant : Prop

def Case.noticeGiven (c : Case) : Prop :=
  ∃ day, c.writtenNoticeWithCopy = some day ∧ day + 15 ≤ c.today

/-- Assume ordinary calendar days. A decision yet to be communicated has
not started the clock. Ripeness remains a separate question. -/
def Case.inTime (c : Case) : Prop :=
  c.extendedOrExempt ∨ c.communicated = none ∨
    ∃ day, c.communicated = some day ∧ day ≤ c.today ∧ c.today ≤ day + 30

/-- When a court can hear the case by each route. -/
def Case.CanBeHeard (c : Case) : Route → Prop
  | .federalReference => c.federalCabinetRefers
  | .provincialReference => c.provincialCabinetRefers
  | .declaration => c.timeline.Enacted c.today ∧ c.claimant.HasStanding ∧ c.ripe
  | .federalCourtReview =>
      c.measure.part = .two ∧ c.timeline.PartTwoInForce c.today ∧ c.actToReview ∧
        c.claimant.HasStanding ∧ c.ripe ∧ c.inTime ∧
        (c.claimant.isProvider → c.noticeApplies → c.noticeGiven)
  | .criminalCase =>
      c.measure.part = .one ∧ c.timeline.PartOneInForce c.today ∧ c.evidenceUsedAgainstClaimant

end C22
