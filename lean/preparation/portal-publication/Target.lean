import Mathlib

-- An edge is a two-element vertex set, and a triangle is a three-element vertex set.
-- With steps remaining, average over the next triangle unless the graph is triangle-free.
private noncomputable def triangleRemovalAverage {n : ℕ} (payoff : ℕ → ℝ) :
    ℕ → Finset (Finset (Fin n)) → ℝ
  | 0, edges => payoff edges.card
  | .succ steps, edges =>
      let triangles := (Finset.powersetCard 3 (Finset.univ : Finset (Fin n))).filter
        (fun triangle => Finset.powersetCard 2 triangle ⊆ edges)
      if triangles.card = 0 then
        payoff edges.card
      else
        triangles.sum (fun triangle =>
          (1 / (triangles.card : ℝ)) *
            triangleRemovalAverage payoff steps (edges \ Finset.powersetCard 2 triangle))

private noncomputable def terminalAverage (n : ℕ) (payoff : ℕ → ℝ) : ℝ :=
  let complete := Finset.powersetCard 2 (Finset.univ : Finset (Fin n))
  -- Each move removes three edges, so the graph is triangle-free when the budget runs out.
  triangleRemovalAverage payoff (complete.card / 3) complete

private noncomputable def edgeScale (n : ℕ) : ℝ :=
  Real.rpow (n : ℝ) (3 / 2 : ℝ)

def wishpool_target_prop : Prop := by
  classical
  exact ∃ C : ℝ, 0 < C ∧
    Filter.Tendsto
      (fun n : ℕ =>
        terminalAverage n (fun remaining => if (remaining : ℝ) ≤ C * edgeScale n then 1 else 0))
      Filter.atTop (nhds (1 : ℝ))
