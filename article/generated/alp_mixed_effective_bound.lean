def EffectiveBound : Prop := ∀ (n : ℕ) (D : Datum n) (μ₀ : Fin n → ℂ) (Γ : Subgroup (GL (Fin n) ℤ)) (s : ℕ),
  μ₀ ∈ MixedShimura.periodPoints D → Small D s → Index D μ₀ Γ s → OptimalBound D μ₀ Γ fun δ => ack 26 (δ + s + 1)
