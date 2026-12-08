import Mathlib

open scoped BigOperators

/-- All proper divisors except one sum to the number. -/
def q42NearPerfect (n : ℕ) : Prop :=
  0 < n ∧ ∃ k ∈ n.properDivisors, ∑ d ∈ n.properDivisors.erase k, d = n

/-- Strong pseudoperfection with the two divisor sums of McCormack and Zelinsky. -/
def q42StronglyPseudoperfect (n : ℕ) : Prop :=
  0 < n ∧
    (∃ S₀ : Finset ℕ, S₀ ⊆ n.properDivisors ∧ ∑ d ∈ S₀, d = n) ∧
    ∃ S₁ : Finset ℕ, S₁ ⊆ n.divisors ∧
      (∀ d ∈ n.divisors, d ∈ S₁ ↔ n / d ∈ S₁) ∧ ∑ d ∈ S₁, d = 2 * n

/-- McCormack and Zelinsky, arXiv:2312.11661v4, Question 42. -/
def wishpool_target_prop : Prop :=
  ∃ n : ℕ, q42NearPerfect n ∧ q42StronglyPseudoperfect n
