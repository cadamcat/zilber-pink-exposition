def EffectiveBound : Prop := ∀ (n : ℕ) (L : LieLattice n) (J₀ : Fin n → ℝ) (Γ : Subgroup (GL (Fin n) ℤ)) (s : ℕ),
  J₀ ∈ periodPoints L → Small L s → Index L J₀ Γ s → OptimalBound L J₀ Γ fun δ => ack 22 (δ + s + 1)
