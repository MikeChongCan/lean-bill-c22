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
  | saaiaReview
  | csisFederalCourt
  | codeJudge
  /-- The accused challenges a charge or the source of evidence.
  To exclude evidence under section 24(2), the accused must also show a breach of their *own*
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

inductive Guarantee where
  | privacy | speech | fundamentalJustice | fairTrial

/-- Authority.wittwer 21. Assess the entire chain of events. -/
structure Evidence where
  usedAgainstAccused : Prop := False
  producedByPower : Prop := False
  causal : Prop := False
  temporal : Prop := False
  contextual : Prop := False
  remoteOrTenuous : Prop := False

def Evidence.Connected (e : Evidence) : Prop :=
  e.usedAgainstAccused ∧ (e.causal ∨ e.temporal ∨ e.contextual) ∧ ¬ e.remoteOrTenuous

/-- Facts for a written provider application after receipt of a demand. -/
structure DemandApplication where
  businessDaysSinceReceipt : Nat
  beforeConfirmationDue : Prop
  priorServiceAndFormNotice : Prop
  officerNotifiedBeforeDue : Prop
  inReceivingDistrict : Prop

/-- The provider is the claimant when the claimant is a provider. Disclosure
concerns this provider's order. The context tests the enabling statute, while
the actual instrument can go beyond it. -/
structure Case where
  timeline : Timeline
  today : Day
  provider : ProviderStatus
  instrument : Instrument
  disclosure : Disclosure := ⟨False, False, none⟩
  claimant : Claimant
  context : Context
  scope : context.WithinStatute
  ripe : Prop
  federalCabinetRefers : Prop := False
  provincialCabinetRefers : Prop := False
  writtenNoticeWithCopy : Option Day := none
  regulationNoticeApplies : Prop := False
  regulationDeadlineApplies : Prop := False
  communicated : Option Day := none
  extensionGranted : Prop := False
  evidence : Guarantee → Evidence := fun _ => {}
  /-- The proceeding for the particular Part 2 provision being challenged. -/
  proceeding : Option Proceeding := none
  demand : Option DemandApplication := none

def Case.measure (k : Case) := k.context.measure

def Case.Barred (k : Case) : Prop :=
  ∃ o, k.provider.order = some o ∧ k.disclosure.Barred o k.timeline k.today

/-- For retention, review the provider's regulation or order. For capabilities,
review its order. For secrecy, review its section 15 decision. -/
inductive Target where
  | regulation (r : Regulation)
  | order (o : MinisterialOrder)
  | disclosure (o : MinisterialOrder) (d : DisclosureDecision)

def Case.target (k : Case) : Option Target := do
  match k.context, k.instrument with
  | .retention _, .regulation => return .regulation (← k.provider.regulation)
  | .retention _, .order =>
    let o ← k.provider.order
    let .retain _ := o.duty | none
    return .order o
  | .capability, .order =>
    let o ← k.provider.order
    let .capability := o.duty | none
    return .order o
  | .secrecy, .order => return .disclosure (← k.provider.order) (← k.disclosure.decision)
  | _, _ => none

def Target.made : Target → Day
  | .regulation r => r.made
  | .order o => o.made
  | .disclosure _ d => d.made

def Target.NeedsNotice (t : Target) (k : Case) : Prop :=
  match t with
  | .regulation _ => k.regulationNoticeApplies
  | _ => True

def Target.HasDeadline (t : Target) (k : Case) : Prop :=
  match t with
  | .regulation _ => k.regulationDeadlineApplies
  | _ => True

/-- SAAIA 17(1) and Interpretation Act 27(1). Exclude both end days.
Require an existing target. Assume ordinary days without holiday adjustments. -/
def Case.noticeGiven (k : Case) (made : Day) : Prop :=
  ∃ day, k.writtenNoticeWithCopy = some day ∧ made ≤ day ∧ day + 16 ≤ k.today

/-- Federal Courts Act 18.1(2) and Interpretation Act 27(2),(5).
Exclude the communication day when counting the 30 days. -/
def Case.inTime (k : Case) (t : Target) : Prop :=
  ∀ start, k.communicated = some start →
    t.made ≤ start ∧ start ≤ k.today ∧
      (t.HasDeadline k → k.extensionGranted ∨ k.today ≤ start + 30)

/-- A made instrument can be challenged before it applies if the court finds
the dispute ripe. A section 15 decision needs an existing order. Section 14(c)
also covers past orders, so the order need not still be operative. -/
def Case.Reviewable (k : Case) (t : Target) : Prop :=
  k.target = some t ∧ k.timeline.PartTwoTiming t.made k.today .review ∧
  (match t with
    | .disclosure o d => d.Follows o k.timeline
    | _ => True) ∧
  k.claimant.HasStanding ∧ k.ripe ∧ k.inTime t ∧
  (k.claimant.isProvider → t.NeedsNotice k → k.noticeGiven t.made) ∧
  (∀ day, k.writtenNoticeWithCopy = some day → t.made ≤ day ∧ day ≤ k.today)

/-- Code 487.0121(8)-(9) and CSIS Act 20.23 with Form 0.2. -/
def Case.CanBeHeard (k : Case) : Route → Prop
  | .federalReference => k.federalCabinetRefers
  | .provincialReference => k.provincialCabinetRefers
  | .declaration => k.timeline.Enacted k.today ∧ k.claimant.HasStanding ∧ k.ripe
  | .saaiaReview => ∃ t, k.Reviewable t
  | .csisFederalCourt =>
    k.measure = .csisDemand ∧ k.timeline.PartOneInForce k.today ∧ k.claimant.isProvider ∧
      ∃ a, k.demand = some a ∧ a.businessDaysSinceReceipt ≤ 5 ∧
        a.beforeConfirmationDue ∧ a.priorServiceAndFormNotice
  | .codeJudge =>
    k.measure = .confirmationDemand ∧ k.timeline.PartOneInForce k.today ∧ k.claimant.isProvider ∧
      ∃ a, k.demand = some a ∧ a.businessDaysSinceReceipt ≤ 5 ∧
        a.officerNotifiedBeforeDue ∧ a.inReceivingDistrict
  | .criminalCase =>
    match k.measure.part with
    | .one => k.timeline.PartOneInForce k.today ∧
        ∃ g, (k.evidence g).usedAgainstAccused ∧ (k.evidence g).producedByPower
    | .two => k.timeline.PartTwoInForce k.today ∧
        (k.proceeding = some .prosecution41 ∨ ∃ g, (k.evidence g).Connected)

theorem part_two_criminal (k : Case) (part : k.measure.part = .two)
    (active : k.timeline.PartTwoInForce k.today)
    (basis : k.proceeding = some .prosecution41 ∨ ∃ g, (k.evidence g).Connected) :
    k.CanBeHeard .criminalCase := by
  simp [Case.CanBeHeard, part, active, basis]

end C22
