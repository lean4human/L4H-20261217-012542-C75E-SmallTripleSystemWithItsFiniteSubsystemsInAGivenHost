import Mathlib

universe u v

/-- A simple three-uniform hypergraph with a specified vertex type. -/
structure E593TripleSystem (V : Type u) where
  edges : Set (Set V)
  edge_size : ∀ e ∈ edges, e.ncard = 3

/-- A proper coloring has no monochromatic triple. -/
def E593Colorable {V : Type u} (H : E593TripleSystem V) (C : Type v) : Prop :=
  ∃ color : V → C, ∀ e ∈ H.edges, ¬ ∃ c : C, ∀ x ∈ e, color x = c

/-- Containment by an injective map preserving each triple. -/
def E593Contains {W : Type v} {V : Type u}
    (F : E593TripleSystem W) (H : E593TripleSystem V) : Prop :=
  ∃ f : W ↪ V, ∀ e ∈ F.edges, Set.image (fun w => f w) e ∈ H.edges

def wishpool_target_prop : Prop :=
  ∀ (V : Type u) (H : E593TripleSystem V), ¬ E593Colorable H ℕ →
    ∃ (U : Type u) (H₀ : E593TripleSystem U),
      Cardinal.mk U = (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ Cardinal.aleph0) ∧
      ¬ E593Colorable H₀ ℕ ∧
      ∀ (W : Type) [Finite W] (F : E593TripleSystem W),
        E593Contains F H₀ → E593Contains F H
