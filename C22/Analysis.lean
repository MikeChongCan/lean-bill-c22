import C22.Administrative

/-!
# Results

What follows from the text, the tests and the premises, and what does not.
-/

namespace C22

/-! ## 1. When does metadata storage start? -/

/-- Royal assent on day 0, and no cabinet order for Part 2. -/
def assentOnly : Timeline := ⟨some 0, none⟩

/-- A provider that no regulation or order covers. -/
def uncovered : ProviderStatus := ⟨True, none, none, False, False⟩

/-- Without a cabinet order for Part 2, no provider has to store metadata, on any day. -/
theorem no_retention_without_cabinet_order (t : Timeline) (h : t.partTwoStart = none)
    (today : Day) (p : ProviderStatus) : ¬ MustRetain t today p := by
  rintro ⟨⟨_, d, _, hd, _⟩, _⟩
  simp [h] at hd

/-- Even with Part 2 in force, no provider has to store metadata before there is a regulation or a
ministerial order. -/
theorem no_retention_without_instrument (t : Timeline) (today : Day) (p : ProviderStatus)
    (hr : p.regulation = none) (ho : p.order = none) : ¬ MustRetain t today p := by
  rintro ⟨_, ⟨_, _, _, r, h, _⟩ | ⟨o, h, _⟩⟩
  · simp [hr] at h
  · simp [ho] at h

/-- So "in 180 days, providers must start storing metadata" does not follow from the bill. -/
theorem post_claim_does_not_follow :
    ¬ ∀ (t : Timeline) (p : ProviderStatus), t.PartOneInForce 180 → MustRetain t 180 p := fun h =>
  no_retention_without_cabinet_order assentOnly rfl 180 uncovered
    (h assentOnly uncovered ⟨0, rfl, by decide⟩)

def ipRule : RetentionRule := ⟨⟨true, false, false⟩, 6, True, false, false, false⟩

def covered : ProviderStatus :=
  ⟨True, some ⟨ipRule, 150, True, True, False⟩, none, False, False⟩

/-- But storage by day 180 is possible, if cabinet starts Part 2 and makes a regulation in time. -/
theorem retention_by_day_180_is_possible :
    ∃ (t : Timeline) (p : ProviderStatus), MustRetain t 180 p :=
  ⟨⟨some 0, some 100⟩,
    covered,
    ⟨0, 100, rfl, rfl, by decide, by decide⟩,
    .inl ⟨trivial, id, id, _, rfl,
      ⟨⟨by decide, trivial, rfl, rfl, rfl⟩, trivial, trivial⟩, by decide, id⟩⟩

/-- After its last day, an order no longer requires storage. Its secrecy can continue (SAAIA 14). -/
theorem expired_order_requires_nothing (p : ProviderStatus) (o : MinisterialOrder) (today : Day)
    (h : p.order = some o) (expired : o.validUntil < today) : ¬ p.RetainByOrder today := by
  rintro ⟨o', h', _, ⟨_, hu, _⟩, _⟩
  rw [h] at h'
  cases h'
  exact absurd hu (Nat.not_le_of_lt expired)

/-- No order can require storage more than two years after its first day. -/
theorem order_ends_within_two_years (o : MinisterialOrder) (h : o.MeetsAct) (today : Day)
    (active : o.ActiveOn today) : today < o.validFrom + 731 :=
  Nat.lt_of_le_of_lt active.2.1 h.2.2.1

/-! ## 2. Who must justify what -/

/-- Four of the seven modelled measures take or store personal information with no judge in advance.
If a court finds that one of them is a search, the government must show that it is reasonable. -/
theorem government_must_justify_iff (m : Measure) :
    (∃ s, m.safeguards = some s ∧ s.onus = .government) ↔
      m = .confirmationDemand ∨ m = .csisDemand ∨ m = .urgentSeizure ∨ m = .metadataRetention := by
  cases m <;> simp [Measure.safeguards, Safeguards.onus]

/-- Before royal assent there is no law to strike down, so no claim for a declaration. -/
theorem no_declaration_before_assent (c : Case) (h : ¬ c.timeline.Enacted c.today) :
    ¬ c.CanBeHeard .declaration := fun hc => h hc.1

/-- Federal Court review under Part 2 does not reach the Part 1 police and CSIS powers. -/
theorem part_one_not_in_federal_court_review (c : Case) (h : c.measure.part = .one) :
    ¬ c.CanBeHeard .federalCourtReview := by
  rintro ⟨h', _⟩
  simp [h] at h'

/-- When the other grounds fail, exactly these four proof conditions decide
the challenge. An empty government record alone does not establish a search. -/
theorem retention_turns_on_section_eight (m : Merits) (r : RetentionRule)
    (power : m.division.Valid .metadataRetention)
    (other : ∀ g, g ≠ .privacy → ¬ m.Violates (.retention r) g) :
    m.Inconsistent (.retention r) ↔
      m.decision.record.proved .challenger .expectation (.retention r) ∧
      m.decision.record.proved .challenger .intrusion (.retention r) ∧
      ¬ m.decision.record.proved .government .reasonable (.retention r) ∧
      ¬ m.decision.record.proved .government (.justification .privacy) (.retention r) := by
  have only : m.Inconsistent (.retention r) ↔ m.Violates (.retention r) .privacy := by
    constructor
    · rintro (bad | ⟨g, h⟩)
      · exact absurd power bad
      · by_cases eq : g = .privacy
        · exact eq ▸ h
        · exact absurd h (other g eq)
    · exact fun h => .inr ⟨_, h⟩
  rw [only]
  simp [Merits.Violates, Merits.Infringes, Record.SectionEight, Record.Search,
    Record.Unreasonable, Context.measure, Measure.safeguards, Safeguards.onus,
    Record.Unsaved, and_assoc]

theorem reeves_infringement (d : Decision) (r : RetentionRule)
    (privacy : RetentionPrivacy d.record) (theory : ReevesTheory d.facts d.record)
    (ip : r.data.includesIP = true) (forced : d.facts.compelledPreservation r)
    (purpose : d.facts.investigativePurpose r) (control : d.facts.lossOfControl r)
    (excess : d.facts.inordinateInnocents (.retention r)) :
    d.record.SectionEight (.retention r) :=
  warrantless _ _ ⟨.noPriorApproval, .noExpressSuspicion⟩ rfl rfl
    ⟨privacy r (.inl ip), theory r forced purpose control⟩ (d.law.reliability _ excess)

theorem reeves_violation (m : Merits) (r : RetentionRule)
    (privacy : RetentionPrivacy m.decision.record)
    (theory : ReevesTheory m.decision.facts m.decision.record)
    (ip : r.data.includesIP = true) (forced : m.decision.facts.compelledPreservation r)
    (purpose : m.decision.facts.investigativePurpose r)
    (control : m.decision.facts.lossOfControl r)
    (excess : m.decision.facts.inordinateInnocents (.retention r))
    (unsaved : m.decision.record.Unsaved .privacy (.retention r)) :
    m.Violates (.retention r) .privacy :=
  ⟨reeves_infringement _ _ privacy theory ip forced purpose control excess, unsaved⟩

theorem one_path_to_win (k : Case) (m : Merits) (r : RetentionRule)
    (target : k.measure = .metadataRetention) (heard : k.CanBeHeard .declaration)
    (privacy : RetentionPrivacy m.decision.record)
    (theory : ReevesTheory m.decision.facts m.decision.record)
    (ip : r.data.includesIP = true) (forced : m.decision.facts.compelledPreservation r)
    (purpose : m.decision.facts.investigativePurpose r)
    (control : m.decision.facts.lossOfControl r)
    (excess : m.decision.facts.inordinateInnocents (.retention r))
    (unsaved : m.decision.record.Unsaved .privacy (.retention r)) :
    k.DeclarationWins m (.retention r) :=
  ⟨target, heard, .inr ⟨.privacy,
    reeves_violation m r privacy theory ip forced purpose control excess unsaved⟩⟩

theorem storage_no_search (d : Decision) (r : RetentionRule)
    (theory : StorageTheory d.facts d.record) (stored : d.facts.privateStorage r) :
    ¬ d.record.Search (.retention r) := by
  have separate : (d.facts.instrument r).grantsAccess = false := by
    cases d.facts.instrument r <;> rfl
  exact fun h => d.record.exclusive _ _ (theory r stored separate) h.2

theorem theories_conflict (d : Decision) (r : RetentionRule)
    (forced : d.facts.compelledPreservation r) (purpose : d.facts.investigativePurpose r)
    (control : d.facts.lossOfControl r) (stored : d.facts.privateStorage r)
    (challenger : ReevesTheory d.facts d.record) (government : StorageTheory d.facts d.record) :
    False := by
  have separate : (d.facts.instrument r).grantsAccess = false := by
    cases d.facts.instrument r <;> rfl
  exact d.record.exclusive _ _ (government r stored separate)
    (challenger r forced purpose control)

/-- Only bundled decisions carry these guarantees. -/
theorem binding_limits (d : Decision) (c : Context)
    (bad : d.facts.unreviewableDiscretion c ∨ d.facts.inordinateInnocents c) :
    ¬ d.record.proved .government .reasonable c :=
  bad.elim (d.law.review c) (d.law.reliability c)

theorem police_link (d : Decision) (c : Context) (i : Information)
    (request : c.policeRequest = some i) (link : i.linksActivity = true) :
    d.record.Search c ∧ ¬ d.record.proved .government .intrusion c :=
  let h := d.law.spencer c i request link
  ⟨h, fun p => d.record.exclusive _ _ p h.2⟩

theorem emergency_interception (d : Decision) :
    ¬ d.evaluation.interceptionReasonable ⟨False, False⟩ :=
  d.law.tse _ id id

/-! ## Consistency on a common record of facts -/

def commonFacts : Facts where
  unreviewableDiscretion _ := False
  inordinateInnocents c := c.measure = .metadataRetention
  provider := covered
  timeline := ⟨some 0, some 100⟩
  day := 180
  instrument _ := .regulation
  investigativePurpose _ := True
  lossOfControl _ := True
  privateStorage _ := True
  noOtherAccountability _ := False

theorem example_compelled : commonFacts.compelledPreservation ipRule :=
  ⟨⟨0, 100, rfl, rfl, by decide, by decide⟩,
    ⟨trivial, id, id, _, rfl, ⟨⟨by decide, trivial, rfl, rfl, rfl⟩,
      trivial, trivial⟩, by decide, id⟩, _, rfl, rfl⟩

/-- Only the intrusion proof for retention differs. -/
def sampleRecord (taking : Bool) : Record where
  proved
    | .challenger, .expectation, c => c.measure = .metadataRetention ∨ c.policeRequest.isSome
    | .challenger, .intrusion, c =>
        (c.measure = .metadataRetention ∧ taking = true) ∨ c.policeRequest.isSome
    | .government, .intrusion, c => c.measure = .metadataRetention ∧ taking = false
    | _, _, _ => False
  exclusive := by
    intro q c
    cases q <;> cases c <;> cases taking <;> simp [Context.measure, Context.policeRequest]

def sampleDecision (taking : Bool) : Decision where
  facts := commonFacts
  record := sampleRecord taking
  evaluation := ⟨fun i => i.laterNotice, fun _ _ => True, fun _ _ => False, fun _ _ => True⟩
  law := {
    spencer := by
      intro c i h _
      simp [Record.Search, sampleRecord, h]
    bykovets := by
      intro c i h _
      simp [Record.Search, sampleRecord, h]
    review := fun _ _ => id
    reliability := fun _ _ => id
    tse := fun _ h _ => h
    oakes := fun _ _ h => False.elim h
  }

def sampleMerits (taking : Bool) : Merits where
  decision := sampleDecision taking
  division := ⟨fun _ => .otherFederal, fun _ => False, fun _ => False⟩
  speech _ := ⟨False, False, False, False⟩
  deprivation _ := ⟨False, False, False, False, False⟩
  charge _ := ⟨.violation29, False, False, False⟩

theorem storage_survives (r : RetentionRule) :
    ¬ (sampleMerits false).Inconsistent (.retention r) := by
  rintro (bad | ⟨g, h, _⟩)
  · exact bad trivial
  · cases g with
    | privacy =>
      exact storage_no_search (sampleDecision false) r
        (fun _ _ _ => ⟨rfl, rfl⟩) trivial h.1
    | speech => exact h.1
    | fundamentalJustice => exact h.1
    | fairTrial => exact h.2

theorem premises_do_not_decide :
    (∃ m : Merits, m.decision.facts = commonFacts ∧ RetentionPrivacy m.decision.record ∧
      ReevesTheory m.decision.facts m.decision.record ∧ m.Inconsistent (.retention ipRule)) ∧
    (∃ m : Merits, m.decision.facts = commonFacts ∧ RetentionPrivacy m.decision.record ∧
      StorageTheory m.decision.facts m.decision.record ∧ ¬ m.Inconsistent (.retention ipRule)) := by
  have privacy (b) : RetentionPrivacy (sampleDecision b).record := fun _ _ => .inl rfl
  have theory : ReevesTheory commonFacts (sampleDecision true).record :=
    fun _ _ _ _ => .inl ⟨rfl, rfl⟩
  exact ⟨⟨sampleMerits true, rfl, privacy true, theory, .inr ⟨.privacy,
    reeves_infringement (sampleDecision true) ipRule (privacy true) theory rfl example_compelled
      trivial trivial rfl, id⟩⟩,
    ⟨sampleMerits false, rfl, privacy false, fun _ _ _ => ⟨rfl, rfl⟩, storage_survives ipRule⟩⟩

/-- The two theories really do disagree on the example, even though each
is consistent with the constraints on the same statutory and factual inputs. -/
theorem common_facts_conflict (d : Decision) (h : d.facts = commonFacts) :
    ¬ (ReevesTheory d.facts d.record ∧ StorageTheory d.facts d.record) := by
  rintro ⟨a, b⟩
  apply theories_conflict d ipRule _ _ _ _ a b
  · rw [h]
    exact example_compelled
  all_goals rw [h]; exact trivial

theorem regulation_alone_falls :
    ∃ (k : Case) (r : Regulation) (v : Review),
      v.RegulationFalls k r ∧ ¬ (sampleMerits false).Inconsistent (.retention r.rule) := by
  let k : Case := ⟨⟨some 0, some 0⟩, 20, ⟨True, False, True⟩, .metadataRetention,
    True, False, False, True, some 0, True, some 0, False, False⟩
  let r : Regulation := ⟨{ ipRule with months := 7 }, 0, True, True, False⟩
  refine ⟨k, r, ⟨True, False, True⟩, excessive_period _ k r rfl ?_ (by decide),
    storage_survives r.rule⟩
  exact ⟨rfl, ⟨0, 0, rfl, rfl, by decide, by decide⟩, trivial, .inl trivial,
    trivial, .inr (.inr ⟨0, rfl, by decide, by decide⟩), fun _ _ => ⟨0, rfl, by decide⟩⟩

end C22
