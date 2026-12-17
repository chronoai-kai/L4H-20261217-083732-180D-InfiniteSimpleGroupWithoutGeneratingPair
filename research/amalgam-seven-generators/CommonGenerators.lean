import Target

namespace AmalgamGeneratingBound

theorem bound_of_common_generators {G : Type*} [Group G] {A B : Subgroup G}
    (generates : A ⊔ B = ⊤) (S : Finset G) (a b : G)
    (left : A ≤ Subgroup.closure (insert a (S : Set G)))
    (right : B ≤ Subgroup.closure (insert b (S : Set G))) :
    ∃ T : Finset G, T.card ≤ S.card + 2 ∧ Subgroup.closure (T : Set G) = ⊤ := by
  classical
  let T : Finset G := insert a (insert b S)
  have leftIncl : insert a (S : Set G) ⊆ (T : Set G) := by
    simp only [T, Finset.coe_insert]
    exact Set.insert_subset_insert (Set.subset_insert b (S : Set G))
  have rightIncl : insert b (S : Set G) ⊆ (T : Set G) := by
    simp only [T, Finset.coe_insert]
    exact Set.subset_insert _ _
  refine ⟨T, ?_, ?_⟩
  · calc
      T.card ≤ (insert b S).card + 1 := Finset.card_insert_le a (insert b S)
      _ ≤ S.card + 1 + 1 := Nat.add_le_add_right (Finset.card_insert_le b S) 1
      _ = S.card + 2 := by omega
  · apply top_unique
    rw [← generates]
    exact sup_le (left.trans (Subgroup.closure_mono leftIncl))
      (right.trans (Subgroup.closure_mono rightIncl))

end AmalgamGeneratingBound

#print axioms AmalgamGeneratingBound.bound_of_common_generators
