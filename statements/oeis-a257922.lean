import Mathlib.NumberTheory.Divisors
import Mathlib.NumberTheory.PrimeCounting

/-!
# Prime and practical number sandwiches

Source: https://oeis.org/A257922
Credit: @BhaveshKSinha
-/

namespace OMA.S_oeis_a257922

open scoped BigOperators

def Practical (n : ℕ) : Prop :=
  0 < n ∧ ∀ k : ℕ, k ≤ n → ∃ s : Finset ℕ, s ⊆ n.divisors ∧ (∑ d ∈ s, d) = k

theorem main :
    Set.Infinite {n : ℕ |
      let p := Nat.nth Nat.Prime (n - 1)
      Practical n ∧ Nat.Prime (n - 1) ∧ Nat.Prime (n + 1) ∧
        Practical (p - 1) ∧ Practical (p + 1)} := by
  sorry

end OMA.S_oeis_a257922
