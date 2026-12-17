import Mathlib

open Finset SimpleGraph
open scoped BigOperators

/-- Vertex deletion is the induced graph on the complement of the removed set. -/
abbrev randicApexDelete {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) (removed : Finset V) :=
  G.induce (↑(removedᶜ) : Set V)

/-- The source paper's deletion-minimality condition. -/
def isRandicKApexTree {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) (k : ℕ) : Prop :=
  (∃ S : Finset V, S.card = k ∧ (randicApexDelete G S).IsTree) ∧
    ∀ S : Finset V, S.card < k → ¬ (randicApexDelete G S).IsTree

/-- Each unordered edge contributes the reciprocal square root of the product
of its endpoint degrees. -/
noncomputable def randicApexEdgeWeight {V : Type*} [Fintype V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : Sym2 V → ℝ :=
  Sym2.lift ⟨fun u v => 1 / Real.sqrt ((G.degree u : ℝ) * G.degree v),
    fun u v => by dsimp only; rw [mul_comm]⟩

noncomputable def randicApexIndex {V : Type*} [Fintype V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : ℝ :=
  ∑ e ∈ G.edgeFinset, randicApexEdgeWeight G e

noncomputable def randicApexBound (n : ℕ) : ℝ :=
  (n : ℝ) / 2 - (5 - 2 * Real.sqrt 6) / 6

/-- The equality profile in the paper, within the domain of connected
`k`-apex trees of the specified order. -/
def randicApexEqualityProfile {V : Type*} [Fintype V] (G : SimpleGraph V) [DecidableRel G.Adj] : Prop :=
  (∀ v, G.degree v = 2 ∨ G.degree v = 3) ∧
    letI : DecidablePred (fun e : Sym2 V =>
      Sym2.lift ⟨fun u v => G.degree u ≠ G.degree v,
        fun _ _ => propext ne_comm⟩ e) := Classical.decPred _
    (G.edgeFinset.filter (Sym2.lift ⟨fun u v => G.degree u ≠ G.degree v,
      fun _ _ => propext ne_comm⟩)).card = 2

/-- The bound and equality characterization as stated in Conjecture 1. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
    (k : ℕ), 2 ≤ k → 4 * k - 1 ≤ Fintype.card V →
    G.Connected → isRandicKApexTree G k →
    randicApexIndex G ≤ randicApexBound (Fintype.card V) ∧
      (randicApexIndex G = randicApexBound (Fintype.card V) ↔ randicApexEqualityProfile G)
