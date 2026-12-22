import Check40
namespace Seven.Fast

def AcceptedOrder (n : Nat) : Prop :=
  7 ≤ n ∧ ∃ b : Nat, 0 < b ∧ b < 2^(n/2) ∧ passes n b = true

theorem minimum_accepted : AcceptedOrder 40 ∧ ∀ n, AcceptedOrder n → 40 ≤ n := by
  constructor
  · exact ⟨by decide, 541683, by decide, by decide, attained⟩
  · rintro n ⟨lo, b, _, bound, ok⟩
    apply Nat.le_of_not_lt
    intro small
    rw [excluded n b lo small bound] at ok
    contradiction

#print axioms minimum_accepted
end Seven.Fast
