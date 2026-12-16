import C22.OtherRights
import C22.Federalism
import C22.Challenge

namespace C22

/-- One challenge, with findings for the additional grounds. -/
structure Merits where
  decision : Decision
  division : Division
  speech : Context → Expression
  deprivation : Context → Deprivation
  charge : Context → Charge

def Merits.Infringes (m : Merits) (c : Context) : Guarantee → Prop
  | .privacy => m.decision.record.SectionEight c
  | .speech =>
    match c with
    | .secrecy a => a.publication.Limited
    | _ => (m.speech c).Limited
  | .fundamentalJustice => (m.deprivation c).SectionSeven
  | .fairTrial => (m.charge c).SectionEleven ∧ (m.charge c).fairTrialDenied

def Merits.Violates (m : Merits) (c : Context) (r : Guarantee) : Prop :=
  m.Infringes c r ∧ m.decision.record.Unsaved r c

/-- Section 52(1) grounds before any future override. -/
def Merits.Inconsistent (m : Merits) (c : Context) : Prop :=
  ¬ m.division.Valid c.measure ∨ ∃ r, m.Violates c r

def Case.DeclarationWins (k : Case) (m : Merits) (c : Context) : Prop :=
  k.measure = c.measure ∧ k.CanBeHeard .declaration ∧ m.Inconsistent c

/-- Authority.schachter and Authority.ontarioG. The court decides whether
tailoring fits legislative intent and leaves a workable law. -/
inductive Relief where
  | strike
  | sever
  | readDown

structure RemedyFindings where
  separable : Prop
  preciseNarrowerScope : Prop
  legislatureWouldKeepRest : Prop
  governmentProvedCompellingInterest : Prop
  governmentProvedDuration : Nat → Prop
  courtGrantsSuspension : Prop

def RemedyFindings.Fits (f : RemedyFindings) : Relief → Prop
  | .strike => True
  | .sever => f.separable ∧ f.legislatureWouldKeepRest
  | .readDown => f.preciseNarrowerScope ∧ f.legislatureWouldKeepRest

/-- Authority.ontarioG 133 and 135. Only the inconsistent extent is affected.
Time runs from the declaration. Zero delay means immediate effect. -/
def RemedyFindings.NoForce (f : RemedyFindings) (m : Merits) (c : Context)
    (form : Relief) (delay elapsed : Nat) : Prop :=
  m.Inconsistent c ∧ f.Fits form ∧
    (delay = 0 ∨ (f.governmentProvedCompellingInterest ∧
      f.governmentProvedDuration delay ∧ f.courtGrantsSuspension)) ∧ delay ≤ elapsed

theorem no_unsupported_delay (f : RemedyFindings) (m : Merits) (c : Context)
    (form : Relief) (delay elapsed : Nat) (h : f.NoForce m c form delay elapsed)
    (missing : ¬ f.governmentProvedCompellingInterest) : delay = 0 :=
  h.2.2.1.resolve_right (fun p => missing p.1)

/-- Section 24(1) and Authority.edwards for personal section 8 standing. -/
structure PersonalClaim where
  competentCourt : Prop
  ownRightViolated : Prop
  appropriateAndJust : Prop
  evidenceObtainedInBreach : Prop
  /-- Authority.grant 71. Disrepute after balancing seriousness of conduct,
  impact on the accused and society's interest in a decision on the merits. -/
  admissionBringsDisrepute : Prop

def PersonalClaim.IndividualRelief (p : PersonalClaim) : Prop :=
  p.competentCourt ∧ p.ownRightViolated ∧ p.appropriateAndJust

/-- Authority.edwards and Authority.grant. Section 24(2) on the criminal route. -/
def PersonalClaim.Exclude (p : PersonalClaim) (k : Case) : Prop :=
  k.CanBeHeard .criminalCase ∧ p.competentCourt ∧ p.ownRightViolated ∧
    p.evidenceObtainedInBreach ∧ p.admissionBringsDisrepute

theorem no_third_party_remedy (p : PersonalClaim) (k : Case) (h : ¬ p.ownRightViolated) :
    ¬ p.IndividualRelief ∧ ¬ p.Exclude k :=
  ⟨fun x => h x.2.1, fun x => h x.2.2.1⟩

theorem no_part_two_exclusion_route (p : PersonalClaim) (k : Case)
    (h : k.measure = .metadataRetention) : ¬ p.Exclude k := by
  intro x
  have part := x.1.1
  simp [h, Measure.part] at part

/-- Section 33. One prospective declaration, measured in completed years
since entry into force. A renewal would be a new declaration. -/
structure Override where
  expresslyCovers : Measure → Nat → Prop
  stillInTerm : Prop
  yearsElapsed : Nat

def Override.Effective (o : Override) (m : Measure) (number : Nat) : Prop :=
  o.expresslyCovers m number ∧ o.stillInTerm ∧ o.yearsElapsed < 5 ∧
    (number = 2 ∨ (7 ≤ number ∧ number ≤ 15))

def Guarantee.section : Guarantee → Nat
  | .privacy => 8
  | .speech => 2
  | .fundamentalJustice => 7
  | .fairTrial => 11

def Merits.AfterOverride (m : Merits) (c : Context) (o : Override) : Prop :=
  ¬ m.division.Valid c.measure ∨
    ∃ r, m.Violates c r ∧ ¬ o.Effective c.measure r.section

theorem federalism_survives (m : Merits) (c : Context) (o : Override)
    (h : ¬ m.division.Valid c.measure) : m.AfterOverride c o := .inl h

theorem override_expires (m : Merits) (c : Context) (o : Override)
    (h : 5 ≤ o.yearsElapsed) : m.AfterOverride c o ↔ m.Inconsistent c := by
  simp [Merits.AfterOverride, Merits.Inconsistent, Override.Effective, Nat.not_lt.mpr h]

end C22
