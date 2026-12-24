/-- Compatibility of the algebraic models under Hecke translations and maps of data. -/
structure System (A : AdelicPoints) where
  S (D : Datum) (K : Level A D) : Space A D K
  hecke (D : Datum) (K L : Level A D) (r : A.group D.P)
    (h : ∀ k ∈ K.val, r⁻¹ * k * r ∈ L.val) :
    S D K → S D L
  morph_hecke (D : Datum) (K L : Level A D) (r : A.group D.P)
    (h : ∀ k ∈ K.val, r⁻¹ * k * r ∈ L.val) :
    Morphism (hecke D K L r h)
  hecke_proj (D : Datum) (K L : Level A D) (r : A.group D.P)
    (h : ∀ k ∈ K.val, r⁻¹ * k * r ∈ L.val) (a x) :
    hecke D K L r h ((S D K).proj a x) = (S D L).proj (a*r) x
  map {D E : Datum} (f : D.Hom E) (K : Level A D) (L : Level A E)
    (h : ∀ k ∈ K.val, A.map f.φ k ∈ L.val) :
    S D K → S E L
  morph_map {D E : Datum} (f : D.Hom E) (K : Level A D) (L : Level A E)
    (h : ∀ k ∈ K.val, A.map f.φ k ∈ L.val) : Morphism (map f K L h)
  map_proj {D E : Datum} (f : D.Hom E) (K : Level A D) (L : Level A E)
    (h : ∀ k ∈ K.val, A.map f.φ k ∈ L.val) (a x) :
    map f K L h ((S D K).proj a x) = (S E L).proj (A.map f.φ a) (f.map x)
