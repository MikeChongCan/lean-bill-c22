/-!
# The bill: what Bill C-22 says

This file models the text of Bill C-22 (45th Parliament, 1st Session): the version the House
passed on 2026-06-18, plus the Senate amendments that survived on 2026-12-14.

Nothing here is a legal opinion. Each definition names the clause that it models.
"SAAIA" is the *Supporting Authorized Access to Information Act*, enacted by clause 41.
-/

namespace C22

/-- A calendar day, counted from any fixed start day. -/
abbrev Day := Nat

/-! ## Commencement (clauses 40 and 47) -/

/-- The events that decide which Part is in force. `none` means "has not happened". -/
structure Timeline where
  royalAssent : Option Day
  /-- The day that cabinet fixes for Part 2 by order (clause 47). -/
  partTwoOrder : Option Day

/-- The bill is enacted once it has royal assent. -/
def Timeline.Enacted (t : Timeline) (today : Day) : Prop :=
  ∃ a, t.royalAssent = some a ∧ a ≤ today

/-- Clause 40: Part 1 starts on the 180th day after royal assent.
Clause 39 (coordinating amendments) is an exception and is not modelled. -/
def Timeline.PartOneInForce (t : Timeline) (today : Day) : Prop :=
  ∃ a, t.royalAssent = some a ∧ a + 180 ≤ today

/-- Clause 47: Part 2 starts on a day fixed by order of the Governor in Council. -/
def Timeline.PartTwoInForce (t : Timeline) (today : Day) : Prop :=
  t.Enacted today ∧ ∃ d, t.partTwoOrder = some d ∧ d ≤ today

/-! ## Metadata retention (SAAIA sections 5 and 7) -/

/-- A rule that tells a provider to keep a category of metadata. -/
structure RetentionRule where
  months : Nat
  revealsContent : Bool
  revealsBrowsingHistory : Bool
  revealsSocialMediaActivity : Bool

/-- SAAIA 5(2)(d): six months at most. SAAIA 5(4): three kinds of data are excluded. -/
def RetentionRule.WithinAct (r : RetentionRule) : Prop :=
  r.months ≤ 6 ∧ r.revealsContent = false ∧
    r.revealsBrowsingHistory = false ∧ r.revealsSocialMediaActivity = false

/-- A cabinet regulation under SAAIA 5(2)(d). -/
structure Regulation where
  rule : RetentionRule
  /-- SAAIA 5(4.1): cabinet is satisfied that the category is essential. -/
  categoryEssential : Prop
  /-- Whether the regulation is in fact necessary and proportionate. The Act does not state this
  as a condition: the House rejected Senate amendment 4(b)(ii). -/
  necessaryAndProportionate : Prop

/-- The conditions that the Act expressly puts on a retention regulation. -/
def Regulation.MeetsAct (r : Regulation) : Prop :=
  r.rule.WithinAct ∧ r.categoryEssential

/-- A ministerial order under SAAIA 7(1). -/
structure MinisterialOrder where
  rule : RetentionRule
  /-- SAAIA 7(1): two years at most. -/
  validMonths : Nat
  /-- SAAIA 7(2): approval by the Intelligence Commissioner. -/
  commissionerApproved : Prop
  /-- SAAIA 8: the provider could make representations. -/
  providerHeard : Prop
  /-- SAAIA 7(3), as amended in December 2026: the Minister is satisfied that the order as a whole
  is necessary and proportional. -/
  ministerSatisfiedProportional : Prop

/-- The conditions that the Act expressly puts on an order that contains a retention rule. -/
def MinisterialOrder.MeetsAct (o : MinisterialOrder) : Prop :=
  o.rule.WithinAct ∧ o.validMonths ≤ 24 ∧ o.commissionerApproved ∧
    o.providerHeard ∧ o.ministerSatisfiedProportional

/-- What the government has done so far about one provider. -/
structure Instruments where
  /-- Whether the provider's class is in the schedule of core providers. -/
  isCoreProvider : Prop
  regulation : Option Regulation
  order : Option MinisterialOrder

/-- A provider must keep metadata only if Part 2 is in force **and** a regulation covers it as a
core provider, or a ministerial order names it. -/
def MustRetain (t : Timeline) (today : Day) (i : Instruments) : Prop :=
  t.PartTwoInForce today ∧
    ((i.isCoreProvider ∧ ∃ r, i.regulation = some r ∧ r.MeetsAct) ∨
      ∃ o, i.order = some o ∧ o.MeetsAct)

/-! ## The powers that a court could be asked to review -/

/-- The five measures in this model. The bill contains more. -/
inductive Measure
  /-- *Criminal Code* 487.0121: confirm that a person is a client. -/
  | confirmationDemand
  /-- *Criminal Code* 487.0142: produce subscriber information. -/
  | subscriberOrder
  /-- SAAIA 5(2)(d) and 7(1): keep metadata for up to six months. -/
  | metadataRetention
  /-- SAAIA 5(2)(a), (b) and 7(1): build access capabilities. -/
  | accessCapability
  /-- SAAIA 14: do not disclose an order. -/
  | orderSecrecy
  deriving DecidableEq, Repr

/-- The suspicion about a specific person or offence that the text asks for. -/
inductive Threshold
  | noSuspicion
  | reasonableSuspicion
  | reasonableBelief
  deriving DecidableEq, Repr

/-- Who must approve before the power is used on a specific person. -/
inductive Approval
  | noPriorApproval
  | judge
  deriving DecidableEq, Repr

/-- The safeguards that apply when a measure takes or stores one person's information. -/
structure Safeguards where
  approval : Approval
  threshold : Threshold
  deriving DecidableEq, Repr

/-- The safeguards in the text, for the measures that take or store personal information.
`none` means that the measure does not do that by itself.

Retention has no person-by-person approval. The Intelligence Commissioner approves a ministerial
order as a whole, and does not approve a regulation. -/
def Measure.safeguards : Measure → Option Safeguards
  | .confirmationDemand => some ⟨.noPriorApproval, .reasonableSuspicion⟩
  | .subscriberOrder => some ⟨.judge, .reasonableSuspicion⟩
  | .metadataRetention => some ⟨.noPriorApproval, .noSuspicion⟩
  | .accessCapability => none
  | .orderSecrecy => none

end C22
