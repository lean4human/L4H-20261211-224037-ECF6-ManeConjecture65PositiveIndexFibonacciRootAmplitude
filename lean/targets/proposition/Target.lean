import Mathlib

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 2 ≤ k → Even k →
    ∀ F : ℕ → Polynomial ℂ,
      F 0 = 0 →
      F 1 = 1 →
      (∀ n : ℕ, 2 ≤ n →
        F n = Finset.sum (Finset.range (min k n)) (fun j =>
          (Polynomial.X : Polynomial ℂ) ^ (k - (j + 1)) * F (n - (j + 1)))) →
      let amplitude : ℕ → ℝ := fun n =>
        sSup {r : ℝ | r = 0 ∨
          ((F n) ≠ 0 ∧ ∃ x : ℂ, x ≠ 0 ∧ (F n).eval x = 0 ∧ r = ‖x‖ ^ k)}
      let equation : ℝ → Prop := fun z =>
        z / (z - 1) ^ (k + 1) = (k : ℝ) ^ k / ((k : ℝ) + 1) ^ (k + 1)
      ∃ z : ℝ, 1 < z ∧ equation z ∧
        (∀ w : ℝ, 1 < w → equation w → w = z) ∧
        ∀ ε : ℝ, 0 < ε →
          (∃ N : ℕ, ∀ n : ℕ, N ≤ n → amplitude (n + 1) < z + ε) ∧
          (∀ N : ℕ, ∃ n : ℕ, N ≤ n ∧ z - ε < amplitude (n + 1))
