import C22.Bill

/-!
# The Constitution: the tests that a court applies

Two kinds of things are kept apart:

* **Legal tests** are definitions. Each one names its source.
* **Findings** are what a court must decide on evidence and argument. They are fields of
  `Findings`. Lean never assumes them.
-/

namespace C22

/-- The *Charter* rights in this model. -/
inductive Right
  /-- Section 2(b): freedom of expression. -/
  | expression
  /-- Section 8: security against unreasonable search or seizure. -/
  | searchAndSeizure
  deriving DecidableEq, Repr

/-- The section 1 test from *R. v. Oakes*, [1986] 1 SCR 103. The government has the burden. -/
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
  /-- Section 8, first part: people have a reasonable expectation of privacy in the information. -/
  privacyExpectation : Measure → Prop
  /-- Section 8, second part: the measure is a search or seizure by the state. For forced storage by
  a private company, this is an open question. -/
  stateIntrusion : Measure → Prop
  /-- *Hunter v. Southam*, *Goodwin*: the law that authorizes the search is reasonable. -/
  lawReasonable : Measure → Prop
  /-- Section 2(b): the measure limits expression. -/
  limitsExpression : Measure → Prop
  /-- The section 1 result for each right and measure. -/
  oakes : Right → Measure → Oakes

/-- When a measure infringes a right, before section 1. -/
def Findings.Infringes (f : Findings) : Right → Measure → Prop
  | .searchAndSeizure, m => f.privacyExpectation m ∧ f.stateIntrusion m ∧ ¬ f.lawReasonable m
  | .expression, m => f.limitsExpression m

/-- A measure violates a right if it infringes the right and section 1 does not save it. -/
def Findings.Violates (f : Findings) (r : Right) (m : Measure) : Prop :=
  f.Infringes r m ∧ ¬ (f.oakes r m).Justified

/-- Section 52(1), *Constitution Act, 1982*: a law that is inconsistent with the Constitution has no
force or effect, to the extent of the inconsistency. This model checks each measure separately and
covers only the two rights above and the division of powers. -/
def Findings.Inconsistent (f : Findings) (m : Measure) : Prop :=
  ¬ f.withinFederalPowers m ∨ ∃ r, f.Violates r m

/-- *Hunter v. Southam*, [1984] 2 SCR 145: the default standard is approval in advance by a neutral
judge, on reasonable grounds to believe. -/
def Safeguards.MeetsHunterDefault (s : Safeguards) : Prop :=
  s.approval = .judge ∧ s.threshold = .reasonableBelief

/-- *Hunter*, *Collins*: a search without prior approval is presumed unreasonable, so the government
must justify it. The presumption can be rebutted. -/
def Safeguards.PresumedUnreasonable (s : Safeguards) : Prop :=
  s.approval = .noPriorApproval

/-- Points that this model treats as settled or conceded. Everything else stays open. -/
structure Findings.RespectsSettledLaw (f : Findings) : Prop where
  /-- *R. v. Spencer*, 2014 SCC 43: subscriber information that links a person to online activity
  attracts a reasonable expectation of privacy. -/
  spencer : f.privacyExpectation .subscriberOrder
  /-- *Spencer*: the police request for that information is a search. -/
  spencerSearch : f.stateIntrusion .subscriberOrder
  /-- The government's Charter Statement accepts that the secrecy rule engages section 2(b). -/
  secrecyEngagesExpression : f.limitsExpression .orderSecrecy

end C22
