import Mathlib

/-- The five vertices of each copy of the subdivided complete graph are ordered
as in Definition 4.14. Vertex 10 is the new vertex joining the two copies. -/
def fokamBEdges : List (Fin 11 × Fin 11) :=
  [(0, 1), (0, 2), (0, 3), (1, 2), (1, 3), (2, 4), (3, 4),
   (5, 6), (5, 7), (5, 8), (6, 7), (6, 8), (7, 9), (8, 9),
   (4, 10), (9, 10)]

def fokamBAdj (u v : Fin 11) : Prop :=
  (u, v) ∈ fokamBEdges ∨ (v, u) ∈ fokamBEdges

def wishpool_target_prop : Prop :=
  ∀ (Γ : Type) [AddCommGroup Γ] [Fintype Γ],
    16 ≤ Fintype.card Γ →
    Fintype.card Γ < 20 →
    ¬ ∃ (S : Set Γ) (label : Fin 11 → Γ),
      0 ∉ S ∧
      (∀ s : Γ, s ∈ S ↔ -s ∈ S) ∧
      Function.Injective label ∧
      ∀ u v : Fin 11, u ≠ v → (fokamBAdj u v ↔ label u - label v ∈ S)
