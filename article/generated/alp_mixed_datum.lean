structure Datum (n : ℕ) where
  L : LieLattice n
  w : Fin n → ℚ
  u : Submodule ℚ (Fin n → ℚ)
  deg : adjointMatrix L ℚ w * (adjointMatrix L ℚ w - 1) * (adjointMatrix L ℚ w - 2) = 0
  cen : ∀ x ∈ gradedPart L w ℚ 0, x ⬝ᵥ killingMatrix L ℚ *ᵥ w = 0 → ∀ s ∈ gradedPart L w ℚ 2, adjointMatrix L ℚ x *ᵥ s = 0
  low : (u : Set (Fin n → ℚ)) ⊆ gradedPart L w ℚ 2

variable (D : Datum n)

def Pure (J : Fin n → ℝ) : Prop :=
  J ∈ gradedPart D.L D.w ℝ 0 ∧
  (∀ x ∈ gradedPart D.L D.w ℝ 0, (adjointMatrix D.L ℝ J ^ 3) *ᵥ x = -(adjointMatrix D.L ℝ J *ᵥ x) ∧ (x ≠ 0 → x ⬝ᵥ killingMatrix D.L ℝ *ᵥ cast ℝ D.w = 0 →
    x ⬝ᵥ (killingMatrix D.L ℝ * (1 + (2 : ℝ) • adjointMatrix D.L ℝ J ^ 2)) *ᵥ x < 0)) ∧
  (∃ χ : Fin n → ℝ, ∀ v ∈ gradedPart D.L D.w ℝ 1, ((4 : ℝ) • adjointMatrix D.L ℝ J ^ 2) *ᵥ v = -v ∧
    (v ≠ 0 → 0 < χ ⬝ᵥ adjointMatrix D.L ℝ v *ᵥ adjointMatrix D.L ℝ J *ᵥ v)) ∧
  ∀ s ∈ gradedPart D.L D.w ℝ 2, adjointMatrix D.L ℝ J *ᵥ s = 0

def periodPoints : Set (Fin n → ℂ) :=
  {μ | ∃ J v s, Pure D J ∧ v ∈ gradedPart D.L D.w ℝ 1 ∧ s ∈ gradedPart D.L D.w ℂ 2 ∧
    μ = ((1 + adjointMatrix D.L ℂ s) * (1 + adjointMatrix D.L ℝ v + (2 : ℝ)⁻¹ • adjointMatrix D.L ℝ v ^ 2).map ofReal) *ᵥ
      fun i => -I * J i - D.w i / 2}

variable (μ₀ : Fin n → ℂ)
