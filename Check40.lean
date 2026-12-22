import UpperFunctions
namespace Seven.Fast
theorem sweep_ok : (List.range 40).all (fun n => n < 7 || sweep n) = true := by
  native_decide

theorem excluded (n b : Nat) (lo : 7 ≤ n) (hi : n < 40) (mask : b < 2^(n/2)) :
    passes n b = false := by
  have h := List.all_eq_true.mp sweep_ok n (List.mem_range.mpr hi)
  have hs : sweep n = true := by simpa [Nat.not_lt.mpr lo] using h
  simpa using List.all_eq_true.mp hs b (List.mem_range.mpr mask)

theorem attained : passes 40 541683 = true := by native_decide
#print axioms excluded
#print axioms attained
end Seven.Fast
namespace Seven.Fast
theorem upper_ok : upper = true := by native_decide
#print axioms upper_ok
end Seven.Fast

-- Positive and negative controls for clique search and vertex rotation.
open Seven.Fast in
example : clique 4 14 15 4 = true ∧ clique 4 14 15 5 = false ∧
    clique 4 10 15 3 = false ∧ passes 40 541683 = true ∧
    passes 40 0 = false := by native_decide
