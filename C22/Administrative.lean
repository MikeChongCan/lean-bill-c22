import C22.Remedy

namespace C22

/-- Authority.vavilov 85. Assume ordinary reasonableness review, material
defects and a court willing to grant relief if review succeeds. -/
structure Review where
  merits : Merits
  coherentAndJustified : Prop
  charterEngaged : Prop
  proportionateBalance : Prop

def Review.file (v : Review) := v.merits.file

/-- Authority.dore 57. The court weighs the Charter interest and statutory aims. -/
def Review.Balanced (v : Review) : Prop :=
  v.charterEngaged → v.proportionateBalance

/-- Authority.auer 3 and Authority.vavilov. Only the actual regulation is tested. -/
def Review.RegulationFalls (v : Review) : Prop :=
  ∃ r, v.file.Reviewable (.regulation r) ∧ ¬ (r.MeetsAct ∧ v.coherentAndJustified)

/-- Section 7 includes its own disclosure balance. -/
def Review.OrderFalls (v : Review) : Prop :=
  ∃ o, v.file.Reviewable (.order o) ∧
    ¬ (o.MeetsAct ∧ v.coherentAndJustified ∧ v.Balanced)

/-- Section 15(2.1) concerns the later decision alone. -/
def Review.DisclosureDecisionFalls (v : Review) : Prop :=
  ∃ o d, v.file.Reviewable (.disclosure o d) ∧
    ¬ (d.ministerBalanced ∧ v.coherentAndJustified ∧ v.Balanced)

theorem disclosure_only (v : Review) (o : MinisterialOrder) (d : DisclosureDecision)
    (heard : v.file.Reviewable (.disclosure o d)) (missed : ¬ d.ministerBalanced) :
    v.DisclosureDecisionFalls ∧ ¬ v.OrderFalls := by
  refine ⟨⟨o, d, heard, fun h => missed h.1⟩, ?_⟩
  rintro ⟨_, other, _⟩
  cases heard.1.symm.trans other.1

theorem excessive_period (v : Review) (r : Regulation)
    (heard : v.file.Reviewable (.regulation r)) (long : 6 < r.rule.months) :
    v.RegulationFalls :=
  ⟨r, heard, fun h => Nat.not_le.mpr long h.1.1.1⟩

theorem regulation_made (v : Review) (h : v.RegulationFalls) :
    ∃ r, v.file.target = some (.regulation r) ∧ r.made ≤ v.file.today := by
  obtain ⟨r, heard, _⟩ := h
  exact ⟨r, heard.1, heard.2.1.2.1⟩

/-- Interpretation Act 27(1), (2) and (5). With both ordinary deadlines,
the last notice day is 14 days after communication. -/
theorem notice_window (k : Case) (t : Target) (heard : k.Reviewable t)
    (provider : k.claimant.isProvider) (required : t.NeedsNotice k)
    (limited : t.HasDeadline k) (ordinary : ¬ k.extensionGranted)
    (start : Day) (sent : k.communicated = some start) :
    ∃ day, k.writtenNoticeWithCopy = some day ∧ t.made ≤ day ∧ day ≤ start + 14 := by
  obtain ⟨_, _, _, _, _, time, notice, _⟩ := heard
  obtain ⟨day, copy, existsAlready, lead⟩ := notice provider required
  have deadline := ((time start sent).2.2 limited).resolve_left ordinary
  refine ⟨day, copy, existsAlready, ?_⟩
  unfold Day at *
  omega

theorem notice_after_assent (k : Case) (t : Target) (heard : k.Reviewable t)
    (provider : k.claimant.isProvider) (required : t.NeedsNotice k) :
    ∃ day, k.writtenNoticeWithCopy = some day ∧ k.timeline.Enacted day := by
  obtain ⟨_, ⟨⟨a, ha, early⟩, _⟩, _, _, _, _, notice, _⟩ := heard
  obtain ⟨day, copy, existsAlready, _⟩ := notice provider required
  exact ⟨day, copy, a, ha, Nat.le_trans early existsAlready⟩

theorem review_requires_existing_target (k : Case) (heard : k.CanBeHeard .saaiaReview) :
    ∃ t, k.target = some t ∧ k.timeline.Enacted t.made ∧ t.made ≤ k.today := by
  obtain ⟨t, h⟩ := heard
  exact ⟨t, h.1, h.2.1.1, h.2.1.2.1⟩

end C22
