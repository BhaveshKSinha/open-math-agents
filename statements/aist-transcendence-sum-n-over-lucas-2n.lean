import Mathlib.RingTheory.Algebraic.Defs
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Transcendence of a weighted even-index Lucas reciprocal sum

Source: https://hexagonmath.org/2611.00639v1
Credit: @BhaveshKSinha
-/

namespace OMA.S_aist_transcendence_sum_n_over_lucas_2n

/-- The Lucas numbers with initial terms 2 and 1. -/
def lucas : ℕ → ℕ
  | 0 => 2
  | 1 => 1
  | n + 2 => lucas (n + 1) + lucas n

/-- The index `n + 1` makes the first term `1 / L₂`. -/
theorem main :
    Transcendental ℚ (∑' n : ℕ, ((n + 1 : ℕ) : ℝ) / (lucas (2 * (n + 1)) : ℝ)) := by
  sorry

end OMA.S_aist_transcendence_sum_n_over_lucas_2n
