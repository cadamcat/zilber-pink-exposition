/-- Special subvarieties are closed and irreducible. Each irreducible set
has a least special subvariety containing it. -/
structure SpecialSpec : Prop where
  irr : ∀ W, special W → ZI W
  closed : ∀ W, special W → ZC W
  least : ∀ Z, ZI Z →
    IsLeast {W | special W ∧ zcl Z ⊆ W} (specialClosure special Z)

def amplitude (Z : Set S) : ℕ :=
  dimZ (specialClosure special Z)

def defect (Z : Set S) : ℕ :=
  amplitude special Z - dimZ Z

/-- A relatively closed irreducible subset of Y is optimal if every strictly
larger such subset has greater defect. The comparison uses integer differences. -/
structure Optimal (Y Z : Set S) : Prop where
  irr : ZI Z
  closed : zcl Z ∩ Y = Z
  lt (W : Set S) : ZI W → zcl W ∩ Y = W → Z ⊂ W →
    (amplitude special Z : ℤ) - dimZ Z < (amplitude special W : ℤ) - dimZ W
