import Mathlib.GroupTheory.FinitelyPresentedGroup
import Mathlib.GroupTheory.SpecificGroups.Cyclic

def wishpool_target_prop : Prop :=
  ∃ (G : Type) (_ : Group G), Infinite G ∧ IsSimpleGroup G ∧
    Group.IsFinitelyPresented G ∧
    ∀ x y : G, Subgroup.closure ({x, y} : Set G) ≠ ⊤