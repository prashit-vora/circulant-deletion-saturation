import Circulant.Basic
import Mathlib.Logic.Equiv.Fin.Basic

/-! Coverage by vertex extension. Each step only checks the neighborhoods of one
new vertex in previously classified graphs, rather than enumerating all labeled
seven-vertex graphs. The finite transition tables are separate from this proof. -/
namespace Seven

/-- Add one vertex, with its neighborhood specified by a Boolean function. -/
def optionGraph {n : Nat} (H : SimpleGraph (Fin n)) (s : Fin n → Bool) :
    SimpleGraph (Option (Fin n)) where
  Adj
    | none, none => False
    | some i, none => s i = true
    | none, some j => s j = true
    | some i, some j => H.Adj i j
  symm := by
    intro i j h
    cases i <;> cases j <;> first | exact h | exact H.symm h
  loopless := by
    intro i
    cases i
    · exact id
    · exact H.loopless _

instance {n : Nat} (H : SimpleGraph (Fin n)) [DecidableRel H.Adj] (s : Fin n → Bool) :
    DecidableRel (optionGraph H s).Adj := by
  intro i j
  cases i <;> cases j <;> dsimp [optionGraph] <;> infer_instance

def extendGraph {n : Nat} (H : SimpleGraph (Fin n)) (s : Fin n → Bool) :
    SimpleGraph (Fin (n + 1)) :=
  (optionGraph H s).comap (finSuccEquiv' (Fin.last n))

instance {n : Nat} (H : SimpleGraph (Fin n)) [DecidableRel H.Adj] (s : Fin n → Bool) :
    DecidableRel (extendGraph H s).Adj := fun _ _ => inferInstanceAs (Decidable ((optionGraph H s).Adj _ _))

@[simp] theorem extendGraph_last_last {n : Nat} (H : SimpleGraph (Fin n)) (s) :
    ¬ (extendGraph H s).Adj (Fin.last n) (Fin.last n) := (extendGraph H s).loopless _

@[simp] theorem extendGraph_cast_cast {n : Nat} (H : SimpleGraph (Fin n)) (s) (i j : Fin n) :
    (extendGraph H s).Adj i.castSucc j.castSucc ↔ H.Adj i j := by
  simp [extendGraph, finSuccEquiv'_below, optionGraph]

@[simp] theorem extendGraph_cast_last {n : Nat} (H : SimpleGraph (Fin n)) (s) (i : Fin n) :
    (extendGraph H s).Adj i.castSucc (Fin.last n) ↔ s i = true := by
  simp [extendGraph, finSuccEquiv'_below, optionGraph]

@[simp] theorem extendGraph_last_cast {n : Nat} (H : SimpleGraph (Fin n)) (s) (i : Fin n) :
    (extendGraph H s).Adj (Fin.last n) i.castSucc ↔ s i = true := by
  simp [extendGraph, finSuccEquiv'_below, optionGraph]

/-- Extend a permutation by fixing the new vertex. -/
def liftPerm {n : Nat} (e : Fin n ≃ Fin n) : Fin (n + 1) ≃ Fin (n + 1) :=
  (finSuccEquiv' (Fin.last n)).trans
    ((Equiv.optionCongr e).trans (finSuccEquiv' (Fin.last n)).symm)

@[simp] theorem liftPerm_last {n : Nat} (e : Fin n ≃ Fin n) :
    liftPerm e (Fin.last n) = Fin.last n := by
  simp [liftPerm]

@[simp] theorem liftPerm_cast {n : Nat} (e : Fin n ≃ Fin n) (i : Fin n) :
    liftPerm e i.castSucc = (e i).castSucc := by
  simp [liftPerm, finSuccEquiv'_below]

/-- A checked induced self-size embedding is an isomorphism. -/
noncomputable def isoOfCopy {n : Nat} {H K : SimpleGraph (Fin n)} {f : Fin n → Fin n}
    (hf : Copy H.Adj K.Adj f) : H ≃g K where
  toEquiv := Equiv.ofBijective f ⟨hf.1, Finite.surjective_of_injective hf.1⟩
  map_rel_iff' := (hf.2 _ _).symm

/-- `reps` contains an isomorphism representative of every graph of this order. -/
def Classifies (n count : Nat) (reps : Fin count → Nat) : Prop :=
  ∀ H : SimpleGraph (Fin n), ∃ i, Nonempty (H ≃g maskGraph n (reps i))

/-- Neighborhood encodings are exhaustive. This modest finite hypothesis is
checked for each of the six relevant neighborhood sizes in the data modules. -/
def Patterns (n : Nat) : Prop :=
  ∀ s : Fin n → Bool, ∃ b : Fin (2 ^ n), ∀ i, b.val.testBit i.val = s i

/-- A graph is obtained from its restriction to the first `n` vertices and one
neighborhood. Relabeling the restriction transports that neighborhood. -/
theorem extension_iso {n : Nat} (H : SimpleGraph (Fin (n + 1))) [DecidableRel H.Adj]
    (K : SimpleGraph (Fin n))
    (e : H.comap Fin.castSucc ≃g K) (s : Fin n → Bool)
    (hs : ∀ i, s i = decide (H.Adj (e.symm i).castSucc (Fin.last n))) :
    Nonempty (H ≃g extendGraph K s) := by
  classical
  refine ⟨{ toEquiv := liftPerm e.toEquiv, map_rel_iff' := ?_ }⟩
  intro i j
  refine Fin.lastCases ?_ (fun i => ?_) i <;>
    refine Fin.lastCases ?_ (fun j => ?_) j
  · simp
  · simp [hs, H.adj_comm]
  · simp [hs]
  · simpa using (e.map_rel_iff (a := i) (b := j))

/-- Soundness of a complete finite transition table. -/
theorem classify_succ {n c d : Nat} {reps : Fin c → Nat} {next : Fin d → Nat}
    (previous : Classifies n c reps) (patterns : Patterns n)
    (step : ∀ i, ∀ b : Fin (2 ^ n), ∃ j,
      Nonempty (extendGraph (maskGraph n (reps i)) (fun k => b.val.testBit k.val) ≃g
        maskGraph (n + 1) (next j))) : Classifies (n + 1) d next := by
  classical
  intro H
  obtain ⟨i, ⟨e⟩⟩ := previous (H.comap Fin.castSucc)
  obtain ⟨b, hb⟩ := patterns (fun k => decide (H.Adj (e.symm k).castSucc (Fin.last n)))
  obtain ⟨j, ⟨f⟩⟩ := step i b
  obtain ⟨g⟩ := extension_iso H _ e _ hb
  exact ⟨j, ⟨g.trans f⟩⟩

end Seven
