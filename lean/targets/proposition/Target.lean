import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.Data.Set.Card

universe u

/-- Membership in the shortest-path interval of a connected graph. -/
def RegularKMedianGraph.Between {V : Type u} (G : SimpleGraph V) (a b z : V) : Prop :=
  G.dist a z + G.dist z b = G.dist a b

/-- A medico has a unique common interval vertex with every pair of vertices. -/
def RegularKMedianGraph.Medico {V : Type u} (G : SimpleGraph V) (μ : V) : Prop :=
  ∀ x y : V, ∃! z : V,
    RegularKMedianGraph.Between G μ x z ∧
    RegularKMedianGraph.Between G μ y z ∧
    RegularKMedianGraph.Between G x y z

/-- The r-cube on binary r-tuples, including the single vertex at r = 0. -/
def RegularKMedianGraph.cube (r : ℕ) : SimpleGraph (Fin r → Bool) where
  Adj a b := ∃! i : Fin r, a i ≠ b i
  symm := ⟨by
    intro a b h
    obtain ⟨i, hi, huniq⟩ := h
    exact ⟨i, Ne.symm hi, fun j hj => huniq j (Ne.symm hj)⟩⟩
  loopless := ⟨by
    rintro a ⟨i, hi, _⟩
    exact hi rfl⟩

/-- Yan, Xie, Huang and Xu, Problem 5.1. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type u) [Finite V] (G : SimpleGraph V) (r k : ℕ),
    G.Connected →
    1 ≤ k →
    k ≤ Nat.card V →
    (∀ v : V, (G.neighborSet v).ncard = r) →
    (∃ medicos : Fin k ↪ V, ∀ i : Fin k, RegularKMedianGraph.Medico G (medicos i)) →
    Nonempty (G ≃g RegularKMedianGraph.cube r)
