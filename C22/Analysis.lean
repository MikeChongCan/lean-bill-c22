import C22.Challenge

/-!
# Results

What follows from the text and the tests, and what does not.
-/

namespace C22

/-! ## 1. When does metadata storage start? -/

/-- Royal assent on day 0, and no cabinet order for Part 2. -/
def assentOnly : Timeline := ⟨some 0, none⟩

/-- 180 days after royal assent, Part 1 is in force. -/
theorem partOne_at_180 : assentOnly.PartOneInForce 180 := ⟨0, rfl, by decide⟩

/-- Without a cabinet order, no provider has to store metadata, on any day. -/
theorem no_retention_without_cabinet_order (t : Timeline) (h : t.partTwoOrder = none)
    (today : Day) (i : Instruments) : ¬ MustRetain t today i := by
  rintro ⟨⟨_, d, hd, _⟩, _⟩
  simp [h] at hd

/-- Even with Part 2 in force, no provider has to store metadata before there is a regulation or a
ministerial order. -/
theorem no_retention_without_instrument (t : Timeline) (today : Day) (i : Instruments)
    (hr : i.regulation = none) (ho : i.order = none) : ¬ MustRetain t today i := by
  rintro ⟨_, ⟨_, r, h, _⟩ | ⟨o, h, _⟩⟩
  · simp [hr] at h
  · simp [ho] at h

/-- So "in 180 days, providers must start storing metadata" does not follow from the bill. -/
theorem post_claim_does_not_follow :
    ¬ ∀ (t : Timeline) (i : Instruments), t.PartOneInForce 180 → MustRetain t 180 i := by
  intro h
  exact no_retention_without_cabinet_order assentOnly rfl 180 ⟨True, none, none⟩
    (h assentOnly _ partOne_at_180)

/-! ## 2. The limits in the text -/

/-- A valid regulation can never ask for more than six months. -/
theorem regulation_at_most_six_months (r : Regulation) (h : r.MeetsAct) : r.rule.months ≤ 6 :=
  h.1.1

/-- A valid ministerial order can never ask for more than six months. -/
theorem order_at_most_six_months (o : MinisterialOrder) (h : o.MeetsAct) : o.rule.months ≤ 6 :=
  h.1.1

/-- The Act's express conditions do not guarantee a proportionate regulation. A regulation can meet
all of them and still be disproportionate. (The government says that cabinet must consider this
anyway. That duty is not in the text of section 5.) -/
theorem act_allows_disproportionate_regulation :
    ∃ r : Regulation, r.MeetsAct ∧ ¬ r.necessaryAndProportionate :=
  ⟨⟨⟨6, false, false, false⟩, True, False⟩, ⟨⟨by decide, rfl, rfl, rfl⟩, trivial⟩, id⟩

/-! ## 3. Where the government must justify itself -/

/-- None of the three data powers meets the full *Hunter* default standard. -/
theorem no_measure_meets_hunter_default (m : Measure) (s : Safeguards)
    (h : m.safeguards = some s) : ¬ s.MeetsHunterDefault := by
  cases m <;> simp [Measure.safeguards] at h <;> subst h <;>
    simp [Safeguards.MeetsHunterDefault]

/-- Exactly two powers have no judge in advance: the confirmation demand and retention. **If** a
court finds that they are searches, the government must rebut a presumption. -/
theorem presumed_unreasonable_iff (m : Measure) :
    (∃ s, m.safeguards = some s ∧ s.PresumedUnreasonable) ↔
      m = .confirmationDemand ∨ m = .metadataRetention := by
  cases m <;> simp [Measure.safeguards, Safeguards.PresumedUnreasonable]

/-! ## 4. How each side wins -/

/-- **Challenger, section 8.** Four findings together make retention invalid. -/
theorem retention_invalid_if (f : Findings)
    (privacy : f.privacyExpectation .metadataRetention)
    (seizure : f.stateIntrusion .metadataRetention)
    (unreasonable : ¬ f.lawReasonable .metadataRetention)
    (notSaved : ¬ (f.oakes .searchAndSeizure .metadataRetention).Justified) :
    f.Inconsistent .metadataRetention :=
  .inr ⟨.searchAndSeizure, ⟨privacy, seizure, unreasonable⟩, notSaved⟩

/-- One failed step is enough to fail *Oakes*. Minimal impairment is the usual battleground. -/
theorem not_justified_of_not_minimal (o : Oakes) (h : ¬ o.minimalImpairment) : ¬ o.Justified :=
  fun j => h j.2.2.2.1

/-- **Challenger, section 2(b).** The government concedes that secrecy engages expression. So the
secrecy rule stands or falls on section 1 and on federal power. -/
theorem secrecy_turns_on_section_one (f : Findings) (law : f.RespectsSettledLaw)
    (power : f.withinFederalPowers .orderSecrecy)
    (noSearch : ¬ f.stateIntrusion .orderSecrecy) :
    f.Inconsistent .orderSecrecy ↔ ¬ (f.oakes .expression .orderSecrecy).Justified := by
  constructor
  · rintro (h | ⟨r, hi, hj⟩)
    · exact absurd power h
    · cases r with
      | expression => exact hj
      | searchAndSeizure => exact absurd hi.2.1 noSearch
  · exact fun h => .inr ⟨.expression, law.secrecyEngagesExpression, h⟩

/-- **Government.** Retention survives if it is within federal power, does not limit expression, and
*any one* of the three section 8 elements fails. -/
theorem retention_valid_if (f : Findings)
    (power : f.withinFederalPowers .metadataRetention)
    (noExpression : ¬ f.limitsExpression .metadataRetention)
    (defence : ¬ f.privacyExpectation .metadataRetention ∨
      ¬ f.stateIntrusion .metadataRetention ∨ f.lawReasonable .metadataRetention) :
    ¬ f.Inconsistent .metadataRetention := by
  rintro (h | ⟨r, hi, _⟩)
  · exact h power
  · cases r with
    | expression => exact noExpression hi
    | searchAndSeizure =>
      obtain ⟨hp, hs, hl⟩ := hi
      rcases defence with h | h | h
      · exact h hp
      · exact h hs
      · exact hl h

/-! ## 5. "Is it legal?" The model does not decide it -/

/-- Every section 1 step succeeds. -/
def allJustified : Oakes := ⟨True, True, True, True, True⟩

/-- Section 1 fails at minimal impairment. -/
def notMinimal : Oakes := ⟨True, True, True, False, True⟩

/-- A court that accepts the government's case. -/
def governmentWins : Findings where
  withinFederalPowers _ := True
  privacyExpectation _ := True
  stateIntrusion _ := True
  lawReasonable _ := True
  limitsExpression m := m = .orderSecrecy
  oakes _ _ := allJustified

/-- A court that accepts the challenge to retention only. -/
def retentionFalls : Findings :=
  { governmentWins with
    lawReasonable := fun m => m ≠ .metadataRetention
    oakes := fun r m =>
      if r = .searchAndSeizure ∧ m = .metadataRetention then notMinimal else allJustified }

theorem governmentWins_settled : governmentWins.RespectsSettledLaw :=
  ⟨trivial, trivial, rfl⟩

theorem retentionFalls_settled : retentionFalls.RespectsSettledLaw :=
  ⟨trivial, trivial, rfl⟩

theorem allJustified_justified : allJustified.Justified :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

theorem governmentWins_valid (m : Measure) : ¬ governmentWins.Inconsistent m := by
  rintro (h | ⟨_, _, hj⟩)
  · exact h trivial
  · exact hj allJustified_justified

theorem retentionFalls_invalid : retentionFalls.Inconsistent .metadataRetention := by
  refine retention_invalid_if _ trivial trivial (fun h => h rfl) ?_
  exact not_justified_of_not_minimal _ (by simp [retentionFalls, notMinimal])

/-- **Main result.** The points treated as settled fit both outcomes: a court can uphold every
measure, or strike down retention. So the answer needs a real court, with evidence. -/
theorem legality_is_open :
    (∃ f : Findings, f.RespectsSettledLaw ∧ ∀ m, ¬ f.Inconsistent m) ∧
      ∃ f : Findings, f.RespectsSettledLaw ∧ f.Inconsistent .metadataRetention :=
  ⟨⟨_, governmentWins_settled, governmentWins_valid⟩,
    ⟨_, retentionFalls_settled, retentionFalls_invalid⟩⟩

/-- Retention can fall while every other measure survives ("to the extent of the inconsistency"). -/
theorem retention_can_fall_alone (m : Measure) (h : m ≠ .metadataRetention) :
    ¬ retentionFalls.Inconsistent m := by
  rintro (hp | ⟨_, _, hj⟩)
  · exact hp trivial
  · exact hj (by simpa [retentionFalls, h] using allJustified_justified)

/-! ## 6. "Can we sue?" -/

/-- Before royal assent there is no law to strike down, so no claim for a declaration. -/
theorem no_declaration_before_assent (c : Case) (h : c.timeline.royalAssent = none) :
    ¬ c.CanBeHeard .declaration := by
  rintro ⟨⟨_, ha, _⟩, _⟩
  simp [h] at ha

/-- Cabinet can refer the question at any time, also before royal assent. -/
theorem reference_any_time (c : Case) (h : c.cabinetRefers) : c.CanBeHeard .federalReference := h

/-- After royal assent, a group that nobody has ordered to do anything can still sue, if the court
grants public interest standing and finds that the case is not too early. -/
theorem group_can_sue_after_assent (c : Case) (enacted : c.timeline.Enacted c.today)
    (standing : c.claimant.courtGrantsPublicInterest) (ripe : c.ripe) :
    c.CanBeHeard .declaration :=
  ⟨enacted, .inr standing, ripe⟩

/-- **The whole path to a win against retention.** Every hypothesis is something that the challenger
must get from the court. -/
theorem path_to_win (c : Case) (f : Findings)
    (target : c.measure = .metadataRetention)
    (enacted : c.timeline.Enacted c.today)
    (standing : c.claimant.HasStanding)
    (ripe : c.ripe)
    (privacy : f.privacyExpectation .metadataRetention)
    (seizure : f.stateIntrusion .metadataRetention)
    (unreasonable : ¬ f.lawReasonable .metadataRetention)
    (notMinimal : ¬ (f.oakes .searchAndSeizure .metadataRetention).minimalImpairment) :
    c.DeclarationWins f := by
  refine ⟨⟨enacted, standing, ripe⟩, ?_⟩
  rw [target]
  exact retention_invalid_if f privacy seizure unreasonable
    (not_justified_of_not_minimal _ notMinimal)

end C22
