import C22.SectionEight

namespace C22

structure Expression where
  conveysMeaning : Prop
  methodAndPlaceProtected : Prop
  restrictivePurpose : Prop
  effectOnProtectedValues : Prop

/-- Authority.irwinToy. Negative freedom claims only. -/
def Expression.Limited (x : Expression) : Prop :=
  x.conveysMeaning ∧ x.methodAndPlaceProtected ∧
    (x.restrictivePurpose ∨ x.effectOnProtectedValues)

/-- A provider wants to publish the fact of an order in ordinary prose.
SAAIA 14 targets the content of this communication. -/
def Disclosure.publication (a : Disclosure) : Expression :=
  ⟨True, True, a.Barred, False⟩

/-- Authority.oakes. The government bears the burden throughout section 1. -/
def Record.Unsaved (e : Record) (r : Guarantee) (c : Context) : Prop :=
  ¬ e.proved .government (.justification r) c

theorem disproportional_limit (d : Decision) (r : Guarantee) (c : Context)
    (h : ¬ d.evaluation.proportionate r c) : d.record.Unsaved r c :=
  fun p => h (d.law.oakes r c p).2.2

theorem secrecy_turns_on_section_one (d : Decision) (a : Disclosure)
    (ban : a.Barred) :
    (a.publication.Limited ∧ d.record.Unsaved .speech (.secrecy a)) ↔
      ¬ d.record.proved .government (.justification .speech) (.secrecy a) :=
  ⟨And.right, fun h => ⟨⟨trivial, trivial, .inl ban⟩, h⟩⟩

theorem authorization_lifts_ban (a : Disclosure) (h : a.authorized) :
    ¬ a.publication.Limited := by
  rintro ⟨_, _, ban | impossible⟩
  · exact ban (.inr (.inr h))
  · exact impossible

end C22
