import Lower
namespace Seven
variable {V : Type}

-- none is the isolate. The six vertices some i form a clique.
def target : Reln (Option (Fin 6))
  | some i, some j => i ≠ j
  | _, _ => False

theorem extract_six {G : Reln V} {f : Option (Fin 6) → V}
    (h : Copy target G f) : IsolatedSix G (f none) (fun i => f (some i)) := by
  constructor
  · intro i
    exact ⟨fun e => Option.noConfusion (h.1 _ _ e), fun a => (h.2 none (some i)).mpr a⟩
  · intro i j ne
    exact ⟨fun e => ne (Option.some.inj (h.1 _ _ e)), (h.2 (some i) (some j)).mp ne⟩

theorem build_six {G : Reln V} {z : V} {f : Fin 6 → V}
    (sym : ∀ x y, G x y → G y x) (irr : ∀ x, ¬ G x x)
    (h : IsolatedSix G z f) : ∃ g, Copy target G g := by
  let g : Option (Fin 6) → V := fun o => Option.elim o z f
  refine ⟨g, ?_, ?_⟩
  · intro a b e
    cases a <;> cases b
    · rfl
    · exact False.elim ((h.1 _).1 e)
    · exact False.elim ((h.1 _).1 e.symm)
    · rename_i i j
      exact congrArg some (Classical.byContradiction fun ne => (h.2 i j ne).1 e)
  · intro a b
    cases a <;> cases b
    · exact iff_of_false id (irr z)
    · exact iff_of_false id (h.1 _).2
    · exact iff_of_false id (fun a => (h.1 _).2 (sym _ _ a))
    · rename_i i j
      exact ⟨fun ne => (h.2 i j ne).2, fun a e => irr (f i) (e ▸ a : G (f i) (f i))⟩

-- In a saturated host, if an automorphism exchanges the endpoints then
-- a new induced copy may be oriented with its isolate at the first endpoint.
theorem sat_rooted {G : Reln V} (sym : ∀ x y, G x y → G y x)
    (irr : ∀ x, ¬ G x x) (sat : Sat target G) {x y : V} (edge : G x y)
    (swap : V → V) (auto : Copy G G swap) (sx : swap x = y) (sy : swap y = x) :
    ∃ f, Rooted G x y f := by
  have free : ∀ z f, ¬ IsolatedSix G z f :=
    fun _ _ h => sat.2.1 (build_six sym irr h)
  obtain ⟨g,h⟩ := sat.2.2 x y edge
  have a := extract_six h
  rcases isolate_endpoint G x y _ _ (free _ _) a with e | e
  · rw [e] at a
    exact ⟨_, (rooted_iff G x y _ (free _ _)).mp a⟩
  · have k := compose h (transport auto x y)
    rw [sx, sy] at k
    have b := extract_six k
    change IsolatedSix _ (swap (g none)) _ at b
    rw [e, sy] at b
    have eq : erase G y x = erase G x y := by
      funext i j
      simp only [erase, or_comm]
    rw [eq] at b
    exact ⟨_, (rooted_iff G x y _ (free _ _)).mp b⟩
#print axioms sat_rooted
end Seven

namespace Seven

-- For an edge from zero to d the reflection is d - t modulo n.
def reflect {n : Nat} (d t : Fin n) : Fin n :=
  if h : t.val ≤ d.val then ⟨d.val-t.val, by omega⟩
  else ⟨n+d.val-t.val, by omega⟩

def cyclicDist {n : Nat} (i j : Fin n) : Nat :=
  let delta := (i.val - j.val) + (j.val - i.val)
  min delta (n - delta)

def circulant {n : Nat} (S : Nat → Prop) : Reln (Fin n) :=
  fun i j => i ≠ j ∧ S (cyclicDist i j)

theorem reflect_invol {n : Nat} (d i : Fin n) : reflect d (reflect d i) = i := by
  apply Fin.ext
  simp only [reflect]
  split <;> simp only <;> split <;> simp only <;> omega

theorem reflect_dist {n : Nat} (d i j : Fin n) :
    cyclicDist (reflect d i) (reflect d j) = cyclicDist i j := by
  unfold cyclicDist reflect
  split <;> split <;> simp only <;> omega

theorem reflection_copy {n : Nat} (S : Nat → Prop) (d : Fin n) :
    Copy (circulant S) (circulant S) (reflect d) := by
  have inj : ∀ i j, reflect d i = reflect d j → i = j := by
    intro i j h
    have e := congrArg (reflect d) h
    rwa [reflect_invol, reflect_invol] at e
  refine ⟨inj, ?_⟩
  intro i j
  unfold circulant
  rw [reflect_dist]
  exact and_congr ⟨fun ne e => ne (inj _ _ e), fun ne e => ne (congrArg _ e)⟩ Iff.rfl

theorem circulant_rooted {n : Nat} (S : Nat → Prop) (o d : Fin n) (zero : o.val = 0)
    (sat : Sat target (circulant (n:=n) S)) (edge : circulant S o d) :
    ∃ f, Rooted (circulant S) o d f := by
  apply sat_rooted _ _ sat edge (reflect d) (reflection_copy S d)
  · apply Fin.ext
    unfold reflect
    split <;> simp_all <;> omega
  · apply Fin.ext
    unfold reflect
    split <;> simp_all <;> omega
  · intro x y h
    exact ⟨Ne.symm h.1, by rw [show cyclicDist y x = cyclicDist x y by
      unfold cyclicDist; rw [Nat.add_comm (y.val - x.val)]]; exact h.2⟩
  · exact fun x h => h.1 rfl
#print axioms circulant_rooted
end Seven

namespace Seven
-- Every edge is the image of the representative at its shorter distance.
theorem edge_orbit {n : Nat} (S : Nat → Prop) (o : Fin n) (zero : o.val = 0)
    (x y : Fin n) (h : circulant S x y) :
    ∃ d : Fin n, ∃ g, (0 < d.val ∧ d.val ≤ n/2 ∧ S d.val) ∧
      Copy (circulant S) (circulant S) g ∧ g o = x ∧ g d = y := by
  let z := reflect x y
  have xo : reflect x o = x := by
    apply Fin.ext
    unfold reflect
    split <;> simp_all <;> omega
  have dist : cyclicDist x y = min z.val (n-z.val) := by
    rw [← reflect_dist x x y]
    have e : reflect x x = o := by
      have inv := reflect_invol x o
      rw [xo] at inv
      exact inv
    rw [e]
    simp [cyclicDist, zero, z]
  have nz : z.val ≠ 0 := by
    intro e
    have eq : z = o := Fin.ext (e.trans zero.symm)
    have inv : reflect x z = y := reflect_invol x y
    rw [eq, xo] at inv
    exact h.1 inv
  have mem := h.2
  rw [dist] at mem
  by_cases small : z.val ≤ n/2
  · rw [Nat.min_eq_left (by omega : z.val ≤ n-z.val)] at mem
    exact ⟨z, reflect x, ⟨by omega, small, mem⟩, reflection_copy S x, xo, reflect_invol x y⟩
  · let d : Fin n := ⟨n-z.val, by omega⟩
    have dz : reflect o d = z := by
      apply Fin.ext
      have pos : o.val < d.val := by change o.val < n - z.val; omega
      unfold reflect
      rw [dif_neg (Nat.not_le.mpr pos)]
      change n + o.val - (n - z.val) = z.val
      rw [zero, Nat.add_zero, Nat.sub_sub_self (Nat.le_of_lt z.isLt)]
    have oo : reflect o o = o := by
      apply Fin.ext
      unfold reflect
      split <;> simp only <;> omega
    rw [Nat.min_eq_right (by omega : n-z.val ≤ z.val)] at mem
    refine ⟨d, fun t => reflect x (reflect o t), ⟨?_, ?_, mem⟩,
      compose (reflection_copy S o) (reflection_copy S x), ?_, ?_⟩
    · unfold d; simp only; omega
    · unfold d; simp only; omega
    · exact (congrArg (reflect x) oo).trans xo
    · exact (congrArg (reflect x) dz).trans (reflect_invol x y)

theorem circulant_reduction {n : Nat} {A : Type} (H : Reln A) (a : A)
    (S : Nat → Prop) (o : Fin n) (zero : o.val = 0)
    (edge : ∃ x y : Fin n, circulant S x y)
    (free : ∀ f, f a = o → ¬ Copy H (circulant S) f)
    (create : ∀ d : Fin n, 0 < d.val ∧ d.val ≤ n/2 ∧ S d.val →
      ∃ f, Copy H (erase (circulant S) o d) f) :
    Sat H (circulant (n:=n) S) := by
  refine reduction H _ a o _ edge ?_ (edge_orbit S o zero) free create
  intro x
  refine ⟨reflect x, reflection_copy S x, ?_⟩
  apply Fin.ext
  unfold reflect
  split <;> simp only <;> omega
#print axioms circulant_reduction
end Seven
