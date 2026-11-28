import Mathlib.NumberTheory.Divisors
import Mathlib.Data.Set.Finite.Basic

/-!
# Pythagorean triples of practical numbers

Source: https://oeis.org/A294112
Credit: @BhaveshKSinha
-/

namespace OMA.S_oeis_a294112

open scoped BigOperators

def Practical (n : ℕ) : Prop :=
  0 < n ∧ ∀ k : ℕ, k ≤ n → ∃ s : Finset ℕ, s ⊆ n.divisors ∧ (∑ d ∈ s, d) = k

def PracticalTriple (g x y z : ℕ) : Prop :=
  Practical x ∧ Practical y ∧ Practical z ∧
    x ^ 2 + y ^ 2 = z ^ 2 ∧ Nat.gcd (Nat.gcd x y) z = g

theorem main :
    Set.Infinite {z : ℕ | ∃ x y : ℕ, PracticalTriple 4 x y z} ∧
    Set.Infinite {t : ℕ × ℕ × ℕ | PracticalTriple 6 t.1 t.2.1 t.2.2} := by
  sorry

end OMA.S_oeis_a294112
