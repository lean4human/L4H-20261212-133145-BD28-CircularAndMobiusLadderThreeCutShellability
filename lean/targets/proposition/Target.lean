import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (hn : 5 ≤ n) (twisted : Bool),
    letI : NeZero n := ⟨by omega⟩
    let Vertex := Fin n × Bool
    let nextColumn (i : Fin n) : Fin n := i + 1
    let seamRow (i : Fin n) (row : Bool) : Bool :=
      if i.val + 1 = n ∧ twisted = true then !row else row
    let ladder : SimpleGraph Vertex :=
      { Adj := fun u v =>
          (v.1 = u.1 ∧ v.2 = !u.2) ∨
          (v.1 = nextColumn u.1 ∧ v.2 = seamRow u.1 u.2) ∨
          (u.1 = nextColumn v.1 ∧ u.2 = seamRow v.1 v.2)
        symm := ⟨by
          intro u v h
          rcases h with ⟨hcol, hrow⟩ | h | h
          · exact Or.inl ⟨hcol.symm, by simp [hrow]⟩
          · exact Or.inr (Or.inr h)
          · exact Or.inr (Or.inl h)⟩
        loopless := ⟨by
          have next_ne (i : Fin n) : nextColumn i ≠ i := by
            have hn' : 1 < n := by omega
            have hval : (nextColumn i).val = (i.val + 1) % n := by
              simp [nextColumn, Fin.val_add, Nat.mod_eq_of_lt hn']
            have hi := i.isLt
            intro h
            rw [h] at hval
            by_cases hlt : i.val + 1 < n
            · rw [Nat.mod_eq_of_lt hlt] at hval
              omega
            · have hwrap : i.val + 1 = n := by omega
              rw [hwrap, Nat.mod_self] at hval
              omega
          intro u h
          rcases h with ⟨_, hrow⟩ | ⟨hcol, _⟩ | ⟨hcol, _⟩
          · cases u.2 <;> simp at hrow
          · exact next_ne u.1 hcol.symm
          · exact next_ne u.1 hcol.symm⟩ }
    let faces : Set (Finset Vertex) :=
      {F | F.Nonempty ∧ ∃ T : Finset Vertex,
        T.card = 3 ∧ ¬ (ladder.induce (↑T : Set Vertex)).Connected ∧ F ⊆ Tᶜ}
    ∃ (length : ℕ) (facets : Fin length ≃ {F : Finset Vertex // Maximal (· ∈ faces) F}),
      0 < length ∧ (∀ i, (facets i).val.card = 2 * n - 3) ∧
        ∀ ⦃i j : Fin length⦄, i < j →
          ∃ l < j, ∃ w ∈ (facets j).val \ (facets i).val,
            (facets j).val \ (facets l).val = {w}
