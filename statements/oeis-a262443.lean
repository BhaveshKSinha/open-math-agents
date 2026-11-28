import Mathlib.NumberTheory.PrimeCounting

/-!
# Multiplicative coincidences among prime counts at squares

Source: https://oeis.org/A262443
Credit: @BhaveshKSinha
-/

namespace OMA.S_oeis_a262443

def countAtSquare (n : ℕ) : ℕ :=
  Nat.primeCounting (n ^ 2)

theorem main :
    Set.Infinite {m : ℕ | 0 < m ∧ ∃ j k : ℕ, 0 < j ∧ j < k ∧ k < m ∧
      countAtSquare m = countAtSquare j * countAtSquare k} ∧
    Set.Infinite {m : ℕ | 0 < m ∧ ¬ ∃ j k : ℕ, 0 < j ∧ j ≤ k ∧ k < m ∧
      countAtSquare m = countAtSquare j * countAtSquare k} := by
  sorry

end OMA.S_oeis_a262443
