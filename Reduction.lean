prelude
import Init.Core
import Init.Tactics
-- The two symmetry reductions used by verify.py.
namespace Seven
variable {A B : Type}
abbrev Reln (X : Type) := X → X → Prop

def Copy (H : Reln A) (G : Reln B) (f : A → B) : Prop :=
  (∀ i j, f i = f j → i = j) ∧ ∀ i j, H i j ↔ G (f i) (f j)

def erase (G : Reln B) (x y : B) : Reln B :=
  fun a b => G a b ∧ ¬ ((a = x ∧ b = y) ∨ (a = y ∧ b = x))

def Sat (H : Reln A) (G : Reln B) : Prop :=
  (Exists (fun x => Exists (fun y => G x y))) ∧ (¬ Exists (fun f => Copy H G f)) ∧
  ∀ x y, G x y → Exists (fun f => Copy H (erase G x y) f)

theorem compose {H : Reln A} {G K : Reln B} {f : A → B} {g : B → B}
    (h : Copy H G f) (k : Copy G K g) : Copy H K (fun i => g (f i)) :=
  ⟨fun i j e => h.1 i j (k.1 _ _ e), fun i j => (h.2 i j).trans (k.2 _ _)⟩

theorem transport {G : Reln B} {g : B → B} (h : Copy G G g) (x y : B) :
    Copy (erase G x y) (erase G (g x) (g y)) g := by
  refine ⟨h.1, ?_⟩
  intro i j
  have eq : ∀ a b, g a = g b ↔ a = b :=
    fun a b => ⟨h.1 a b, fun e => congrArg g e⟩
  unfold erase
  rw [h.2 i j, eq i x, eq j y, eq i y, eq j x]

theorem reduction (H : Reln A) (G : Reln B) (a : A) (o : B) (D : B → Prop)
    (edge : Exists (fun x => Exists (fun y => G x y)))
    (move : ∀ x, Exists (fun g => Copy G G g ∧ g x = o))
    (orbit : ∀ x y, G x y → Exists (fun d => Exists (fun g => D d ∧ Copy G G g ∧ g o = x ∧ g d = y)))
    (free : ∀ f, f a = o → ¬ Copy H G f)
    (create : ∀ d, D d → Exists (fun f => Copy H (erase G o d) f)) : Sat H G := by
  refine ⟨edge, ?_, ?_⟩
  intro contra
  exact Exists.elim contra (fun f h => Exists.elim (move (f a)) (fun g k =>
    free (fun i => g (f i)) k.2 (compose h k.1)))
  intro x y h
  refine Exists.elim (orbit x y h) (fun d hd => Exists.elim hd (fun g k => ?_))
  refine Exists.elim (create d k.1) (fun f hf => ?_)
  have r := compose hf (transport k.2.1 o d)
  rw [k.2.2.1,k.2.2.2] at r
  exact ⟨_,r⟩
#check reduction
end Seven
