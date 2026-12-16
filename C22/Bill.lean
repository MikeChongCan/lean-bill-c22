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
  partTwoStart : Option Day

/-- The bill is enacted once it has royal assent. -/
def Timeline.Enacted (t : Timeline) (today : Day) : Prop :=
  ∃ a, t.royalAssent = some a ∧ a ≤ today

/-- Clause 40: Part 1 starts on the 180th day after royal assent.
Clause 39 (coordinating amendments) is an exception and is not modelled. -/
def Timeline.PartOneInForce (t : Timeline) (today : Day) : Prop :=
  ∃ a, t.royalAssent = some a ∧ a + 180 ≤ today

/-- Clause 47: Part 2 starts on a day fixed by order of the Governor in Council. -/
def Timeline.PartTwoInForce (t : Timeline) (today : Day) : Prop :=
  ∃ a d, t.royalAssent = some a ∧ t.partTwoStart = some d ∧ a ≤ d ∧ d ≤ today

inductive InstrumentUse where
  | review
  | effect (forCommencement : Prop)

/-- Federal Interpretation Act s. 7. After assent, advance action must serve
commencement. Ordinary obligations take effect only once Part 2 starts. The
model excludes any early effects strictly needed to prepare for commencement.
It assumes storage is an ordinary duty. Review can precede binding effect. -/
def Timeline.PartTwoTiming (t : Timeline) (made today : Day) (use : InstrumentUse) : Prop :=
  t.Enacted made ∧ made ≤ today ∧
    match use with
    | .review => True
    | .effect preparatory => t.PartTwoInForce today ∧ (t.PartTwoInForce made ∨ preparatory)

/-! ## Metadata retention (SAAIA sections 5 to 12) -/

/-- Features of the data in the particular transaction. The link is to observed
anonymous activity. Location alone carries no automatic legal consequence here. -/
structure Information where
  includesIP : Bool
  linksActivity : Bool
  showsLocation : Bool

/-- A rule that tells a provider to keep a category of metadata. -/
structure RetentionRule where
  data : Information
  months : Nat
  /-- SAAIA 5(2)(d): the period is reasonable. -/
  reasonablePeriod : Prop
  revealsContent : Bool
  revealsBrowsingHistory : Bool
  revealsSocialMediaActivity : Bool

/-- SAAIA 5(2)(d): a reasonable period, six months at most. SAAIA 5(4): three kinds of data are
excluded. -/
def RetentionRule.WithinAct (r : RetentionRule) : Prop :=
  r.months ≤ 6 ∧ r.reasonablePeriod ∧ r.revealsContent = false ∧
    r.revealsBrowsingHistory = false ∧ r.revealsSocialMediaActivity = false

/-- A cabinet regulation that requires retention, under SAAIA 5(2)(d). -/
structure Regulation where
  rule : RetentionRule
  made : Day
  inForceFrom : Day
  /-- SAAIA 5(3): cabinet took the listed factors into account. -/
  factorsConsidered : Prop
  /-- SAAIA 5(4.1): cabinet is satisfied that the category and all its elements are essential. -/
  categoryEssential : Prop
  /-- SAAIA 5(5): compliance would introduce a systemic vulnerability, or the provider
  could not fix one. Then it does not have to obey it. -/
  needsSystemicVulnerability : Prop
  forCommencement : Prop := False

/-- The express conditions on a retention regulation. The final text has no express "necessary and
proportionate" condition here: the House rejected Senate amendments 4(b)(ii) to (vi). It said that
cabinet must consider this in any case. -/
def Regulation.MeetsAct (r : Regulation) : Prop :=
  r.rule.WithinAct ∧ r.factorsConsidered ∧ r.categoryEssential ∧ r.made ≤ r.inForceFrom

/-- One challenged term of a section 7 order. -/
inductive Duty where
  | retain (rule : RetentionRule)
  | capability

def Duty.WithinAct : Duty → Prop
  | .retain r => r.WithinAct
  | .capability => True

/-- Capability design limits are outside the model. -/
structure MinisterialOrder where
  duty : Duty
  made : Day
  validFrom : Day
  /-- The last day of the period that the order specifies. -/
  validUntil : Day
  revokedOn : Option Day
  /-- SAAIA 7(1.1) to (1.3): the Minister weighed the public interest in disclosure and, if
  disclosure is appropriate, the order says so. -/
  disclosureHandled : Prop
  /-- SAAIA 7(2): written approval by the Intelligence Commissioner. -/
  commissionerApproved : Prop
  /-- SAAIA 7(3): the Minister took the listed factors into account and is satisfied that the order
  as a whole is necessary and proportional. -/
  ministerSatisfiedProportional : Prop
  /-- SAAIA 8: the provider could make representations. -/
  providerHeard : Prop
  /-- SAAIA 8.1: the provider asked for the advisory committee. -/
  committeeRequested : Prop
  /-- The committee was consulted, and the Intelligence Commissioner received its material. -/
  committeeConsulted : Prop
  /-- SAAIA 7(5): compliance would introduce a systemic vulnerability, or the provider
  could not fix one. Then it does not have to obey it. -/
  needsSystemicVulnerability : Prop
  forCommencement : Prop := False

/-- The express conditions on an order that requires retention. Two years is at most 731 days (with
a leap day), and the model counts the first and the last day. -/
def MinisterialOrder.MeetsAct (o : MinisterialOrder) : Prop :=
  o.duty.WithinAct ∧ o.validFrom ≤ o.validUntil ∧ o.validUntil < o.validFrom + 731 ∧
    o.disclosureHandled ∧ o.commissionerApproved ∧ o.ministerSatisfiedProportional ∧
    o.providerHeard ∧ (o.committeeRequested → o.committeeConsulted) ∧ o.made ≤ o.validFrom

/-- SAAIA 10: the order applies on this day. -/
def MinisterialOrder.ActiveOn (o : MinisterialOrder) (today : Day) : Prop :=
  o.validFrom ≤ today ∧ today ≤ o.validUntil ∧ ∀ d, o.revokedOn = some d → today < d

/-- The legal position of one provider on one day. -/
structure ProviderStatus where
  /-- The provider's class is in the schedule of core providers. -/
  isCoreProvider : Prop
  regulation : Option Regulation
  order : Option MinisterialOrder
  /-- SAAIA 6(1), 6(3) and 6(5): an exemption applies, an application for one is pending, or the
  Minister refused it but set a later day to comply. This lifts duties under a regulation, not
  under an order. -/
  exemptForNow : Prop
  /-- SAAIA 12: an inconsistent order prevails over the regulation. -/
  inconsistentTerms : Prop

def MinisterialOrder.Operative (o : MinisterialOrder) (t : Timeline) (day : Day) : Prop :=
  t.PartTwoTiming o.made day (.effect o.forCommencement) ∧
    o.MeetsAct ∧ o.ActiveOn day ∧ ¬ o.needsSystemicVulnerability

/-- SAAIA 12. Compare the particular terms in dispute. -/
def ProviderStatus.Displaced (p : ProviderStatus) (t : Timeline) (day : Day) : Prop :=
  p.inconsistentTerms ∧ ∃ o, p.order = some o ∧ o.Operative t day

theorem no_order_no_displacement (p : ProviderStatus) (t : Timeline) (day : Day)
    (h : p.order = none) :
    ¬ p.Displaced t day := by
  rintro ⟨_, o, present, _⟩
  simp [h] at present

/-- A regulation requires this provider to keep metadata today. -/
def ProviderStatus.RetainByRegulation (p : ProviderStatus) (t : Timeline) (today : Day) : Prop :=
  p.isCoreProvider ∧ ¬ p.exemptForNow ∧ ¬ p.Displaced t today ∧
    ∃ r, p.regulation = some r ∧
      t.PartTwoTiming r.made today (.effect r.forCommencement) ∧
      r.MeetsAct ∧ r.inForceFrom ≤ today ∧ ¬ r.needsSystemicVulnerability

/-- A ministerial order requires this provider to keep metadata today. -/
def ProviderStatus.RetainByOrder (p : ProviderStatus) (t : Timeline) (today : Day) : Prop :=
  ∃ o, p.order = some o ∧ o.Operative t today ∧ ∃ r, o.duty = .retain r

/-- A provider must keep metadata only if Part 2 is in force and a regulation or an order requires
it. -/
def MustRetain (t : Timeline) (today : Day) (p : ProviderStatus) : Prop :=
  p.RetainByRegulation t today ∨ p.RetainByOrder t today

/-! ## The powers that a court could be asked to review -/

/-- The seven measures in this model. The bill contains more. -/
inductive Measure
  /-- *Criminal Code* 487.0121: police demand that a telecom confirms a client. -/
  | confirmationDemand
  /-- *CSIS Act* 20.22: the same kind of demand, made by CSIS. -/
  | csisDemand
  /-- *Criminal Code* 487.0142: a judge orders production of subscriber information. In this model:
  the specific information varies by request. -/
  | subscriberOrder
  /-- *Criminal Code* 487.11(b): police seize that information without an order, when the conditions
  for an order exist but urgency makes it impracticable to get one. -/
  | urgentSeizure
  /-- SAAIA 5(2)(d) and 7(1): keep metadata for up to six months. -/
  | metadataRetention
  /-- SAAIA 5(2)(a), (b) and 7(1): build access capabilities. -/
  | accessCapability
  /-- SAAIA 14: do not disclose an order and related information. -/
  | orderSecrecy
  deriving DecidableEq, Repr

inductive BillPart
  | one
  | two
  deriving DecidableEq, Repr

/-- The Part of the bill that contains the measure. -/
def Measure.part : Measure → BillPart
  | .confirmationDemand | .csisDemand | .subscriberOrder | .urgentSeizure => .one
  | .metadataRetention | .accessCapability | .orderSecrecy => .two

/-- The test about a specific person or offence that the text expressly asks for. -/
inductive Threshold
  | noExpressSuspicion
  | reasonableSuspicion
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
For capability duties this describes individual approval if a search is found.
CSIS 20.22 has no separate suspicion test. Its section 12 or 16 mandate still applies.

Retention has no person-by-person approval. The Intelligence Commissioner approves a ministerial
order as a whole, and does not approve a regulation. A provider can ask a judge to cancel a
confirmation demand, but only after it was made. -/
def Measure.safeguards : Measure → Option Safeguards
  | .confirmationDemand => some ⟨.noPriorApproval, .reasonableSuspicion⟩
  | .csisDemand => some ⟨.noPriorApproval, .noExpressSuspicion⟩
  | .subscriberOrder => some ⟨.judge, .reasonableSuspicion⟩
  | .urgentSeizure => some ⟨.noPriorApproval, .reasonableSuspicion⟩
  | .metadataRetention => some ⟨.noPriorApproval, .noExpressSuspicion⟩
  | .accessCapability => some ⟨.noPriorApproval, .noExpressSuspicion⟩
  | .orderSecrecy => none

/-- SAAIA 5(6) and 7(1). Neither route itself authorizes customer data access. -/
inductive Instrument where
  | regulation | order

def Instrument.grantsAccess : Instrument → Bool
  | .regulation | .order => false

/-- Match the operative duty to the challenged category and instrument. -/
def ProviderStatus.Compelled (p : ProviderStatus) (t : Timeline) (day : Day)
    (r : RetentionRule) (kind : Instrument) : Prop :=
  match kind with
  | .regulation => p.RetainByRegulation t day ∧ ∃ x, p.regulation = some x ∧ x.rule = r
  | .order => p.RetainByOrder t day ∧ ∃ x, p.order = some x ∧ x.duty = .retain r

/-- The specific provisions examined for later notice to the data subject.
Neither Code 487.11(b) nor SAAIA 14 mandates it. Other laws are outside this lookup. -/
def Measure.laterNotice : Measure → Option Bool
  | .urgentSeizure | .orderSecrecy => some false
  | _ => none

/-- SAAIA 15(1). Terms can exclude the proposed publication. -/
inductive Permission where
  | refused
  | unconditional
  | conditional (termsMet : Prop)

def Permission.Covers : Permission → Prop
  | .refused => False
  | .unconditional => True
  | .conditional met => met

/-- A decision on a provider request concerning its section 7 order. -/
structure DisclosureDecision where
  made : Day
  permission : Permission
  /-- Section 15(2.1), separate from the section 7 balance. -/
  ministerBalanced : Prop
  forCommencement : Prop := False

structure Disclosure where
  permittedByOrder : Prop
  otherwisePermitted : Prop
  decision : Option DisclosureDecision

/-- The section 7 order must already exist when the section 15 decision is made.
Section 14(c) also covers past orders. -/
def DisclosureDecision.Follows (d : DisclosureDecision) (o : MinisterialOrder) (t : Timeline) :
    Prop :=
  t.PartTwoTiming o.made d.made .review

def Disclosure.Barred (a : Disclosure) (o : MinisterialOrder) (t : Timeline) (day : Day) : Prop :=
  t.PartTwoTiming o.made day (.effect o.forCommencement) ∧
    ¬ (a.permittedByOrder ∨ a.otherwisePermitted ∨
      ∃ d, a.decision = some d ∧ d.Follows o t ∧
        t.PartTwoTiming d.made day (.effect d.forCommencement) ∧ d.permission.Covers)

/-- Alternative proceedings for a breach of section 14. -/
inductive Proceeding
  | prosecution41
  | violation29

/-- SAAIA 41(1)(a) and (2) impose a summary conviction fine.
Sections 28 and 29 provide a compliance penalty. -/
def Proceeding.summaryConviction : Proceeding → Bool
  | .prosecution41 => true
  | .violation29 => false

/-- The police cases concern requests to providers. An urgent taking need not be
a request. Model only the subscriber branch of Code 487.11(b). -/
inductive Context where
  | confirmation (data : Information)
  | csis (data : Information)
  | subscriber (data : Information)
  | urgent (data : Information) (byRequest : Bool)
  | retention (rule : RetentionRule)
  | capability
  | secrecy

def Context.measure : Context → Measure
  | .confirmation _ => .confirmationDemand
  | .csis _ => .csisDemand
  | .subscriber _ => .subscriberOrder
  | .urgent .. => .urgentSeizure
  | .retention _ => .metadataRetention
  | .capability => .accessCapability
  | .secrecy => .orderSecrecy

def Context.policeRequest : Context → Option Information
  | .subscriber i | .urgent i true => some i
  | _ => none

/-- Lawful categories for testing the enabling provision. -/
def Context.WithinStatute : Context → Prop
  | .retention r => r.WithinAct
  | _ => True

end C22
