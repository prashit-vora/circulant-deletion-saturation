import Reduction
import Mathlib.Combinatorics.SimpleGraph.Circulant
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.SplitIfs
import Mathlib.Tactic.IntervalCases

/-!
Concrete graphs use exactly the triangular bit convention of `certificates.txt`.
The host is Mathlib's circulant on `Fin (m + 1)`; `m` is one less than its order.
This development concerns explicit bounded seven-vertex witnesses, not the general
existence theorem attributed to Haochen Liu in the original proof note.
-/
namespace Seven

/-- Position of the unordered pair `{i,j}` in the certificate mask. -/
def pairIndex (i j : Nat) : Nat :=
  max i j * (max i j - 1) / 2 + min i j

/-- The graph encoded by a triangular adjacency mask. -/
def maskGraph (k h : Nat) : SimpleGraph (Fin k) where
  Adj i j := i ≠ j ∧ h.testBit (pairIndex i.val j.val) = true
  symm := by
    intro i j h
    simpa only [pairIndex, max_comm, min_comm, ne_comm] using h
  loopless := by intro i; simp

instance (k h : Nat) : DecidableRel (maskGraph k h).Adj :=
  fun _ _ => inferInstanceAs (Decidable (_ ∧ _))

/-- Positive jumps of length at most half the order, as in the original data. -/
def jumps (m b : Nat) : Set (Fin (m + 1)) :=
  {d | 0 < d.val ∧ d.val ≤ (m + 1) / 2 ∧ b.testBit (d.val - 1) = true}

instance (m b : Nat) : DecidablePred (· ∈ jumps m b) :=
  fun _ => inferInstanceAs (Decidable (_ ∧ _ ∧ _))

/-- Explicit circulant of order `m + 1` and cyclic-distance mask `b`. -/
def host (m b : Nat) : SimpleGraph (Fin (m + 1)) :=
  SimpleGraph.circulantGraph (jumps m b)

instance (m b : Nat) : DecidableRel (host m b).Adj :=
  inferInstanceAs (DecidableRel (SimpleGraph.circulantGraph _).Adj)

instance decidableCopy {a b : Nat} (H : Reln (Fin a)) (G : Reln (Fin b))
    [DecidableRel H] [DecidableRel G] (f : Fin a → Fin b) : Decidable (Copy H G f) := by
  unfold Copy
  infer_instance

instance decidableErase {b : Nat} (G : Reln (Fin b)) [DecidableRel G]
    (x y : Fin b) : DecidableRel (erase G x y) :=
  fun _ _ => inferInstanceAs (Decidable (_ ∧ ¬ _))

/-- Translation is an induced self-embedding of every supplied host. -/
theorem host_translate (m b : Nat) (d : Fin (m + 1)) :
    Copy (host m b).Adj (host m b).Adj (fun z => z + d) := by
  refine ⟨fun i j e => add_right_cancel e, ?_⟩
  intro i j
  exact SimpleGraph.circulantGraph_adj_translate.symm

/-- Specialize the preserved abstract reduction to concrete circulants.
Checking all neighbors of zero avoids any additional reflection argument. -/
theorem host_reduction (H : Reln (Fin 7)) (m b : Nat)
    (edge : ∃ x y, (host m b).Adj x y)
    (free : ∀ f, f 0 = 0 → ¬ Copy H (host m b).Adj f)
    (create : ∀ d, (host m b).Adj 0 d → ∃ f, Copy H (erase (host m b).Adj 0 d) f) :
    Sat H (host m b).Adj := by
  apply reduction H (host m b).Adj 0 0 ((host m b).Adj 0) edge
  · intro x
    exact ⟨fun z => z + -x, host_translate m b (-x), by simp⟩
  · intro x y h
    refine ⟨y - x, fun z => z + x, ?_, host_translate m b x, by simp, by simp⟩
    have hh := (SimpleGraph.circulantGraph_adj_translate
      (s := jumps m b) (u := (0 : Fin (m + 1))) (v := y - x) (d := x)).mp
    apply hh
    simpa using h
  · exact free
  · exact create

/-- Relabeling the forbidden graph preserves deletion saturation. -/
theorem sat_of_iso {A B C : Type} {H : Reln A} {K : Reln B} {G : Reln C}
    (e : A ≃ B) (h : ∀ i j, H i j ↔ K (e i) (e j)) (s : Sat K G) : Sat H G := by
  refine ⟨s.1, ?_, ?_⟩
  · rintro ⟨f, hf⟩
    apply s.2.1
    refine ⟨fun i => f (e.symm i), ?_, ?_⟩
    · intro i j he
      exact e.symm.injective (hf.1 _ _ he)
    · intro i j
      have hi := h (e.symm i) (e.symm j)
      simp only [Equiv.apply_symm_apply] at hi
      exact hi.symm.trans (hf.2 _ _)
  · intro x y he
    obtain ⟨f, hf⟩ := s.2.2 x y he
    exact ⟨fun i => f (e i), fun i j he => e.injective (hf.1 _ _ he),
      fun i j => (h i j).trans (hf.2 _ _)⟩

end Seven
