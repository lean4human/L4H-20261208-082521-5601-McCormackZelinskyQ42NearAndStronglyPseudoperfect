import Target

open scoped BigOperators

private theorem divisorSum174592 :
    (∑ d ∈ (174592 : ℕ).divisors, d) = 392832 := by
  rw [show (174592 : ℕ) = (2 ^ 9 * 11) * 31 by decide,
    Nat.Coprime.sum_divisors_mul (show Nat.Coprime (2 ^ 9 * 11) 31 by decide),
    Nat.Coprime.sum_divisors_mul (show Nat.Coprime (2 ^ 9) 11 by decide)]
  simp only [← ArithmeticFunction.sigma_one_apply,
    ArithmeticFunction.sigma_one_apply_prime_pow Nat.prime_two]
  decide

private theorem sum_after_erasing {n k : ℕ} (hk : k ∈ n.properDivisors)
    (hsum : (∑ d ∈ n.divisors, d) = n + k + n) :
    (∑ d ∈ n.properDivisors.erase k, d) = n := by
  rw [Nat.sum_divisors_eq_sum_properDivisors_add_self,
    ← Finset.sum_erase_add _ (fun d : ℕ => d) hk] at hsum
  exact Nat.add_right_cancel (Nat.add_right_cancel hsum)

private theorem nearPerfect174592 : q42NearPerfect 174592 := by
  have hk : 43648 ∈ (174592 : ℕ).properDivisors := by
    rw [Nat.mem_properDivisors]
    decide
  exact ⟨by decide, 43648, hk, sum_after_erasing hk divisorSum174592⟩

/-- The thirteen retained complementary pairs for 174592. -/
private def strongWitness174592 : Finset ℕ :=
  {1, 174592, 2, 87296, 4, 43648, 8, 21824, 22, 7936, 32, 5456, 88, 1984,
    124, 1408, 176, 992, 248, 704, 256, 682, 341, 512, 352, 496}

private theorem strongWitness174592_subset :
    strongWitness174592 ⊆ (174592 : ℕ).divisors := by
  have h : ∀ d ∈ strongWitness174592, d ∣ 174592 := by decide
  intro d hd
  exact Nat.mem_divisors.mpr ⟨h d hd, by decide⟩

private theorem strongWitness174592_closed (d : ℕ) (hd : d ∈ (174592 : ℕ).divisors) :
    d ∈ strongWitness174592 ↔ 174592 / d ∈ strongWitness174592 := by
  have h : ∀ e ∈ strongWitness174592, 174592 / e ∈ strongWitness174592 := by decide
  refine ⟨h d, fun hComplement => ?_⟩
  have hTwice := h (174592 / d) hComplement
  rwa [Nat.div_div_self (Nat.dvd_of_mem_divisors hd) (by decide)] at hTwice

theorem wishpool_solution : wishpool_target_prop := by
  obtain ⟨hPositive, k, hk, hsum⟩ := nearPerfect174592
  refine ⟨174592, nearPerfect174592, hPositive, ?_, ?_⟩
  · exact ⟨_, Finset.erase_subset k _, hsum⟩
  · exact ⟨strongWitness174592, strongWitness174592_subset,
      strongWitness174592_closed, by decide⟩
