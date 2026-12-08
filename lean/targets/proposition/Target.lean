import Mathlib.Combinatorics.SimpleGraph.Coloring.Vertex
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected

/-- The common sizes of the inclusion-maximal induced colorable vertex sets,
indexed by every positive number of colors. -/
def BoyerFirstGap.HasWellHuedSequence {V : Type} (G : SimpleGraph V)
    (a : ℕ → ℕ) : Prop :=
  ∀ k : ℕ, 1 ≤ k →
    (∃ S : Finset V, Maximal (fun T : Finset V => (G.induce (T : Set V)).Colorable k) S) ∧
    ∀ S : Finset V,
      Maximal (fun T : Finset V => (G.induce (T : Set V)).Colorable k) S →
        S.card = a k

def wishpool_target_prop : Prop :=
  ∀ a₁ j : ℕ, 4 ≤ j → j ≤ a₁ - 2 →
    ∃ (V : Type) (_ : Fintype V) (G : SimpleGraph V) (a : ℕ → ℕ),
      G.Connected ∧ a 1 = a₁ ∧ a 2 = a₁ + j ∧ BoyerFirstGap.HasWellHuedSequence G a
