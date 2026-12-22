import Reduction
namespace Seven
variable {V : Type}

-- An induced K6 plus an isolate, with the isolate and clique specified.
def IsolatedSix (G : Reln V) (z : V) (f : Fin 6 → V) : Prop :=
  (∀ i, z ≠ f i ∧ ¬ G z (f i)) ∧
  (∀ i j, i ≠ j → f i ≠ f j ∧ G (f i) (f j))

-- y is one clique vertex. The other five are neighbors of y
-- and nonneighbors of x in the original graph.
def Rooted (G : Reln V) (x y : V) (f : Fin 6 → V) : Prop :=
  (∃ i, f i = y) ∧ (∀ i, x ≠ f i ∧ (f i ≠ y → ¬ G x (f i))) ∧
  (∀ i j, i ≠ j → f i ≠ f j ∧ G (f i) (f j))

theorem rooted_iff (G : Reln V) (x y : V) (f : Fin 6 → V)
    (free : ¬ IsolatedSix G x f) :
    IsolatedSix (erase G x y) x f ↔ Rooted G x y f := by
  constructor
  · intro h
    have clique := fun i j (e : i ≠ j) =>
      And.intro (h.2 i j e).1 (h.2 i j e).2.1
    have outside : ∀ i, x ≠ f i ∧ (f i ≠ y → ¬ G x (f i)) := by
      intro i
      refine ⟨(h.1 i).1, fun ne adj => (h.1 i).2 ⟨adj, ?_⟩⟩
      exact fun bad => bad.elim (fun a => ne a.2) (fun a => (h.1 i).1 a.2.symm)
    refine ⟨?_, outside, clique⟩
    apply Classical.byContradiction
    intro miss
    exact free ⟨fun i => ⟨(outside i).1, (outside i).2 (fun e => miss ⟨i,e⟩)⟩, clique⟩
  · intro h
    refine ⟨?_, ?_⟩
    · intro i
      exact ⟨(h.2.1 i).1, fun a => (h.2.1 i).2
        (fun e => a.2 (Or.inl ⟨rfl,e⟩)) a.1⟩
    · intro i j e
      exact ⟨(h.2.2 i j e).1, (h.2.2 i j e).2, fun bad =>
        bad.elim (fun a => (h.2.1 i).1 a.1.symm) (fun a => (h.2.1 j).1 a.2.symm)⟩

theorem isolate_endpoint (G : Reln V) (x y z : V) (f : Fin 6 → V)
    (free : ¬ IsolatedSix G z f) (h : IsolatedSix (erase G x y) z f) :
    z = x ∨ z = y := by
  apply Classical.byContradiction
  intro neither
  refine free ⟨?_, fun i j e => ⟨(h.2 i j e).1, (h.2 i j e).2.1⟩⟩
  intro i
  exact ⟨(h.1 i).1, fun a => (h.1 i).2 ⟨a, fun bad =>
    neither (bad.elim (fun b => Or.inl b.1) (fun b => Or.inr b.1))⟩⟩

#print axioms reduction
#print axioms rooted_iff
#print axioms isolate_endpoint
end Seven
