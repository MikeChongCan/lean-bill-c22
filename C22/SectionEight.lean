import C22.Bill
import C22.Authorities

namespace C22

/-- The police cases concern requests to providers. An urgent taking need not be
a request. Model only the subscriber branch of Code 487.11(b). -/
inductive Context where
  | confirmation (data : Information)
  | csis (data : Information)
  | subscriber (data : Information)
  | urgent (data : Information) (byRequest : Bool)
  | retention (rule : RetentionRule)
  | capability
  | secrecy (disclosure : Disclosure)

def Context.measure : Context → Measure
  | .confirmation _ => .confirmationDemand
  | .csis _ => .csisDemand
  | .subscriber _ => .subscriberOrder
  | .urgent .. => .urgentSeizure
  | .retention _ => .metadataRetention
  | .capability => .accessCapability
  | .secrecy _ => .orderSecrecy

def Context.policeRequest : Context → Option Information
  | .confirmation i | .subscriber i | .urgent i true => some i
  | _ => none

inductive Side where
  | government | challenger

inductive Guarantee where
  | privacy | speech | fundamentalJustice | fairTrial

inductive Question where
  | expectation | intrusion | reasonable
  | justification (right : Guarantee)

/-- On reasonableness the challenger proves a defect and the government proves
reasonableness. Silence on both sides is possible. -/
structure Record where
  proved : Side → Question → Context → Prop
  exclusive : ∀ q c, proved .government q c → ¬ proved .challenger q c

/-- Authority.hunter and Authority.collins. Assume a valid judicial approval where listed. -/
def Safeguards.onus (s : Safeguards) : Side :=
  if s.approval = .judge then .challenger else .government

/-- Authority.collins, law limb only. Assume lawful and reasonable execution.
Authority.goodwin leaves the overall evaluation to the court on the record. -/
def Record.Unreasonable (e : Record) (c : Context) : Prop :=
  ∃ s, c.measure.safeguards = some s ∧
    match s.onus with
    | .government => ¬ e.proved .government .reasonable c
    | .challenger => e.proved .challenger .reasonable c

def Record.Search (e : Record) (c : Context) : Prop :=
  e.proved .challenger .expectation c ∧ e.proved .challenger .intrusion c

def Record.SectionEight (e : Record) (c : Context) : Prop :=
  e.Search c ∧ e.Unreasonable c

structure Facts where
  unreviewableDiscretion : Context → Prop
  inordinateInnocents : Context → Prop
  provider : ProviderStatus
  timeline : Timeline
  day : Day
  instrument : RetentionRule → Instrument
  investigativePurpose : RetentionRule → Prop
  lossOfControl : RetentionRule → Prop
  privateStorage : RetentionRule → Prop
  noOtherAccountability : Context → Prop

def Facts.compelledPreservation (f : Facts) (r : RetentionRule) : Prop :=
  f.provider.Compelled f.timeline f.day r (f.instrument r)

theorem actual_duty (f : Facts) (r : RetentionRule) (h : f.compelledPreservation r) :
    MustRetain f.timeline f.day f.provider := by
  refine ⟨h.1, ?_⟩
  have applied := h.2
  cases e : f.instrument r <;> rw [e] at applied
  · exact .inl applied.1
  · exact .inr applied.1

/-- A separate comparator for emergency interception of private communications. -/
structure Interception where
  laterNotice : Prop
  otherAccountability : Prop

/-- Court evaluations subject to binding constraints. -/
structure Evaluation where
  interceptionReasonable : Interception → Prop
  /-- Authority.oakes. Court assessment of the objective and all proportionality
  stages in context. These include rational connection, minimal impairment and
  balancing effects. Consider disclosure safeguards where relevant. -/
  pressingObjective : Guarantee → Context → Prop
  proportionate : Guarantee → Context → Prop
  prescribed : Guarantee → Context → Prop

structure Settled (f : Facts) (e : Record) (v : Evaluation) : Prop where
  /-- Authority.spencer 66. Identity tied to specific anonymous Internet use. -/
  spencer : ∀ c i, c.policeRequest = some i → i.linksActivity = true → e.Search c
  /-- Authority.bykovets 92. Police request for a user's IP address. -/
  bykovets : ∀ c i, c.policeRequest = some i → i.includesIP = true → e.Search c
  /-- Authority.hunter p 166, Authority.tse 82 and Authority.goodwin 70. -/
  review : ∀ c, f.unreviewableDiscretion c → ¬ e.proved .government .reasonable c
  /-- Authority.goodwin 67 and Authority.chehil 51. -/
  reliability : ∀ c, f.inordinateInnocents c → ¬ e.proved .government .reasonable c
  /-- Authority.tse 82-84. The former emergency power lacked accountability. -/
  tse : ∀ i, ¬ i.laterNotice → ¬ i.otherAccountability → ¬ v.interceptionReasonable i
  /-- Authority.oakes. Government proof must support each element. -/
  oakes : ∀ r c, e.proved .government (.justification r) c →
    v.prescribed r c ∧ v.pressingObjective r c ∧ v.proportionate r c

structure Decision where
  facts : Facts
  record : Record
  evaluation : Evaluation
  law : Settled facts record evaluation

/-- Authority.spencer and Authority.bykovets by analogy only. -/
def RetentionPrivacy (e : Record) : Prop :=
  ∀ r : RetentionRule, r.data.includesIP = true ∨ r.data.linksActivity = true →
    e.proved .challenger .expectation (.retention r)

/-- Authority.reeves 29-31 with Authority.laroche 53-54, by analogy only.
Compulsion concerns an operative instrument. -/
def ReevesTheory (f : Facts) (e : Record) : Prop :=
  ∀ r, f.compelledPreservation r → f.investigativePurpose r → f.lossOfControl r →
    e.proved .challenger .intrusion (.retention r)

/-- SAAIA 5(6). Contested inference from separate access authority. -/
def StorageTheory (f : Facts) (e : Record) : Prop :=
  ∀ r, f.privateStorage r → (f.instrument r).grantsAccess = false →
    e.proved .government .intrusion (.retention r)

/-- Authority.tse by analogy to urgent subscriber seizure. -/
def UrgentAnalogy (d : Decision) : Prop :=
  ∀ i b, Measure.urgentSeizure.laterNotice = some false →
    d.facts.noOtherAccountability (.urgent i b) →
    ¬ d.record.proved .government .reasonable (.urgent i b)

/-- Authority.tse by analogy to retention under a secret order. -/
def SecretAnalogy (d : Decision) : Prop :=
  ∀ a : Disclosure, d.facts.provider.order = some a.order →
    d.facts.instrument a.order.rule = .order → a.Barred →
    Measure.orderSecrecy.laterNotice = some false →
    d.facts.noOtherAccountability (.retention a.order.rule) →
    ¬ d.record.proved .government .reasonable (.retention a.order.rule)

theorem warrantless (e : Record) (c : Context) (s : Safeguards)
    (hs : c.measure.safeguards = some s) (ha : s.approval = .noPriorApproval)
    (search : e.Search c) (missing : ¬ e.proved .government .reasonable c) :
    e.SectionEight c := by
  exact ⟨search, s, hs, by simpa [Safeguards.onus, ha] using missing⟩

theorem subscriber_burden (e : Record) (i : Information) :
    e.Unreasonable (.subscriber i) ↔ e.proved .challenger .reasonable (.subscriber i) := by
  simp [Record.Unreasonable, Context.measure, Measure.safeguards, Safeguards.onus]

theorem same_threshold_different_burden :
    ∃ s t, Measure.subscriberOrder.safeguards = some s ∧
      Measure.urgentSeizure.safeguards = some t ∧ s.threshold = t.threshold ∧
      s.onus = .challenger ∧ t.onus = .government :=
  ⟨_, _, rfl, rfl, rfl, rfl, rfl⟩

theorem urgent_notice (d : Decision) (analog : UrgentAnalogy d) (i : Information)
    (ip : i.includesIP = true) (gap : d.facts.noOtherAccountability (.urgent i true)) :
    d.record.SectionEight (.urgent i true) :=
  warrantless _ _ ⟨.noPriorApproval, .reasonableSuspicion⟩ rfl rfl
    (d.law.bykovets _ i rfl ip) (analog _ _ rfl gap)

theorem secret_notice (d : Decision) (analog : SecretAnalogy d) (a : Disclosure)
    (target : d.facts.provider.order = some a.order)
    (kind : d.facts.instrument a.order.rule = .order)
    (ban : a.Barred) (gap : d.facts.noOtherAccountability (.retention a.order.rule))
    (search : d.record.Search (.retention a.order.rule)) :
    d.record.SectionEight (.retention a.order.rule) :=
  warrantless _ _ ⟨.noPriorApproval, .noExpressSuspicion⟩ rfl rfl search
    (analog _ target kind ban rfl gap)

end C22
