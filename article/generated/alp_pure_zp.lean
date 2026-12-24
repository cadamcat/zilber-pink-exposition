def WellDefined : Prop :=
  (∀ J ∈ hermitianDomain L J₀, Subvariety L J₀ Γ {J' | ∃ γ ∈ Γ, J' = arithmeticAction γ J}) ∧
  (∀ S, Special L J₀ Γ S → Subvariety L J₀ Γ S) ∧
  IsGreatest (chains L J₀ Γ (hermitianDomain L J₀)) (complexDimension L J₀) ∧
  ∀ W, Subvariety L J₀ Γ W → ∃ S, IsLeast {S | Special L J₀ Γ S ∧ W ⊆ S} S

def ZilberPink : Prop :=
  ∀ (n : ℕ) (L : LieLattice n) (J₀ : Fin n → ℝ) (Γ : Subgroup (GL (Fin n) ℤ)),
    J₀ ∈ periodPoints L → Arithmetic L J₀ Γ →
      WellDefined L J₀ Γ ∧ (∀ V, Subvariety L J₀ Γ V → {W | Optimal L J₀ Γ V W}.Finite) ∧ AtypFinite L J₀ Γ
