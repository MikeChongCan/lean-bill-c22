import C22.Remedy

namespace C22

/-- Authority.vavilov 85. Assume ordinary reasonableness review, material
defects and a court willing to grant relief if review succeeds. -/
structure Review where
  merits : Merits
  /-- Quality of the reasons on the ordinary administrative grounds alone. -/
  coherentAndJustified : Prop

def Review.file (v : Review) := v.merits.file

def Review.charterEngaged (v : Review) (g : Guarantee) := v.merits.Infringes g

/-- Authority.dore 57. For a discretionary decision use the same court
assessment of proportionality as on the merits. -/
def Review.Balanced (v : Review) : Prop :=
  ∀ g, v.charterEngaged g → ¬ v.merits.Shielded g →
    v.merits.decision.evaluation.proportionate g v.file.context

theorem consistent_balance (v : Review) (ok : ¬ v.merits.Inconsistent) : v.Balanced :=
  fun g h live => Classical.byContradiction fun bad =>
    ok (.inr ⟨g, ⟨h, disproportional_limit _ _ _ bad⟩, live⟩)

/-- Authority.auer 3 and Authority.vavilov 55-57, 85. Statutory review
uses reasonableness. A constitutional defect in the term or its authority
independently defeats it, regardless of the quality of the reasons. -/
def Review.RegulationFalls (v : Review) : Prop :=
  ∃ r, v.file.Reviewable (.regulation r) ∧
    ¬ (r.MeetsAct ∧ v.coherentAndJustified ∧ ¬ v.merits.Inconsistent)

def Review.OrderFalls (v : Review) : Prop :=
  ∃ o, v.file.Reviewable (.order o) ∧
    ¬ (o.MeetsAct ∧ v.coherentAndJustified ∧ ¬ v.merits.Inconsistent ∧ v.Balanced)

def Review.DisclosureDecisionFalls (v : Review) : Prop :=
  ∃ s d, v.file.Reviewable (.disclosure s d) ∧
    ¬ (d.MeetsAct ∧ v.coherentAndJustified ∧ ¬ v.merits.Inconsistent ∧ v.Balanced)

theorem unconstitutional_order (v : Review) (o : MinisterialOrder)
    (heard : v.file.Reviewable (.order o)) (bad : v.merits.Inconsistent) : v.OrderFalls :=
  ⟨o, heard, fun h => h.2.2.1 bad⟩

theorem unconstitutional_regulation (v : Review) (r : Regulation)
    (heard : v.file.Reviewable (.regulation r)) (bad : v.merits.Inconsistent) :
    v.RegulationFalls :=
  ⟨r, heard, fun h => h.2.2 bad⟩

theorem unbalanced_disclosure (v : Review) (s : Subject) (d : DisclosureDecision)
    (heard : v.file.Reviewable (.disclosure s d)) (missed : ¬ d.ministerBalanced) :
    v.DisclosureDecisionFalls :=
  ⟨s, d, heard, fun h => missed h.1.1⟩

theorem regulator_refusal (v : Review) (s : Subject) (d : DisclosureDecision)
    (heard : v.file.Reviewable (.disclosure s d)) (relevant : d.relevantToRegulator)
    (refusal : d.permission = .refused) : v.DisclosureDecisionFalls :=
  ⟨s, d, heard, fun h => h.1.2 relevant refusal⟩

theorem excessive_period (v : Review) (r : Regulation) (rule : RetentionRule)
    (term : r.duty = .retain rule)
    (heard : v.file.Reviewable (.regulation r)) (long : 6 < rule.months) :
    v.RegulationFalls := by
  refine ⟨r, heard, fun h => ?_⟩
  have ok := h.1.1
  rw [term] at ok
  exact Nat.not_le.mpr long ok.1

theorem regulation_made (v : Review) (h : v.RegulationFalls) :
    ∃ r, v.file.target = some (.regulation r) ∧ r.made ≤ v.file.today := by
  obtain ⟨r, heard, _⟩ := h
  exact ⟨r, heard.1.1, heard.1.2.1.2.1⟩

/-- Interpretation Act 27(1), (2) and (5). With both ordinary deadlines,
the last notice day is 14 days after communication. -/
theorem notice_window (k : Case) (t : Target) (heard : k.Reviewable t)
    (provider : k.claimant.isProvider) (required : t.NeedsNotice k)
    (limited : t.HasDeadline k) (ordinary : ¬ k.extensionGranted)
    (start : Day) (sent : k.communicated = some start) :
    ∃ day, k.writtenNoticeWithCopy = some day ∧ t.made ≤ day ∧ day ≤ start + 14 := by
  obtain ⟨_, _, _, time, notice, _⟩ := heard
  obtain ⟨day, copy, existsAlready, lead⟩ := notice provider required
  have deadline := ((time start sent).2.2 limited).resolve_left ordinary
  refine ⟨day, copy, existsAlready, ?_⟩
  unfold Day at *
  omega

theorem notice_after_assent (k : Case) (t : Target) (heard : k.Reviewable t)
    (provider : k.claimant.isProvider) (required : t.NeedsNotice k) :
    ∃ day, k.writtenNoticeWithCopy = some day ∧ k.timeline.Enacted day := by
  obtain ⟨⟨_, ⟨⟨a, ha, early⟩, _⟩, _⟩, _, _, _, notice, _⟩ := heard
  obtain ⟨day, copy, existsAlready, _⟩ := notice provider required
  exact ⟨day, copy, a, ha, Nat.le_trans early existsAlready⟩

theorem review_requires_existing_target (k : Case) (heard : k.CanBeHeard .saaiaReview) :
    ∃ t, k.target = some t ∧ k.timeline.Enacted t.made ∧ t.made ≤ k.today := by
  obtain ⟨t, h⟩ := heard
  exact ⟨t, h.1.1, h.1.2.1.1, h.1.2.1.2.1⟩

end C22
