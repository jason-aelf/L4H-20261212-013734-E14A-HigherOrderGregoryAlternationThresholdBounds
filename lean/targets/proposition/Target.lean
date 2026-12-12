import Mathlib

def wishpool_target_prop : Prop :=
  let normalizedLog : PowerSeries ℚ :=
    PowerSeries.mk fun n : ℕ => (-1 : ℚ) ^ n / ((n : ℚ) + 1)
  let gregory (order n : ℕ) : ℚ :=
    PowerSeries.coeff n (normalizedLog⁻¹ ^ order)
  ∀ order : ℕ, 5 ≤ order →
    ∃ start : ℕ,
      IsLeast {k : ℕ | 0 < k ∧
        ∀ n : ℕ, k ≤ n → 0 < (-1 : ℚ) ^ (n - 1) * gregory order n} start ∧
      (47 / 100 : ℚ) * (3 : ℚ) ^ order < (start : ℚ) ∧
      (start : ℚ) < (477 / 1000 : ℚ) * (3 : ℚ) ^ order
