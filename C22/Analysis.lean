import C22.Challenge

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

/-- But storage by day 180 is possible, if cabinet starts Part 2 and makes a regulation in time. -/
theorem retention_by_day_180_is_possible :
    ∃ (t : Timeline) (p : ProviderStatus), MustRetain t 180 p :=
  ⟨⟨some 0, some 100⟩,
    ⟨True, some ⟨⟨6, True, false, false, false⟩, 150, True, True, False⟩, none, False, False⟩,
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
    (∃ s, m.safeguards = some s ∧ s.burden .reasonableness = .government) ↔
      m = .confirmationDemand ∨ m = .csisDemand ∨ m = .urgentSeizure ∨ m = .metadataRetention := by
  cases m <;> simp [Measure.safeguards, Safeguards.burden]

/-! ## 3. What each dispute turns on -/

/-- **Retention.** If retention is within federal power and does not limit expression, the result
turns exactly on section 8 and section 1. -/
theorem retention_turns_on_section_eight (f : Findings)
    (power : f.withinFederalPowers .metadataRetention)
    (noExpression : ¬ f.limitsExpression .metadataRetention) :
    f.Inconsistent .metadataRetention ↔
      f.privacyExpectation .metadataRetention ∧ f.stateIntrusion .metadataRetention ∧
        ¬ f.lawReasonable .metadataRetention ∧
        ¬ (f.oakes .searchAndSeizure .metadataRetention).Justified := by
  constructor
  · rintro (h | ⟨r, hi, hj⟩)
    · exact absurd power h
    · cases r with
      | expression => exact absurd hi noExpression
      | searchAndSeizure => exact ⟨hi.1, hi.2.1, hi.2.2, hj⟩
  · rintro ⟨hp, hs, hl, hj⟩
    exact .inr ⟨.searchAndSeizure, ⟨hp, hs, hl⟩, hj⟩

/-- **Secrecy.** Under the premises, and if secrecy is within federal power, the result turns
exactly on section 1. The model leaves out the link between secrecy and section 8 notice
(*R. v. Tse*, 2012 SCC 16) and the open court principle. -/
theorem secrecy_turns_on_section_one (f : Findings) (law : f.Premises)
    (power : f.withinFederalPowers .orderSecrecy) :
    f.Inconsistent .orderSecrecy ↔ ¬ (f.oakes .expression .orderSecrecy).Justified := by
  constructor
  · rintro (h | ⟨r, hi, hj⟩)
    · exact absurd power h
    · cases r with
      | expression => exact hj
      | searchAndSeizure => exact absurd rfl (law.searchNeedsInformation _ hi.2.1)
  · exact fun h => .inr ⟨.expression, law.secrecyLimitsExpression, h⟩

/-! ## 4. "Is it legal?" The premises do not decide it

These results are about this model. They show that its premises are too weak to give an answer.
They do not prove that Canadian law as a whole gives no answer, and they say nothing about which
outcome is more likely. -/

def allJustified : Oakes := ⟨True, True, True, True, True⟩

/-- Section 1 fails at minimal impairment. -/
def notMinimal : Oakes := ⟨True, True, True, False, True⟩

/-- A court that accepts the government's case: storage by a company is not a search by the state,
and the other powers are reasonable. -/
def governmentWins : Findings where
  withinFederalPowers _ := True
  privacyExpectation _ := True
  stateIntrusion m := m ≠ .metadataRetention ∧ m.safeguards ≠ none
  lawReasonable _ := True
  limitsExpression m := m = .orderSecrecy
  oakes _ _ := allJustified

/-- A court that agrees on everything else, but finds that retention is an unreasonable seizure that
section 1 does not save. -/
def retentionFalls : Findings :=
  { governmentWins with
    stateIntrusion := fun m => m.safeguards ≠ none
    lawReasonable := fun m => m ≠ .metadataRetention
    oakes := fun r m =>
      if r = .searchAndSeizure ∧ m = .metadataRetention then notMinimal else allJustified }

theorem governmentWins_premises : governmentWins.Premises where
  spencer := by rintro m (rfl | rfl) <;> simp [governmentWins, Measure.safeguards]
  searchNeedsInformation _ h := h.2
  secrecyLimitsExpression := rfl
  criminalProcedure _ _ := trivial

theorem retentionFalls_premises : retentionFalls.Premises where
  spencer := by
    rintro m (rfl | rfl) <;> simp [retentionFalls, governmentWins, Measure.safeguards]
  searchNeedsInformation _ h := h
  secrecyLimitsExpression := rfl
  criminalProcedure _ _ := trivial

theorem allJustified_justified : allJustified.Justified :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

theorem governmentWins_upholds_all (m : Measure) : ¬ governmentWins.Inconsistent m := by
  rintro (h | ⟨_, _, hj⟩)
  · exact h trivial
  · exact hj allJustified_justified

theorem retentionFalls_only_retention (m : Measure) :
    retentionFalls.Inconsistent m ↔ m = .metadataRetention := by
  constructor
  · rintro (h | ⟨r, _, hj⟩)
    · exact absurd trivial h
    · by_cases hm : m = .metadataRetention
      · exact hm
      · exact absurd (by simpa [retentionFalls, hm] using allJustified_justified) hj
  · rintro rfl
    refine .inr ⟨.searchAndSeizure,
      ⟨trivial, by simp [retentionFalls, Measure.safeguards], fun h => h rfl⟩, ?_⟩
    simp [retentionFalls, notMinimal, Oakes.Justified]

/-- **The premises fit both outcomes:** every measure survives, or only retention falls. So the
answer depends on findings that a court must make. -/
theorem premises_do_not_decide :
    (∃ f : Findings, f.Premises ∧ ∀ m, ¬ f.Inconsistent m) ∧
      ∃ f : Findings, f.Premises ∧ ∀ m, f.Inconsistent m ↔ m = .metadataRetention :=
  ⟨⟨_, governmentWins_premises, governmentWins_upholds_all⟩,
    ⟨_, retentionFalls_premises, retentionFalls_only_retention⟩⟩

/-! ## 5. "Can we sue?" -/

/-- Before royal assent there is no law to strike down, so no claim for a declaration. -/
theorem no_declaration_before_assent (c : Case) (h : ¬ c.timeline.Enacted c.today) :
    ¬ c.CanBeHeard .declaration := fun hc => h hc.1

/-- Federal Court review under Part 2 does not reach the Part 1 police and CSIS powers. -/
theorem part_one_not_in_federal_court_review (c : Case) (h : c.measure.part = .one) :
    ¬ c.CanBeHeard .federalCourtReview := by
  rintro ⟨h', _⟩
  simp [h] at h'

/-- **One path to a win against retention.** It is sufficient, not necessary: a challenger can also
win on federal powers, on expression, or on another step of *Oakes*. The challenger must show
standing, `privacy` and `seizure`. The government must defend reasonableness and section 1. -/
theorem one_path_to_win (c : Case) (f : Findings)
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
  exact .inr ⟨.searchAndSeizure, ⟨privacy, seizure, unreasonable⟩,
    fun j => notMinimal j.2.2.2.1⟩

end C22
