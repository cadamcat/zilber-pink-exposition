def OrbitEquivalent (μ μ' : Fin n → ℂ) : Prop := ∃ γ ∈ Γ, ∃ s ∈ OptimalSubvarieties.spanOver ℂ (D.u : Set (Fin n → ℚ)),
  μ' = (γ.1.map (Int.cast : ℤ → ℂ) * (1 + adjointMatrix D.L ℂ s)) *ᵥ μ

def domain (U : Submodule ℚ (Fin n → ℚ)) : Set (Fin n → ℂ) :=
  {μ ∈ hermitianDomain D μ₀ | μ ∈ OptimalSubvarieties.spanOver ℂ (U : Set (Fin n → ℚ))}

def Special (S : Set (Fin n → ℂ)) : Prop :=
  ∃ U : Submodule ℚ (Fin n → ℚ), (∀ x ∈ U, ∀ y ∈ U, adjointMatrix D.L ℚ x *ᵥ y ∈ U) ∧ D.u ≤ U ∧
    (domain D μ₀ U).Nonempty ∧ S = OptimalSubvarieties.hull (OrbitEquivalent D Γ) (domain D μ₀ U)

def ZilberPink : Prop :=
  ∀ (n : ℕ) (D : Datum n) (μ₀ : Fin n → ℂ) (Γ : Subgroup (GL (Fin n) ℤ)), μ₀ ∈ periodPoints D → Arithmetic D μ₀ Γ →
    OptimalSubvarieties.ZilberPinkHolds (hermitianDomain D μ₀) (forms D μ₀ Γ) (Special D μ₀ Γ) (OrbitEquivalent D Γ) (complexDimension D μ₀ - Module.finrank ℚ D.u)
