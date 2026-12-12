import Mathlib

def wishpool_target_prop : Prop :=
  ∀ x : ℝ, 1 ≤ x →
    Finset.sum (Finset.Icc (1 : ℕ) (Nat.floor x))
      (fun n => (-1 : ℝ) ^ ((n : ℤ) - (ArithmeticFunction.cardFactors n : ℤ))) <
      ((23 : ℝ) / 10) * Real.sqrt x
