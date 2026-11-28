import Mathlib.NumberTheory.Divisors
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Set.Finite.Basic

/-!
# Primitive practical numbers of the form two to a prime minus two

Source: https://oeis.org/A401476
Definition of primitivity: https://oeis.org/A267124
Credit: @BhaveshKSinha
-/

namespace OMA.S_oeis_a401476

open scoped BigOperators

def Practical (n : ℕ) : Prop :=
  0 < n ∧ ∀ k : ℕ, k ≤ n → ∃ s : Finset ℕ, s ⊆ n.divisors ∧ (∑ d ∈ s, d) = k

/-- Removing one copy of any repeated prime factor destroys practicality. -/
def PrimitivePractical (n : ℕ) : Prop :=
  Practical n ∧ ∀ p : ℕ, Nat.Prime p → p ^ 2 ∣ n → ¬ Practical (n / p)

theorem main :
    Set.Infinite {p : ℕ | Nat.Prime p ∧ PrimitivePractical (2 ^ p - 2)} := by
  sorry

end OMA.S_oeis_a401476
