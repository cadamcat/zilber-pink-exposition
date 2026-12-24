/-- A union of connected components, with its special subvarieties. -/
def Mixed (S : Type) [Variety S] (special : Set S → Prop) : Prop :=
  ∃ (A : AdelicPoints) (s : System A) (D : Datum) (K : Level A D) (ι : S → s.S D K),
    Immersion ι ∧ ZC (Set.range ι) ∧ ZO (Set.range ι) ∧
    ∀ Z, special Z ↔ s.Special D K (ι '' Z)

/-- The corresponding requirement over the algebraic numbers. -/
def CanonicalModel (S : Type) [Variety S] [Form S] (special : Set S → Prop) : Prop :=
  ∃ (A : AdelicPoints) (s : System A) (D : Datum) (C : Canonical s D)
      (K : Level A D) (ι : S → s.S D K),
    letI := C.form K
    Immersion ι ∧ AlgebraicMap ι ∧ ZC (Set.range ι) ∧ ZO (Set.range ι) ∧
    ∀ Z, special Z ↔ s.Special D K (ι '' Z)
