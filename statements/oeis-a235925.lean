import Mathlib.NumberTheory.PrimeCounting

/-!
# Prime chains under the prime-index map

Source: https://oeis.org/A235925
Credit: @BhaveshKSinha
-/

namespace OMA.S_oeis_a235925

/-- The source indexes primes from 1, while `Nat.nth` starts at 0. -/
noncomputable def nextPrimeIndex (p : ℕ) : ℕ :=
  Nat.nth Nat.Prime (p - 1) - p + 1

theorem main :
    ∀ m : ℕ, 1 < m →
      Set.Infinite {p : Fin m → ℕ |
        StrictMono p ∧ (∀ i, Nat.Prime (p i)) ∧
        ∀ (i : ℕ) (hi : i + 1 < m),
          p ⟨i + 1, hi⟩ = nextPrimeIndex (p ⟨i, Nat.lt_trans (Nat.lt_succ_self i) hi⟩)} := by
  sorry

end OMA.S_oeis_a235925
