import C22.Challenge

namespace C22

inductive Side where
  | government | challenger

inductive Question where
  | expectation | intrusion | reasonable
  | justification (right : Guarantee)

/-- On reasonableness the challenger proves a defect and the government proves
reasonableness. Silence on both sides is possible. -/
structure Record where
  proved : Side → Question → Context → Prop
  exclusive : ∀ q c, proved .government q c → ¬ proved .challenger q c

/-- Authority.hunter p 161 and Authority.goodwin 56. Assume valid prior approval if listed. -/
def Safeguards.onus (s : Safeguards) : Side :=
  match s.approval with
  | .judge => .challenger
  | .noPriorApproval => .government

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
  coversManyNonSuspects : RetentionRule → Prop
  wouldNotOtherwiseStore : RetentionRule → Prop
  file : Case
  investigativePurpose : RetentionRule → Prop
  lossOfControl : RetentionRule → Prop
  privateStorage : RetentionRule → Prop
  noOtherAccountability : Context → Prop

def Facts.compelledPreservation (f : Facts) (r : RetentionRule) : Prop :=
  f.file.provider.Compelled f.file.timeline f.file.today (.retain r) f.file.instrument

theorem actual_duty (f : Facts) (r : RetentionRule) (h : f.compelledPreservation r) :
    MustRetain f.file.timeline f.file.today f.file.provider := by
  unfold Facts.compelledPreservation ProviderStatus.Compelled at h
  cases e : f.file.instrument <;> rw [e] at h
  · exact .inl ⟨r, h⟩
  · exact .inr ⟨r, h⟩

/-- A separate comparator for emergency interception of private communications. -/
structure Interception where
  laterNotice : Prop
  otherAccountability : Prop

/-- Court evaluations subject to binding constraints. -/
structure Evaluation where
  unreviewableDiscretion : Context → Prop
  /-- The court finds the method produces too many false positives. -/
  unreliableMethod : Context → Prop
  interceptionReasonable : Interception → Prop
  /-- Authority.oakes. Court assessment of the objective and all proportionality
  stages in context. These include rational connection, minimal impairment and
  balancing effects. Consider disclosure safeguards where relevant. -/
  pressingObjective : Guarantee → Context → Prop
  proportionate : Guarantee → Context → Prop
  prescribed : Guarantee → Context → Prop

structure Settled (e : Record) (v : Evaluation) : Prop where
  /-- Authority.spencer 66. Identity tied to specific anonymous Internet use. -/
  spencer : ∀ c i, c.policeRequest = some i → i.linksActivity = true → e.Search c
  /-- Authority.bykovets 92. Police request for a user's IP address. -/
  bykovets : ∀ c i, c.policeRequest = some i → i.includesIP = true → e.Search c
  /-- Authority.hunter p 166, Authority.tse 82 and Authority.goodwin 70. -/
  review : ∀ c, v.unreviewableDiscretion c → e.proved .challenger .reasonable c
  /-- Authority.goodwin 67 and Authority.chehil 51. -/
  reliability : ∀ c, v.unreliableMethod c → e.proved .challenger .reasonable c
  /-- Authority.tse 82-85. The former emergency power lacked accountability. -/
  tse : ∀ i, ¬ i.laterNotice → ¬ i.otherAccountability → ¬ v.interceptionReasonable i
  /-- Authority.oakes. Government proof must support each element. -/
  oakes : ∀ r c, e.proved .government (.justification r) c →
    v.prescribed r c ∧ v.pressingObjective r c ∧ v.proportionate r c

structure Decision where
  facts : Facts
  record : Record
  evaluation : Evaluation
  law : Settled record evaluation

/-- Authority.spencer and Authority.bykovets by analogy only. -/
def RetentionPrivacy (e : Record) : Prop :=
  ∀ r : RetentionRule, r.data.includesIP = true ∨ r.data.linksActivity = true →
    e.proved .challenger .expectation (.retention r)

/-- Authority.reeves 29-31 with Authority.laroche 53-54, by analogy only.
Compulsion concerns an operative instrument. -/
def ReevesTheory (f : Facts) (e : Record) : Prop :=
  ∀ r, f.compelledPreservation r → f.investigativePurpose r → f.lossOfControl r →
    e.proved .challenger .intrusion (.retention r)

/-- Authority.buhay and Authority.broyles ask about state involvement in
the particular act. Authority.eldridge addresses implementing a government
program. Treating this provider's extra storage as state intrusion is disputed. -/
def StateAgentTheory (f : Facts) (e : Record) : Prop :=
  ∀ r, f.compelledPreservation r → f.wouldNotOtherwiseStore r →
    e.proved .challenger .intrusion (.retention r)

/-- Authority.dyment and Authority.mckinlay cover non-consensual taking
and compulsory production. Extending this to preservation before delivery
to the state is a further assumption. -/
def CompelledProductionTheory (f : Facts) (e : Record) : Prop :=
  ∀ r, f.compelledPreservation r → f.investigativePurpose r →
    e.proved .challenger .intrusion (.retention r)

/-- Sweep is distinct from the error rate of a search method. -/
def BreadthAnalogy (d : Decision) : Prop :=
  ∀ r, d.facts.coversManyNonSuspects r →
    ¬ d.record.proved .government .reasonable (.retention r)

/-- SAAIA 5(6). Contested inference from separate access authority. -/
def StorageTheory (f : Facts) (e : Record) : Prop :=
  ∀ r, f.privateStorage r → (f.file.instrument).grantsAccess = false →
    e.proved .government .intrusion (.retention r)

/-- Authority.tse by analogy to urgent subscriber seizure. -/
def UrgentAnalogy (d : Decision) : Prop :=
  ∀ i b, Measure.urgentSeizure.laterNotice = some false →
    d.facts.noOtherAccountability (.urgent i b) →
    ¬ d.record.proved .government .reasonable (.urgent i b)

/-- A yes or no answer to a service demand may itself disclose a private link.
This extension of Authority.spencer is disputed. -/
def ConfirmationAnalogy (d : Decision) : Prop :=
  ∀ i : Information, i.linksActivity = true → d.record.Search (.confirmation i)

/-- Authority.tse by analogy only. The actual order must compel this category. -/
def Facts.SecretRetention (f : Facts) (r : RetentionRule) : Prop :=
  f.file.instrument = .order ∧ f.compelledPreservation r ∧
    f.file.disclosure.invitation = none ∧ f.file.Barred

def SecretAnalogy (d : Decision) : Prop :=
  ∀ r, d.facts.SecretRetention r → Measure.orderSecrecy.laterNotice = some false →
    d.facts.noOtherAccountability (.retention r) →
    ¬ d.record.proved .government .reasonable (.retention r)

/-- Authority.wakeling 68-70 (plurality) relied on existing wiretap notice
and other safeguards when rejecting additional notice of sharing. Contested
extension: other accountability can suffice for the challenged step. -/
def WakelingAnalogy (d : Decision) : Prop :=
  ∀ c, (c.measure = .urgentSeizure ∨ c.measure = .metadataRetention) →
    ¬ d.facts.noOtherAccountability c → d.record.proved .government .reasonable c

theorem alternative_accountability (d : Decision) (analog : WakelingAnalogy d) (c : Context)
    (kind : c.measure = .urgentSeizure ∨ c.measure = .metadataRetention)
    (safeguard : ¬ d.facts.noOtherAccountability c) : ¬ d.record.SectionEight c := by
  rintro ⟨_, s, hs, bad⟩
  have ok := analog c kind safeguard
  rcases kind with h | h <;> rw [h] at hs <;> cases hs <;> exact bad ok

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

theorem secret_requires_operative (f : Facts) (r : RetentionRule)
    (h : f.SecretRetention r) :
    f.file.timeline.Enacted f.file.today ∧
    ∃ o, f.file.provider.order = some o ∧ o.duty = .retain r ∧
      o.Operative f.file.timeline f.file.today := by
  obtain ⟨kind, forced, _⟩ := h
  unfold Facts.compelledPreservation ProviderStatus.Compelled at forced
  rw [kind] at forced
  obtain ⟨o, ho, ok, term⟩ := forced
  obtain ⟨a, ha, early⟩ := ok.1.1
  exact ⟨⟨a, ha, Nat.le_trans early ok.1.2.1⟩, o, ho, term, ok⟩

theorem secret_notice (d : Decision) (analog : SecretAnalogy d) (r : RetentionRule)
    (active : d.facts.SecretRetention r) (gap : d.facts.noOtherAccountability (.retention r))
    (search : d.record.Search (.retention r)) :
    d.record.SectionEight (.retention r) :=
  warrantless _ _ ⟨.noPriorApproval, .noExpressSuspicion⟩ rfl rfl search
    (analog _ active rfl gap)

theorem confirmation_claim (d : Decision) (analog : ConfirmationAnalogy d) (i : Information)
    (link : i.linksActivity = true)
    (missing : ¬ d.record.proved .government .reasonable (.confirmation i)) :
    d.record.SectionEight (.confirmation i) :=
  warrantless _ _ ⟨.noPriorApproval, .reasonableSuspicion⟩ rfl rfl (analog i link) missing

theorem binding_limits (d : Decision) (c : Context)
    (bad : d.evaluation.unreviewableDiscretion c ∨ d.evaluation.unreliableMethod c) :
    ¬ d.record.proved .government .reasonable c :=
  fun h => d.record.exclusive _ _ h (bad.elim (d.law.review c) (d.law.reliability c))

theorem settled_defect (d : Decision) (c : Context) (s : Safeguards)
    (hs : c.measure.safeguards = some s)
    (bad : d.evaluation.unreviewableDiscretion c ∨ d.evaluation.unreliableMethod c) :
    d.record.Unreasonable c := by
  refine ⟨s, hs, ?_⟩
  cases s.onus with
  | government => exact binding_limits d c bad
  | challenger => exact bad.elim (d.law.review c) (d.law.reliability c)

theorem subscriber_defect (d : Decision) (i : Information)
    (bad : d.evaluation.unreviewableDiscretion (.subscriber i) ∨
      d.evaluation.unreliableMethod (.subscriber i))
    (search : d.record.Search (.subscriber i)) : d.record.SectionEight (.subscriber i) :=
  ⟨search, settled_defect d _ ⟨.judge, .reasonableSuspicion⟩ rfl bad⟩

end C22
