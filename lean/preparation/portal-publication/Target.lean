import Mathlib

universe u v

/-- A simple 3-uniform hypergraph on the entire vertex type. -/
structure E1177TripleSystem (V : Type u) where
  edges : Set (Set V)
  edge_size : ∀ e ∈ edges, e.ncard = 3

/-- Containment by an injective vertex map that sends edges to edges. -/
def E1177Contains {W : Type v} {V : Type u}
    (S : E1177TripleSystem W) (H : E1177TripleSystem V) : Prop :=
  ∃ f : W ↪ V, ∀ e ∈ S.edges, Set.image (fun w => f w) e ∈ H.edges

/-- Weak vertex coloring, forbidding monochromatic edges. -/
def E1177Colorable {V : Type u} (H : E1177TripleSystem V) (C : Type v) : Prop :=
  ∃ color : V → C, ∀ e ∈ H.edges, ¬ ∃ c : C, ∀ x ∈ e, color x = c

/-- The indicated cardinal is achieved and is a lower bound for every palette. -/
def E1177HasChromaticCardinal {V : Type u}
    (H : E1177TripleSystem V) (κ : Cardinal.{u}) : Prop :=
  (∃ C : Type u, Cardinal.mk C = κ ∧ E1177Colorable H C) ∧
    ∀ C : Type u, E1177Colorable H C → κ ≤ Cardinal.mk C

/-- Va99, item 7.94(c), printed page 14. -/
def wishpool_target_prop : Prop :=
  ∀ (W : Type) [Finite W] (S : E1177TripleSystem W) (κ λ : Cardinal.{u}),
    Cardinal.aleph0 < κ → Cardinal.aleph0 < λ →
    (∃ (V : Type u) (H : E1177TripleSystem V),
      E1177HasChromaticCardinal H κ ∧ ¬ E1177Contains S H) →
    ∃ (V : Type u) (H : E1177TripleSystem V),
      E1177HasChromaticCardinal H λ ∧ ¬ E1177Contains S H
