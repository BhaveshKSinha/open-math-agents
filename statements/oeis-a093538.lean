import Mathlib.NumberTheory.PrimeCounting

/-!
# Prime counts in short intervals after powers of ten

Source: https://oeis.org/A093538
Credit: @BhaveshKSinha
-/

namespace OMA.S_oeis_a093538

/-- Count the primes from `10^n` to `10^n + 100`. -/
def countPrimes (n : ℕ) : ℕ :=
  Nat.primeCounting (10 ^ n + 100) - Nat.primeCounting' (10 ^ n)

theorem main :
    Set.Infinite {n : ℕ | countPrimes n = 1} ∧
    Set.Finite {n : ℕ | 2 ≤ countPrimes n} := by
  sorry

end OMA.S_oeis_a093538
