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

theorem retention_requires_part_two (t : Timeline) (today : Day) (p : ProviderStatus)
    (h : MustRetain t today p) : t.PartTwoInForce today := by
  rcases h with ⟨_, _, _, _, _, _, _, timing, _⟩ | ⟨_, _, _, ⟨timing, _⟩, _⟩
  · exact timing.2.2.1
  · exact timing.2.2.1

/-- Without a cabinet order for Part 2, no provider has to store metadata, on any day. -/
theorem no_retention_without_cabinet_order (t : Timeline) (h : t.partTwoStart = none)
    (today : Day) (p : ProviderStatus) : ¬ MustRetain t today p := by
  intro duty
  obtain ⟨_, d, _, hd, _⟩ := retention_requires_part_two t today p duty
  simp [h] at hd

/-- Even with Part 2 in force, no provider has to store metadata before there is a regulation or a
ministerial order. -/
theorem no_retention_without_instrument (t : Timeline) (today : Day) (p : ProviderStatus)
    (hr : p.regulation = none) (ho : p.order = none) : ¬ MustRetain t today p := by
  rintro (⟨_, _, _, _, r, h, _⟩ | ⟨_, o, h, _⟩)
  · simp [hr] at h
  · simp [ho] at h

/-- An instrument made before assent cannot bind or be reviewed under this Act.
Other instruments must be tested separately. -/
theorem pre_assent_regulation (k : Case) (r : Regulation) (present : k.provider.regulation = some r)
    (early : ¬ k.timeline.Enacted r.made) :
    ¬ k.provider.RetainByRegulation k.timeline k.today ∧ ¬ k.Reviewable (.regulation r) := by
  refine ⟨?_, fun h => early h.1.2.1.1⟩
  rintro ⟨_, _, _, _, x, hx, _, timing, _⟩
  cases present.symm.trans hx
  exact early timing.1

theorem pre_assent_order (k : Case) (o : MinisterialOrder) (present : k.provider.order = some o)
    (early : ¬ k.timeline.Enacted o.made) :
    ¬ k.provider.RetainByOrder k.timeline k.today ∧ ¬ k.Reviewable (.order o) ∧
      ∀ d, ¬ k.Reviewable (.disclosure (.order o) d) := by
  refine ⟨?_, fun h => early h.1.2.1.1, fun _ h => early h.1.2.2.1⟩
  rintro ⟨_, x, hx, operative, _⟩
  cases present.symm.trans hx
  exact early operative.1.1

/-- If neither instrument was made on or after assent, there is no storage duty. -/
theorem no_retention_from_pre_assent_instruments (k : Case)
    (reg : ∀ r, k.provider.regulation = some r → ¬ k.timeline.Enacted r.made)
    (ord : ∀ o, k.provider.order = some o → ¬ k.timeline.Enacted o.made) :
    ¬ MustRetain k.timeline k.today k.provider := by
  rintro (h | h)
  · obtain ⟨r, present, _⟩ := h.choose_spec.2.2.2
    exact (pre_assent_regulation k r present (reg r present)).1 h
  · obtain ⟨_, o, present, _⟩ := id h
    exact (pre_assent_order k o present (ord o present)).1 h

/-- So "in 180 days, providers must start storing metadata" does not follow from the bill. -/
theorem post_claim_does_not_follow :
    ¬ ∀ (t : Timeline) (p : ProviderStatus), t.PartOneInForce 180 → MustRetain t 180 p := fun h =>
  no_retention_without_cabinet_order assentOnly rfl 180 uncovered
    (h assentOnly uncovered ⟨0, rfl, by decide⟩)

def ipRule : RetentionRule := ⟨⟨true, false, false⟩, 6, True, false, false, false⟩

def ipRegulation : Regulation := ⟨.retain ipRule, 50, 150, True, True, False, True⟩

def covered : ProviderStatus :=
  ⟨True, some ipRegulation, none, False, False⟩

/-- The regulation was made on day 50 to prepare for commencement on day 100. -/
theorem advance_regulation_binds :
    covered.Regulated ⟨some 0, some 100⟩ 180 (.retain ipRule) :=
  ⟨trivial, id, fun h => h.1, _, rfl, rfl,
    ⟨⟨0, rfl, by decide⟩, by decide, ⟨0, 100, rfl, rfl, by decide, by decide⟩, .inr trivial⟩,
    ⟨⟨by decide, trivial, rfl, rfl, rfl⟩, trivial, trivial, by decide⟩, by decide, id⟩

/-- But storage by day 180 is possible, if cabinet starts Part 2 and makes a regulation in time. -/
theorem retention_by_day_180_is_possible :
    ∃ (t : Timeline) (p : ProviderStatus), MustRetain t 180 p :=
  ⟨_, covered, .inl ⟨_, advance_regulation_binds⟩⟩

/-- After its last day, an order no longer requires storage. Its secrecy can continue (SAAIA 14). -/
theorem expired_order_requires_nothing (p : ProviderStatus) (o : MinisterialOrder)
    (t : Timeline) (today : Day)
    (h : p.order = some o) (expired : o.validUntil < today) : ¬ p.RetainByOrder t today := by
  rintro ⟨_, o', h', ⟨_, _, ⟨_, hu, _⟩, _⟩, _⟩
  rw [h] at h'
  cases h'
  exact absurd hu (Nat.not_le_of_lt expired)

/-- No order can require storage more than two years after its first day. -/
theorem order_ends_within_two_years (o : MinisterialOrder) (h : o.MeetsAct) (today : Day)
    (active : o.ActiveOn today) : today < o.validFrom + 731 :=
  Nat.lt_of_le_of_lt active.2.1 h.2.2.1

/-! ## 2. Who must justify what -/

/-- Five measures lack person-specific approval, including capability duties.
If a court finds that one of them is a search, the government must show that it is reasonable. -/
theorem government_must_justify_iff (m : Measure) :
    (∃ s, m.safeguards = some s ∧ s.onus = .government) ↔
      m = .confirmationDemand ∨ m = .csisDemand ∨ m = .urgentSeizure ∨
      m = .metadataRetention ∨ m = .accessCapability := by
  cases m <;> simp [Measure.safeguards, Safeguards.onus]

/-- Before royal assent there is no law to strike down, so no claim for a declaration. -/
theorem no_declaration_before_assent (c : Case) (h : ¬ c.timeline.Enacted c.today) :
    ¬ c.CanBeHeard .declaration := fun hc => h hc.1

/-- The two application forms have different recipients and deadlines. -/
theorem csis_route (k : Case) (a : DemandApplication) (h : k.measure = .csisDemand)
    (active : k.timeline.PartOneInForce k.today) (provider : k.claimant.isProvider)
    (received : k.demand = some a) (days : a.businessDaysSinceReceipt ≤ 5)
    (early : a.beforeConfirmationDue) (notice : a.priorServiceAndFormNotice) :
    k.CanBeHeard .csisFederalCourt :=
  ⟨h, active, provider, a, received, days, early, notice⟩

theorem code_route (k : Case) (a : DemandApplication) (h : k.measure = .confirmationDemand)
    (active : k.timeline.PartOneInForce k.today) (provider : k.claimant.isProvider)
    (received : k.demand = some a) (days : a.businessDaysSinceReceipt ≤ 5)
    (notice : a.officerNotifiedBeforeDue) (district : a.inReceivingDistrict) :
    k.CanBeHeard .codeJudge :=
  ⟨h, active, provider, a, received, days, notice, district⟩

/-- Characterize an unshielded defect, regardless of locus, on the category in this file. -/
theorem retention_turns_on_section_eight (m : Merits) (r : RetentionRule)
    (target : m.file.context = .retention r) (power : m.division.Valid m.file.measure)
    (other : ∀ g, g ≠ .privacy → ¬ m.Violates g) :
    m.Inconsistent ↔
      m.decision.record.proved .challenger .expectation (.retention r) ∧
      m.decision.record.proved .challenger .intrusion (.retention r) ∧
      ¬ m.decision.record.proved .government .reasonable (.retention r) ∧
      ¬ m.decision.record.proved .government (.justification .privacy) (.retention r) ∧
      ¬ m.Shielded .privacy := by
  have only : m.Inconsistent ↔ m.Violates .privacy ∧ ¬ m.Shielded .privacy := by
    constructor
    · rintro (bad | ⟨g, h, live⟩)
      · exact absurd power bad
      · by_cases eq : g = .privacy
        · subst g
          exact ⟨h, live⟩
        · exact absurd h (other g eq)
    · exact fun h => .inr ⟨_, h⟩
  rw [only]
  simp [Merits.Violates, Merits.Infringes, Record.SectionEight, Record.Search, target,
    Record.Unreasonable, Context.measure, Measure.safeguards, Safeguards.onus,
    Record.Unsaved, and_assoc]

theorem reeves_infringement (d : Decision) (r : RetentionRule)
    (privacy : RetentionPrivacy d.record) (theory : ReevesTheory d.facts d.record)
    (ip : r.data.includesIP = true) (forced : d.facts.compelledPreservation r)
    (purpose : d.facts.investigativePurpose r) (control : d.facts.lossOfControl r)
    (breadth : BreadthAnalogy d) (wide : d.facts.coversManyNonSuspects r) :
    d.record.SectionEight (.retention r) :=
  warrantless _ _ ⟨.noPriorApproval, .noExpressSuspicion⟩ rfl rfl
    ⟨privacy r (.inl ip), theory r forced purpose control⟩ (breadth r wide)

theorem reeves_violation (m : Merits) (r : RetentionRule)
    (target : m.file.context = .retention r)
    (privacy : RetentionPrivacy m.decision.record)
    (theory : ReevesTheory m.decision.facts m.decision.record)
    (ip : r.data.includesIP = true) (forced : m.decision.facts.compelledPreservation r)
    (purpose : m.decision.facts.investigativePurpose r)
    (control : m.decision.facts.lossOfControl r)
    (breadth : BreadthAnalogy m.decision) (wide : m.decision.facts.coversManyNonSuspects r)
    (unsaved : m.decision.record.Unsaved .privacy (.retention r)) :
    m.Violates .privacy := by
  simp only [Merits.Violates, Merits.Infringes, target]
  exact ⟨reeves_infringement m.decision r privacy theory ip forced purpose control breadth wide,
    unsaved⟩

/-- The operative duty supplies the very instrument needed for a declaration. -/
theorem retention_target (m : Merits) (r : RetentionRule)
    (target : m.file.context = .retention r) (forced : m.decision.facts.compelledPreservation r) :
    m.HasTarget .instrument := by
  change m.file.provider.Compelled m.file.timeline m.file.today (.retain r) m.file.instrument at forced
  unfold ProviderStatus.Compelled at forced
  cases kind : m.file.instrument <;> rw [kind] at forced
  · obtain ⟨_, _, _, x, present, term, timing, meets, _⟩ := forced
    refine ⟨.regulation x, ⟨?_, ⟨timing.1, timing.2.1, trivial⟩, ?_⟩, meets.1⟩
    · simp [Case.target, target, kind, present, term, Context.matchesDuty, guard]
    · change m.file.SameTerm x.duty
      rw [term]
      exact fun _ => target
  · obtain ⟨x, present, active, term⟩ := forced
    refine ⟨.order x, ⟨?_, ⟨active.1.1, active.1.2.1, trivial⟩, ?_⟩, active.2.1.1⟩
    · simp [Case.target, target, kind, present, term, Context.matchesDuty, guard]
    · change m.file.SameTerm x.duty
      rw [term]
      exact fun _ => target

open scoped Classical in
theorem one_path_to_win (m : Merits) (r : RetentionRule)
    (target : m.file.context = .retention r) (heard : m.file.CanBeHeard .declaration)
    (live : ¬ m.Shielded .privacy)
    (privacy : RetentionPrivacy m.decision.record)
    (theory : ReevesTheory m.decision.facts m.decision.record)
    (ip : r.data.includesIP = true) (forced : m.decision.facts.compelledPreservation r)
    (purpose : m.decision.facts.investigativePurpose r)
    (control : m.decision.facts.lossOfControl r)
    (breadth : BreadthAnalogy m.decision) (wide : m.decision.facts.coversManyNonSuspects r)
    (unsaved : m.decision.record.Unsaved .privacy (.retention r)) :
    m.DeclarationWins (if m.requiredByAct .privacy then .statute else .instrument) := by
  have violation := reeves_violation m r target privacy theory ip forced purpose control
    breadth wide unsaved
  have applied : m.Applied := by
    unfold Merits.Applied
    rw [target]
    exact forced
  split
  · next law =>
      exact ⟨heard, .inr ⟨.privacy, violation, live, .inr law⟩, applied, trivial⟩
  · next choice =>
      refine ⟨heard, ⟨.privacy, violation, live, ?_⟩, applied, retention_target m r target forced⟩
      rintro (part | law)
      · simp [Case.measure, target, Context.measure, Measure.part] at part
      · exact choice law

theorem retention_win_requires_duty (m : Merits) (r : RetentionRule)
    (target : m.file.context = .retention r) {l : Locus} (win : m.DeclarationWins l) :
    MustRetain m.file.timeline m.file.today m.file.provider := by
  have h := win.2.2.1
  unfold Merits.Applied at h
  rw [target] at h
  exact actual_duty m.decision.facts r h

theorem capability_requires_part_two (m : Merits) (target : m.file.context = .capability)
    {l : Locus} (win : m.DeclarationWins l) : m.file.timeline.PartTwoInForce m.file.today := by
  have h := win.2.2.1
  unfold Merits.Applied at h
  rw [target] at h
  change m.file.provider.Compelled _ _ .capability _ at h
  unfold ProviderStatus.Compelled at h
  cases e : m.file.instrument <;> rw [e] at h
  · obtain ⟨_, _, _, _, _, _, timing, _⟩ := h
    exact timing.2.2.1
  · obtain ⟨_, _, active, _⟩ := h
    exact active.1.2.2.1

theorem storage_no_search (d : Decision) (r : RetentionRule)
    (theory : StorageTheory d.facts d.record) (stored : d.facts.privateStorage r) :
    ¬ d.record.Search (.retention r) := by
  have separate : (d.facts.file.instrument).grantsAccess = false := by
    cases d.facts.file.instrument <;> rfl
  exact fun h => d.record.exclusive _ _ (theory r stored separate) h.2

theorem theories_conflict (d : Decision) (r : RetentionRule)
    (forced : d.facts.compelledPreservation r) (stored : d.facts.privateStorage r)
    (challenger :
      (ReevesTheory d.facts d.record ∧ d.facts.investigativePurpose r ∧ d.facts.lossOfControl r) ∨
      (StateAgentTheory d.facts d.record ∧ d.facts.wouldNotOtherwiseStore r) ∨
      (CompelledProductionTheory d.facts d.record ∧ d.facts.investigativePurpose r))
    (government : StorageTheory d.facts d.record) : False := by
  have separate : (d.facts.file.instrument).grantsAccess = false := by
    cases d.facts.file.instrument <;> rfl
  apply d.record.exclusive _ _ (government r stored separate)
  rcases challenger with ⟨reeves, purpose, control⟩ | ⟨agent, extra⟩ | ⟨production, purpose⟩
  · exact reeves r forced purpose control
  · exact agent r forced extra
  · exact production r forced purpose

theorem police_link (d : Decision) (c : Context) (i : Information)
    (request : c.policeRequest = some i) (link : i.linksActivity = true) :
    d.record.Search c ∧ ¬ d.record.proved .government .intrusion c :=
  let h := d.law.spencer c i request link
  ⟨h, fun p => d.record.exclusive _ _ p h.2⟩

theorem emergency_interception (d : Decision) :
    ¬ d.evaluation.interceptionReasonable ⟨False, False⟩ :=
  d.law.tse _ id id

/-! ## Consistency on a common record of facts -/

def exampleFile : Case where
  timeline := ⟨some 0, some 100⟩
  today := 180
  provider := covered
  instrument := .regulation
  claimant := ⟨True, False, True⟩
  context := .retention ipRule
  scope := ⟨by decide, trivial, rfl, rfl, rfl⟩
  ripe := True

def commonFacts (k : Case) : Facts where
  coversManyNonSuspects r := r = ipRule
  wouldNotOtherwiseStore _ := True
  file := k
  investigativePurpose _ := True
  lossOfControl _ := True
  privateStorage _ := True
  noOtherAccountability _ := False

theorem example_compelled : (commonFacts exampleFile).compelledPreservation ipRule :=
  advance_regulation_binds

/-- The same advance regulation can face review. With communication on day
50 and no extension, the ordinary deadline would have passed by day 180. -/
theorem advance_regulation_review (applies : Prop) :
    let k := { exampleFile with communicated := some 50, regulationDeadlineApplies := applies }
    k.CanBeHeard .saaiaReview ↔ ¬ applies := by
  intro k
  constructor
  · rintro ⟨t, ⟨target, _⟩, _, _, time, _⟩ appliesNow
    change some (.regulation _ : Target) = some t at target
    cases target
    exact absurd (((time 50 rfl).2.2 appliesNow).resolve_left id) (by decide : ¬ 180 ≤ 50 + 30)
  · intro exempt
    refine ⟨.regulation ipRegulation, ⟨rfl,
      ⟨⟨0, rfl, by decide⟩, (by decide : 50 ≤ 180), trivial⟩, fun _ => rfl⟩,
      .inl trivial, trivial, ?_, ?_, ?_⟩
    · intro start h
      change some 50 = some start at h
      cases h
      exact ⟨by decide, (by decide : 50 ≤ 180), fun h => False.elim (exempt h)⟩
    · exact fun _ h => False.elim h
    · intro _ h
      cases h

/-- Independent choices for intrusion, a government reasonableness proof,
and a disputed search outside retention. -/
def sampleRecord (taking reasonable : Bool) (extra : Measure → Prop) : Record where
  proved
    | .challenger, .expectation, c =>
        c.measure = .metadataRetention ∨ c.policeRequest.isSome ∨ extra c.measure
    | .challenger, .intrusion, c =>
        (c.measure = .metadataRetention ∧ taking = true) ∨ c.policeRequest.isSome ∨
        (c.measure ≠ .metadataRetention ∧ extra c.measure)
    | .government, .intrusion, c => c.measure = .metadataRetention ∧ taking = false
    | .government, .reasonable, c => reasonable = true ∧ c.measure = .metadataRetention
    | _, _, _ => False
  exclusive := by
    intro q c
    cases q <;> cases c <;> cases taking <;> simp [Context.measure, Context.policeRequest]

def sampleDecision (k : Case) (taking : Bool) (reasonable := false)
    (extra : Measure → Prop := fun _ => False) : Decision where
  facts := commonFacts k
  record := sampleRecord taking reasonable extra
  evaluation := ⟨fun _ => False, fun _ => False, fun i => i.laterNotice,
    fun _ _ => True, fun _ _ => False, fun _ _ => True⟩
  law := {
    spencer := by
      intro c i h _
      simp [Record.Search, sampleRecord, h]
    bykovets := by
      intro c i h _
      simp [Record.Search, sampleRecord, h]
    review := fun _ h => False.elim h
    reliability := fun _ h => False.elim h
    tse := fun _ h _ => h
    oakes := fun _ _ h => False.elim h
  }

theorem breadth_is_contested (k : Case) (r : RetentionRule) :
    ∃ d : Decision, d.facts = commonFacts k ∧
      d.record.proved .government .reasonable (.retention r) :=
  ⟨sampleDecision k true true, rfl, rfl, rfl⟩

theorem sample_breadth (k : Case) : BreadthAnalogy (sampleDecision k true) :=
  fun _ _ h => Bool.noConfusion h.1

def sampleMerits (k : Case) (taking : Bool) : Merits where
  decision := sampleDecision k taking
  requiredByAct _ := False
  division := ⟨fun _ => .otherFederal, fun _ => False, fun _ => False⟩
  speech := ⟨False, False, False, False⟩
  deprivation := ⟨False, False, False, False, False⟩
  charge := ⟨False, False, False⟩

theorem storage_survives (k : Case) (r : RetentionRule) (target : k.context = .retention r) :
    ¬ (sampleMerits k false).Inconsistent := by
  rintro (bad | ⟨g, ⟨h, _⟩, _⟩)
  · exact bad trivial
  · cases g with
    | privacy =>
      change (sampleDecision k false).record.SectionEight k.context at h
      rw [target] at h
      exact storage_no_search (sampleDecision k false) r
        (fun _ _ _ => ⟨rfl, rfl⟩) trivial h.1
    | speech => simp [Merits.Infringes, Merits.file, sampleMerits, sampleDecision,
        commonFacts, target, Expression.Limited] at h
    | fundamentalJustice => exact h.1
    | fairTrial => obtain ⟨_, _, _, denied⟩ := h; exact denied

theorem example_violation : (sampleMerits exampleFile true).Violates .privacy :=
  reeves_violation _ ipRule rfl (fun _ _ => .inl rfl)
    (fun _ _ _ _ => .inl ⟨rfl, rfl⟩) rfl example_compelled trivial trivial
    (sample_breadth _) rfl id

theorem example_act_stands : ¬ (sampleMerits exampleFile true).DefectAt .statute := by
  rintro (bad | ⟨_, _, _, h | h⟩)
  · exact bad trivial
  all_goals cases h

/-- The term is authorized and the reasons otherwise adequate. The Act
permits a different choice. Only the selected term breaches the Charter. -/
theorem charter_regulation_falls :
    ∃ (v : Review) (r : Regulation), v.file = exampleFile ∧ v.file.Reviewable (.regulation r) ∧
      r.MeetsAct ∧ v.coherentAndJustified ∧ v.merits.Violates .privacy ∧
      v.merits.DefectAt .instrument ∧ ¬ v.merits.DefectAt .statute ∧ v.RegulationFalls := by
  let r : Regulation := ipRegulation
  let v : Review := ⟨sampleMerits exampleFile true, True⟩
  have heard : v.file.Reviewable (.regulation r) :=
    ⟨⟨rfl, ⟨⟨0, rfl, by decide⟩, by decide, trivial⟩, fun _ => rfl⟩,
      .inl trivial, trivial, (fun _ h => by cases h), (fun _ h => h.elim),
      (fun _ h => by cases h)⟩
  have defect : v.merits.DefectAt .instrument := by
    refine ⟨.privacy, example_violation, ?_, ?_⟩
    · rintro ⟨_, h, _⟩
      cases h
    · rintro (h | h) <;> cases h
  exact ⟨v, r, rfl, heard, ⟨exampleFile.scope, trivial, trivial, by decide⟩, trivial,
    example_violation, defect, example_act_stands, unconstitutional_regulation v r heard
      ((defect_location _).mpr (.inr defect))⟩

/-- Hypothetical only. An override of section 8 leaves a choice to
acknowledge the statutory breach. Neither choice disables the law. -/
theorem declaration_without_invalidation :
    ∃ m : Merits, m.DeclaresDespiteOverride .privacy True ∧
      ¬ m.DeclaresDespiteOverride .privacy False ∧
      ¬ m.DeclarationWins .statute ∧
      ∀ f : RemedyFindings, ∀ form delay elapsed, ¬ f.NoForce m .statute form delay elapsed := by
  let o : Override := ⟨fun _ n => n = 8, True, 0⟩
  let m := { sampleMerits exampleFile true with
    requiredByAct := fun _ => True, declaration := some o }
  have shield : m.Shielded .privacy :=
    ⟨o, rfl, rfl, trivial, by decide, .inr ⟨by decide, by decide⟩⟩
  suffices ok : ¬ m.DefectAt .statute by
    exact ⟨m, ⟨⟨⟨0, rfl, by decide⟩, .inl trivial, trivial⟩, example_compelled,
      example_violation, shield, .inr trivial, trivial⟩, fun h => h.2.2.2.2.2,
      fun h => ok h.2.1, fun _ _ _ _ h => ok h.2.1⟩
  rintro (bad | ⟨g, ⟨limit, _⟩, live, _⟩)
  · exact bad trivial
  cases g with
  | privacy => exact live shield
  | speech => exact limit.1
  | fundamentalJustice => exact limit.1
  | fairTrial => obtain ⟨_, _, _, denied⟩ := limit; exact denied

/-- Only attribution changes between the two wins. -/
theorem premises_do_not_decide :
    (∃ m : Merits, m.decision.facts = commonFacts exampleFile ∧ RetentionPrivacy m.decision.record ∧
      ReevesTheory m.decision.facts m.decision.record ∧ BreadthAnalogy m.decision ∧
      m.file.target = some (.regulation ipRegulation) ∧
      m.DeclarationWins .instrument ∧ ¬ m.DefectAt .statute ∧
      ({ m with requiredByAct := fun _ => True } : Merits).DeclarationWins .statute) ∧
    (∃ m : Merits, m.decision.facts = commonFacts exampleFile ∧ RetentionPrivacy m.decision.record ∧
      StorageTheory m.decision.facts m.decision.record ∧ ¬ m.Inconsistent ∧
      ∀ l, ¬ m.DeclarationWins l) := by
  have privacy (b) : RetentionPrivacy (sampleDecision exampleFile b).record := fun _ _ => .inl rfl
  have theory : ReevesTheory (commonFacts exampleFile) (sampleDecision exampleFile true).record :=
    fun _ _ _ _ => .inl ⟨rfl, rfl⟩
  let m := sampleMerits exampleFile true
  have win (law : Prop) :=
    one_path_to_win { m with requiredByAct := fun _ => law } ipRule rfl
      ⟨⟨0, rfl, Nat.zero_le _⟩, .inl trivial, trivial⟩ (by rintro ⟨_, h, _⟩; cases h)
      (privacy true) theory rfl example_compelled trivial trivial (sample_breadth _) rfl id
  have ok := storage_survives exampleFile ipRule rfl
  refine ⟨⟨m, rfl, privacy true, theory, sample_breadth _, rfl, ?_, example_act_stands, ?_⟩,
    ⟨sampleMerits exampleFile false, rfl, privacy false, fun _ _ _ => ⟨rfl, rfl⟩, ok, ?_⟩⟩
  · simpa only [m, sampleMerits, ite_eq_right (id : ¬ False)] using win False
  · simpa only [ite_eq_left trivial] using win True
  · intro l h
    apply ok
    rw [defect_location]
    cases l
    · exact .inl h.2.1
    · exact .inr h.2.1

theorem instrument_win_does_not_imply_statute :
    ¬ ∀ m : Merits, m.DeclarationWins .instrument → m.DeclarationWins .statute := by
  obtain ⟨⟨m, _, _, _, _, _, win, valid, _⟩, _⟩ := premises_do_not_decide
  exact fun all => valid (all m win).2.1

theorem common_facts_conflict (d : Decision) (h : d.facts = commonFacts exampleFile) :
    ¬ ((ReevesTheory d.facts d.record ∨ StateAgentTheory d.facts d.record ∨
        CompelledProductionTheory d.facts d.record) ∧ StorageTheory d.facts d.record) := by
  rintro ⟨a, b⟩
  apply theories_conflict d ipRule _ _ _ b
  · rw [h]
    exact example_compelled
  · rw [h]
    trivial
  · rw [h] at a ⊢
    exact a.imp (fun r => ⟨r, trivial, trivial⟩)
      (Or.imp (fun s => ⟨s, trivial⟩) (fun p => ⟨p, trivial⟩))

theorem confirmation_open (i : Information) :
    (∃ d : Decision, d.record.SectionEight (.confirmation i)) ∧
    (∃ d : Decision, ¬ d.record.Search (.confirmation i)) := by
  let k := { exampleFile with context := .confirmation i, scope := trivial }
  refine ⟨⟨sampleDecision k false false (· = .confirmationDemand), ?_⟩,
    ⟨sampleDecision k false, ?_⟩⟩ <;>
    simp [sampleDecision, sampleRecord, Record.SectionEight, Record.Search, Record.Unreasonable,
      Context.measure, Context.policeRequest, Measure.safeguards, Safeguards.onus]

/-- A review of the actual seven-month regulation. The constitutional claim
tests section 5(2)(d) on a permitted six-month category in that file. -/
theorem regulation_alone_falls :
    ∃ (v : Review) (r : Regulation), v.file.target = some (.regulation r) ∧
      r.duty = .retain { ipRule with months := 7 } ∧ v.RegulationFalls ∧
      v.file.context = .retention ipRule ∧
      ipRule.WithinAct ∧ ¬ v.merits.Inconsistent := by
  let r : Regulation := ⟨.retain { ipRule with months := 7 }, 150, 160, True, True, False, False⟩
  let k : Case := { exampleFile with
    provider := { covered with regulation := some r }
    writtenNoticeWithCopy := some 151
    communicated := some 150
    regulationNoticeApplies := True }
  let v : Review := ⟨sampleMerits k false, True⟩
  refine ⟨v, r, rfl, rfl, excessive_period v r { ipRule with months := 7 } rfl ?_ (by decide), rfl,
    exampleFile.scope, storage_survives k ipRule rfl⟩
  refine ⟨⟨rfl, ⟨⟨0, rfl, by decide⟩, by decide, trivial⟩,
    fun h => False.elim ((by decide : ¬ 7 ≤ 6) h.1)⟩,
    .inl trivial, trivial, ?_, fun _ _ => ⟨151, rfl, by decide, by decide⟩, ?_⟩
  · intro start h
    change some 150 = some start at h
    cases h
    exact ⟨by decide, by decide, fun _ => .inr (by decide)⟩
  · intro day h
    change some 151 = some day at h
    cases h
    exact ⟨by decide, by decide⟩

def capabilityFile : Case := { exampleFile with
  context := .capability
  scope := trivial
  provider := { covered with
    regulation := some ⟨.capability, 100, 150, True, False, False, False⟩ } }

theorem capability_review : capabilityFile.CanBeHeard .saaiaReview :=
  ⟨.regulation ⟨.capability, 100, 150, True, False, False, False⟩, ⟨rfl,
    ⟨⟨0, rfl, by decide⟩, by decide, trivial⟩, fun _ => rfl⟩, .inl trivial, trivial,
    (fun _ h => by cases h), (fun _ h => h.elim), (fun _ h => by cases h)⟩

theorem capability_open :
    (∃ d : Decision, d.record.SectionEight .capability) ∧
    (∃ d : Decision, ¬ d.record.SectionEight .capability) := by
  refine ⟨⟨sampleDecision capabilityFile false false (· = .accessCapability), ?_⟩,
    ⟨sampleDecision capabilityFile false, ?_⟩⟩ <;>
    simp [sampleDecision, sampleRecord, Record.SectionEight, Record.Search, Record.Unreasonable,
      Context.measure, Context.policeRequest, Measure.safeguards, Safeguards.onus]

/-- Review may precede commencement of the particular regulation. This still
requires that the regulation has been made and that the dispute is ripe. -/
theorem review_before_application :
    ∃ (v : Review) (r : Regulation), v.file.target = some (.regulation r) ∧
      r.made ≤ v.file.today ∧ v.file.today < r.inForceFrom ∧
      v.coherentAndJustified ∧ v.RegulationFalls := by
  let r : Regulation := ⟨.retain { ipRule with months := 7 }, 170, 9999, True, True, False, False⟩
  let k : Case := { exampleFile with provider := { covered with regulation := some r } }
  let v : Review := ⟨sampleMerits k false, True⟩
  refine ⟨v, r, rfl, by decide, by decide, trivial,
    excessive_period v r { ipRule with months := 7 } rfl ?_ (by decide)⟩
  refine ⟨⟨rfl, ⟨⟨0, rfl, by decide⟩, by decide, trivial⟩,
    fun h => False.elim ((by decide : ¬ 7 ≤ 6) h.1)⟩,
    .inl trivial, trivial, ?_, ?_, ?_⟩
  · intro _ h
    cases h
  · intro _ h
    exact False.elim h
  · intro _ h
    cases h

/-- A non-remote contextual connection alone can supply the link. Assume
a personal breach, a competent court and a finding of disrepute. -/
theorem part_two_exclusion_possible :
    ∃ p : PersonalClaim, p.merits.file.context = .retention ipRule ∧
      ¬ p.merits.file.claimant.isProvider ∧ ¬ (p.merits.file.evidence p.right).causal ∧
      p.Exclude := by
  let k := { exampleFile with
    claimant := ⟨True, False, False⟩
    evidence := fun _ => { usedAgainstAccused := True, contextual := True } }
  let p : PersonalClaim := ⟨sampleMerits k true, .privacy, True, True, True, True⟩
  have link : (k.evidence .privacy).Connected := ⟨trivial, .inr (.inr trivial), id⟩
  refine ⟨p, rfl, id, id, ⟨⟨0, rfl, by decide⟩, trivial, trivial, trivial, ?_, ?_⟩,
    part_two_criminal k rfl ⟨0, 100, rfl, rfl, by decide, by decide⟩
      (.inr ⟨.privacy, link⟩), link, trivial⟩
  · exact example_violation
  · rintro ⟨_, h, _⟩
    cases h

end C22
