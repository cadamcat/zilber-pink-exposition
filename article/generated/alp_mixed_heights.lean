def Heights : Prop := ∀ (n : ℕ) (D : Datum n) (μ₀ : Fin n → ℂ) (N s : ℕ), μ₀ ∈ MixedShimura.periodPoints D → Small D s → 0 < N → N ≤ s →
  ∃ (Λ : Subgroup (GL (Fin n) ℤ)) (κ : Type) (_ : Fintype κ) (θ : (Fin n → ℂ) → κ → ℂ), Index D μ₀ Λ (ackermannBound s) ∧
    (∀ γ ∈ Λ, ∀ i j, (N : ℤ) ∣ (γ.1 - 1) i j) ∧ Model D μ₀ Λ θ (ackermannBound s) ∧
      Eqns D μ₀ Λ θ (fun ω => ackermannBound (ω + s)) ∧ HeightsAtMost D μ₀ Λ θ fun b => ackermannBound (b + s)
