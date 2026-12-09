import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Tactic.NormNum

/-- Gan–Tan–Huang Conjecture 1.7 on long paths in connected graphs. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] (G : SimpleGraph V) (d k : ℕ),
    let n := Fintype.card V
    let q : ℤ := ((k : ℤ) - 3) / 4
    0 < k → k ≤ d → d < n → G.Connected →
    (q : ℚ) * ((n : ℚ) - 1) / d
        + (1 - (q : ℚ) / d) * (((n : ℚ) - 1) * q / ((q : ℚ) + d * ((d : ℚ) - 1)))
        + 2 ≤ (Set.ncard {v | d ≤ (G.neighborSet v).ncard} : ℚ) →
    ∃ path : Fin (k + 1) → V, Function.Injective path ∧
      ∀ i : Fin k, G.Adj (path i.castSucc) (path i.succ)
