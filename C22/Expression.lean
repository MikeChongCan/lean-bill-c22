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
def Case.publication (a : Case) (effect : Prop) : Expression :=
  ⟨True, True, a.Barred, effect⟩

/-- Authority.oakes. The government bears the burden throughout section 1. -/
def Record.Unsaved (e : Record) (r : Guarantee) (c : Context) : Prop :=
  ¬ e.proved .government (.justification r) c

theorem disproportional_limit (d : Decision) (r : Guarantee) (c : Context)
    (h : ¬ d.evaluation.proportionate r c) : d.record.Unsaved r c :=
  fun p => h (d.law.oakes r c p).2.2

theorem secrecy_turns_on_section_one (d : Decision) (effect : Prop)
    (ban : d.facts.file.Barred) :
    ((d.facts.file.publication effect).Limited ∧ d.record.Unsaved .speech .secrecy) ↔
      ¬ d.record.proved .government (.justification .speech) .secrecy :=
  ⟨And.right, fun h => ⟨⟨trivial, trivial, .inl ban⟩, h⟩⟩

theorem conditional_permission_can_limit (k : Case) (o : MinisterialOrder) (effect : Prop)
    (present : k.provider.order = some o)
    (effective : k.timeline.PartTwoTiming o.made k.today (.effect o.forCommencement))
    (terms : k.disclosure =
      ⟨False, False, some ⟨k.today, .conditional False, True, False⟩⟩) :
    (k.publication effect).Limited := by
  refine ⟨trivial, trivial, .inl ⟨o, present, effective, ?_⟩⟩
  simp [terms, Permission.Covers]

end C22
