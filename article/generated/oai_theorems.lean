/-- Theorem 1.1. At each fixed immersion, bound the total degree of all optima. -/
theorem computable_degree_bound (S : Type) [Variety S] (special : Set S → Prop)
    (h : Mixed S special) :
    SpecialSpec special ∧
      ∀ {n : ℕ} (j : S → CP (Fin n)), ProjectiveImmersion j →
        ∃ F : ℕ → ℕ, Computable F ∧
          ∀ (d : ℕ) (Y : Set S), ZI Y → ZLC Y → degree (j '' Y) ≤ d →
            ∃ opt : Finset (Set S),
              (∀ Z, Z ∈ opt ↔ Optimal special Y Z) ∧
              ∑ Z ∈ opt, degree (j '' Z) ≤ F d := by
  sorry

/-- Theorem 1.2. List all optima, defects and special closures without repetition. -/
theorem computable_optimal_listing (S : Type) [Variety S] [Form S] [ConnectedSpace S]
    (special : Set S → Prop) (h : CanonicalModel S special) :
    SpecialSpec special ∧
      ∀ {n : ℕ} (j : S → CP (Fin n)), ProjectiveImmersion j → OverAlgebraicNumbers j →
        ∃ f : FormulaCode → ListCode, Computable f ∧
          ∀ p : FormulaCode,
            let X := j ⁻¹' decode n p
            let output := decodeList n (f p)
            ZLC X → output.Nodup ∧
              ∀ t, t ∈ output ↔
                ∃ Z, Optimal special X Z ∧
                  t = (j '' Z, defect special Z, j '' (specialClosure special Z)) := by
  sorry
