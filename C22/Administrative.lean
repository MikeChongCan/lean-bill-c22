import C22.Remedy

namespace C22

/-- Authority.vavilov 85. Assume reasonableness review, a material defect
and a court willing to grant relief if the challenge succeeds. -/
structure Review where
  coherentAndJustified : Prop
  charterEngaged : Prop
  proportionateBalance : Prop

/-- Authority.auer 3 and Authority.vavilov. Assume a retention regulation
and treat failures of the modelled statutory limits as decisive. -/
def Review.RegulationFalls (v : Review) (k : Case) (r : Regulation) : Prop :=
  k.measure = .metadataRetention ∧ k.CanBeHeard .federalCourtReview ∧
    ¬ (r.MeetsAct ∧ v.coherentAndJustified)

/-- Authority.dore 57 and Authority.vavilov. A retention order with a
disclosure decision. Assume a provider challenges the order or that decision. -/
def Review.OrderFalls (v : Review) (k : Case) (a : Disclosure) : Prop :=
  k.measure = .metadataRetention ∧ k.CanBeHeard .federalCourtReview ∧
    k.noticeApplies ∧ k.claimant.isProvider ∧
    ¬ (a.order.MeetsAct ∧ a.Balanced ∧ v.coherentAndJustified ∧
      (v.charterEngaged → v.proportionateBalance))

theorem provider_notice (v : Review) (k : Case) (a : Disclosure) (h : v.OrderFalls k a) :
    k.noticeGiven ∧ k.inTime :=
  ⟨h.2.1.2.2.2.2.2.2 h.2.2.2.1 h.2.2.1, h.2.1.2.2.2.2.2.1⟩

/-- Without an extension or exemption the provider must give notice by day 15
after communication to meet both deadlines. -/
theorem notice_window (v : Review) (k : Case) (a : Disclosure)
    (h : v.OrderFalls k a) (ordinary : ¬ k.extendedOrExempt)
    (start : Day) (sent : k.communicated = some start) :
    ∃ day, k.writtenNoticeWithCopy = some day ∧ day ≤ start + 15 := by
  obtain ⟨⟨day, copy, lead⟩, time⟩ := provider_notice v k a h
  simp [Case.inTime, ordinary, sent] at time
  unfold Day at *
  exact ⟨day, copy, by omega⟩

theorem unbalanced_order (v : Review) (k : Case) (a : Disclosure)
    (target : k.measure = .metadataRetention) (heard : k.CanBeHeard .federalCourtReview)
    (notice : k.noticeApplies) (provider : k.claimant.isProvider)
    (request : a.authorizationRequested) (omitted : ¬ a.ministerBalanced) :
    v.OrderFalls k a :=
  ⟨target, heard, notice, provider, fun h => omitted (h.2.1.2 request)⟩

theorem excessive_period (v : Review) (k : Case) (r : Regulation)
    (target : k.measure = .metadataRetention) (heard : k.CanBeHeard .federalCourtReview)
    (long : 6 < r.rule.months) : v.RegulationFalls k r :=
  ⟨target, heard, fun h => Nat.not_le.mpr long h.1.1.1⟩

end C22
