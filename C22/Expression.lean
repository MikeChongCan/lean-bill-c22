import C22.SectionEight

namespace C22

structure Expression where
  conveysMeaning : Prop
  methodAndPlaceProtected : Prop
  restrictivePurpose : Prop
  effectOnProtectedValues : Prop

/-- Authority.irwinToy, Authority.montreal and Authority.cbc2011. Negative freedom claims only. -/
def Expression.Limited (x : Expression) : Prop :=
  x.conveysMeaning ∧ x.methodAndPlaceProtected ∧
    (x.restrictivePurpose ∨ x.effectOnProtectedValues)

/-- A provider wants to publish the fact of an order in ordinary prose.
SAAIA 14 targets the content of this communication. -/
def Disclosure.publication (a : Disclosure) (effect : Prop) : Expression :=
  ⟨True, True, a.Barred, effect⟩

/-- Authority.oakes. The government bears the burden throughout section 1. -/
def Record.Unsaved (e : Record) (r : Guarantee) (c : Context) : Prop :=
  ¬ e.proved .government (.justification r) c

theorem disproportional_limit (d : Decision) (r : Guarantee) (c : Context)
    (h : ¬ d.evaluation.proportionate r c) : d.record.Unsaved r c :=
  fun p => h (d.law.oakes r c p).2.2

theorem secrecy_turns_on_section_one (d : Decision) (effect : Prop)
    (ban : d.facts.file.disclosure.Barred) :
    ((d.facts.file.disclosure.publication effect).Limited ∧ d.record.Unsaved .speech .secrecy) ↔
      ¬ d.record.proved .government (.justification .speech) .secrecy :=
  ⟨And.right, fun h => ⟨⟨trivial, trivial, .inl ban⟩, h⟩⟩

theorem conditional_permission_can_limit (day : Day) (effect : Prop) :
    let a : Disclosure := ⟨False, False, some ⟨day, .conditional False, True⟩⟩
    (a.publication effect).Limited := by
  simp [Disclosure.publication, Expression.Limited, Disclosure.Barred, Permission.Covers]

end C22
