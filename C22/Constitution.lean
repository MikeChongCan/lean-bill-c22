import C22.Bill

/-!
# The Constitution: the tests that a court applies

Three kinds of things are kept apart:

* **Legal tests** are definitions. Each one names its source.
* **Findings** are what a court must decide on evidence and argument. They are fields of
  `Findings`. Lean never assumes them.
* **Premises** are the few legal points that this model takes as given.

The model covers challenges to the law itself. It does not cover a claim that officials used a
valid law badly, or that one regulation or order is unreasonable.
-/

namespace C22

/-- The *Charter* rights in this model. -/
inductive Right
  /-- Section 2(b): freedom of expression. -/
  | expression
  /-- Section 8: security against unreasonable search or seizure. -/
  | searchAndSeizure
  deriving DecidableEq, Repr

/-- The section 1 test from *R. v. Oakes*, [1986] 1 SCR 103. -/
structure Oakes where
  prescribedByLaw : Prop
  pressingObjective : Prop
  rationalConnection : Prop
  minimalImpairment : Prop
  proportionateEffects : Prop

/-- A limit on a right is justified only if every step succeeds. -/
def Oakes.Justified (o : Oakes) : Prop :=
  o.prescribedByLaw ∧ o.pressingObjective ∧ o.rationalConnection ∧
    o.minimalImpairment ∧ o.proportionateEffects

/-- The questions that a court must answer. -/
structure Findings where
  /-- Division of powers: the measure is within Parliament's powers, for example criminal law,
  *Constitution Act, 1867*, s. 91(27). -/
  withinFederalPowers : Measure → Prop
  /-- Section 8: people have a reasonable expectation of privacy in the information. -/
  privacyExpectation : Measure → Prop
  /-- Section 8: the measure is a search or seizure by the state. For forced storage by a private
  company, this is an open question. -/
  stateIntrusion : Measure → Prop
  /-- *Collins*, first part: a law authorizes the search. -/
  authorizedByLaw : Measure → Prop
  /-- *Collins*, second part, and *Goodwin*: that law is reasonable. -/
  lawReasonable : Measure → Prop
  /-- Section 2(b): the measure limits expression. -/
  limitsExpression : Measure → Prop
  /-- The section 1 result for each right and measure. -/
  oakes : Right → Measure → Oakes

/-- When a measure infringes a right, before section 1. The third part of *Collins*, the way that a
search is carried out, is about one search and not about the law, so it is not here. -/
def Findings.Infringes (f : Findings) : Right → Measure → Prop
  | .searchAndSeizure, m =>
      f.privacyExpectation m ∧ f.stateIntrusion m ∧ ¬ (f.authorizedByLaw m ∧ f.lawReasonable m)
  | .expression, m => f.limitsExpression m

/-- A measure violates a right if it infringes the right and section 1 does not save it. -/
def Findings.Violates (f : Findings) (r : Right) (m : Measure) : Prop :=
  f.Infringes r m ∧ ¬ (f.oakes r m).Justified

/-- Section 52(1), *Constitution Act, 1982*: a law that is inconsistent with the Constitution has no
force or effect, to the extent of the inconsistency. This covers only the two rights above and the
division of powers. Whether a court would sever one measure from the rest is not modelled. -/
def Findings.Inconsistent (f : Findings) (m : Measure) : Prop :=
  ¬ f.withinFederalPowers m ∨ ∃ r, f.Violates r m

/-! ## Who must prove what -/

inductive Party
  | challenger
  | government
  deriving DecidableEq, Repr

/-- The issues in a section 8 challenge. -/
inductive Issue
  | privacyExpectation
  | stateIntrusion
  | reasonableness
  | sectionOne
  deriving DecidableEq, Repr

/-- Who has the burden of proof. A search without prior approval is presumed unreasonable, so the
government must show that it is reasonable (*Hunter v. Southam*, [1984] 2 SCR 145; *Collins*,
[1987] 1 SCR 265). The government always has the burden under section 1 (*Oakes*). -/
def Safeguards.burden (s : Safeguards) : Issue → Party
  | .privacyExpectation | .stateIntrusion => .challenger
  | .reasonableness => if s.approval = .noPriorApproval then .government else .challenger
  | .sectionOne => .government

/-! ## Premises -/

/-- The legal points that this model takes as given. Everything else stays open. -/
structure Findings.Premises (f : Findings) : Prop where
  /-- *R. v. Spencer*, 2014 SCC 43: people expect privacy in subscriber information that links them
  to online activity, and a police request for it is a search. -/
  spencer : ∀ m, m = .subscriberOrder ∨ m = .urgentSeizure →
    f.privacyExpectation m ∧ f.stateIntrusion m
  /-- A measure that does not take or store personal information is not itself a search. -/
  searchNeedsInformation : ∀ m, f.stateIntrusion m → m.safeguards ≠ none
  /-- A rule against disclosure limits expression. The government's Charter Statement says that
  SAAIA 14 engages section 2(b). -/
  secrecyLimitsExpression : f.limitsExpression .orderSecrecy
  /-- Criminal procedure is federal: *Constitution Act, 1867*, s. 91(27). -/
  criminalProcedure : ∀ m, m = .confirmationDemand ∨ m = .subscriberOrder ∨ m = .urgentSeizure →
    f.withinFederalPowers m

end C22
