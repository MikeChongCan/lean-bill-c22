import C22.OtherRights
import C22.Federalism

namespace C22

/-- Authority.ford. Section 33 declarations operate prospectively. Count completed
years since entry into force at the time of the challenged interference. -/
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

inductive Locus where
  | statute | instrument

/-- The record and additional findings concern one file. The bill has no override. -/
structure Merits where
  decision : Decision
  division : Division
  speech : Expression
  deprivation : Deprivation
  charge : Charge
  /-- Authority.slaight and Authority.eldridge. Does the Act itself
  impose the limit, or did a discretionary choice introduce it? -/
  requiredByAct : Guarantee → Prop
  declaration : Option Override := none

def Merits.file (m : Merits) := m.decision.facts.file

def Merits.Infringes (m : Merits) : Guarantee → Prop
  | .privacy => m.decision.record.SectionEight m.file.context
  | .speech =>
    match m.file.context with
    | .secrecy => (m.file.publication m.speech.effectOnProtectedValues).Limited
    | _ => m.speech.Limited
  | .fundamentalJustice => m.deprivation.SectionSeven
  | .fairTrial => ∃ p, m.file.proceeding = some p ∧ m.charge.SectionEleven p ∧
      m.charge.fairTrialDenied

def Merits.Violates (m : Merits) (r : Guarantee) : Prop :=
  m.Infringes r ∧ m.decision.record.Unsaved r m.file.context

def Merits.Shielded (m : Merits) (r : Guarantee) : Prop :=
  ∃ o, m.declaration = some o ∧ o.Effective m.file.measure r.section

/-- Section 52(1) grounds after any effective override. -/
def Merits.Inconsistent (m : Merits) : Prop :=
  ¬ m.division.Valid m.file.measure ∨ ∃ r, m.Violates r ∧ ¬ m.Shielded r

def Merits.Statutory (m : Merits) (g : Guarantee) : Prop :=
  m.file.measure.part = .one ∨ m.requiredByAct g

/-- Attribute each limit separately. Part 1 tests only the statute. -/
def Merits.DefectAt (m : Merits) : Locus → Prop
  | .statute => ¬ m.division.Valid m.file.measure ∨
      ∃ g, m.Violates g ∧ ¬ m.Shielded g ∧ m.Statutory g
  | .instrument => ∃ g, m.Violates g ∧ ¬ m.Shielded g ∧ ¬ m.Statutory g

theorem defect_location (m : Merits) :
    m.Inconsistent ↔ m.DefectAt .statute ∨ m.DefectAt .instrument := by
  constructor
  · rintro (bad | ⟨g, h, live⟩)
    · exact .inl (.inl bad)
    by_cases law : m.Statutory g
    · exact .inl (.inr ⟨g, h, live, law⟩)
    · exact .inr ⟨g, h, live, law⟩
  · rintro ((bad | ⟨g, h, live, _⟩) | ⟨g, h, live, _⟩)
    · exact .inl bad
    all_goals exact .inr ⟨g, h, live⟩

theorem federalism_survives (m : Merits) (h : ¬ m.division.Valid m.file.measure) :
    m.DefectAt .statute := .inl h

theorem override_expires (m : Merits) (o : Override) (present : m.declaration = some o)
    (h : 5 ≤ o.yearsElapsed) (r : Guarantee) : ¬ m.Shielded r := by
  simp [Merits.Shielded, present, Override.Effective, Nat.not_lt.mpr h]

/-- The retention or capability claim here challenges a duty as applied. Facial challenges
before implementation are outside this route. -/
def Merits.Applied (m : Merits) : Prop :=
  match m.file.context with
  | .retention r => m.decision.facts.compelledPreservation r
  | .capability => m.file.provider.Compelled m.file.timeline m.file.today
      .capability m.file.instrument
  | _ => True

/-- A constitutional remedy against an instrument must concern the existing
term tested on the merits. An unlawful term can still face statutory review. -/
def Merits.HasTarget (m : Merits) : Locus → Prop
  | .statute => True
  | .instrument => ∃ t, m.file.ExistingTarget t ∧
      match t with
      | .regulation r => r.duty.WithinAct
      | .order o => o.duty.WithinAct
      | .disclosure .. => True

def Merits.DeclarationWins (m : Merits) (l : Locus) : Prop :=
  m.file.CanBeHeard .declaration ∧ m.DefectAt l ∧ m.Applied ∧ m.HasTarget l

/-- Authority.englishMontreal, checked through the Court’s case in brief.
The court may acknowledge a statutory breach during an override. Its choice does
not enter DefectAt, NoForce or personal relief. -/
def Merits.DeclaresDespiteOverride (m : Merits) (g : Guarantee) (courtGrants : Prop) : Prop :=
  m.file.CanBeHeard .declaration ∧ m.Applied ∧ m.Violates g ∧ m.Shielded g ∧
    m.Statutory g ∧ courtGrants

/-- Authority.schachter and Authority.ontarioG. -/
inductive Relief where
  | strike | sever | readDown | readIn

structure RemedyFindings where
  /-- Court findings include precision, feasibility and legislative intent. -/
  severanceAppropriate : Prop
  narrowerScopeAppropriate : Prop
  extensionAppropriate : Prop
  governmentProvedCompellingInterest : Prop
  governmentProvedDuration : Nat → Prop
  courtGrantsSuspension : Prop

def RemedyFindings.Fits (f : RemedyFindings) : Relief → Prop
  | .strike => ¬ (f.severanceAppropriate ∨ f.narrowerScopeAppropriate ∨ f.extensionAppropriate)
  | .sever => f.severanceAppropriate
  | .readDown => f.narrowerScopeAppropriate
  | .readIn => f.extensionAppropriate

/-- Authority.ontarioG 111-114, 133 and 135. Only the inconsistent extent is
affected. Elapsed time runs from the declaration. -/
def RemedyFindings.NoForce (f : RemedyFindings) (m : Merits) (atFault : Locus)
    (form : Relief) (delay elapsed : Nat) : Prop :=
  m.file.timeline.Enacted m.file.today ∧ m.DefectAt atFault ∧ f.Fits form ∧
    (delay = 0 ∨ (f.governmentProvedCompellingInterest ∧
      f.governmentProvedDuration delay ∧ f.courtGrantsSuspension)) ∧ delay ≤ elapsed ∧
    m.HasTarget atFault

theorem no_unsupported_delay (f : RemedyFindings) (m : Merits) (l : Locus)
    (form : Relief) (delay elapsed : Nat) (h : f.NoForce m l form delay elapsed)
    (missing : ¬ f.governmentProvedCompellingInterest) : delay = 0 :=
  h.2.2.2.1.resolve_right (fun p => missing p.1)

theorem tailored_first (f : RemedyFindings) (m : Merits) (l : Locus) (delay elapsed : Nat)
    (fits : f.Fits .sever ∨ f.Fits .readDown ∨ f.Fits .readIn) :
    ¬ f.NoForce m l .strike delay elapsed := fun h => h.2.2.1 fits

structure PersonalClaim where
  merits : Merits
  right : Guarantee
  competentCourt : Prop
  /-- The claimant is the holder of the right at issue in this file. -/
  claimantHoldsRight : Prop
  appropriateAndJust : Prop
  /-- Authority.grant 71. Balance seriousness of conduct, impact on the accused
  and society's interest in adjudication on the merits. -/
  admissionBringsDisrepute : Prop

/-- Authority.edwards. Public interest standing alone does not qualify. -/
def PersonalClaim.PersonalBreach (p : PersonalClaim) : Prop :=
  p.merits.file.timeline.Enacted p.merits.file.today ∧ p.competentCourt ∧
    p.merits.file.claimant.directlyAffected ∧ p.claimantHoldsRight ∧
    p.merits.Violates p.right ∧ ¬ p.merits.Shielded p.right

def PersonalClaim.IndividualRelief (p : PersonalClaim) : Prop :=
  p.PersonalBreach ∧ p.appropriateAndJust

/-- Authority.wittwer and Authority.grant. Assess the connection to this breach. -/
def PersonalClaim.Exclude (p : PersonalClaim) : Prop :=
  p.PersonalBreach ∧ p.merits.file.CanBeHeard .criminalCase ∧
    (p.merits.file.evidence p.right).Connected ∧ p.admissionBringsDisrepute

theorem shield_blocks_personal (p : PersonalClaim) (h : p.merits.Shielded p.right) :
    ¬ p.IndividualRelief ∧ ¬ p.Exclude :=
  ⟨fun x => x.1.2.2.2.2.2 h, fun x => x.1.2.2.2.2.2 h⟩

theorem remote_evidence (p : PersonalClaim) (h : (p.merits.file.evidence p.right).remoteOrTenuous) :
    ¬ p.Exclude := fun x => x.2.2.1.2.2 h

end C22
