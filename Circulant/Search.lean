import Circulant.Basic

/-! An exhaustive induced-embedding search with a proved completeness theorem.
The search uses the smallest remaining domain, as the independent Python checker
does. Only ordinary kernel reduction is used when validating finite results. -/
namespace Seven

abbrev Domains (a n : Nat) := List (Fin a × List (Fin n))

def compatible {a n : Nat} (H : Reln (Fin a)) (G : Reln (Fin n))
    [DecidableRel H] [DecidableRel G] (i j : Fin a) (x y : Fin n) : Bool :=
  decide ((i = j ↔ x = y) ∧ (H i j ↔ G x y))

def restrict {a n : Nat} (H : Reln (Fin a)) (G : Reln (Fin n))
    [DecidableRel H] [DecidableRel G] (i : Fin a) (x : Fin n)
    (ds : Domains a n) : Domains a n :=
  ds.map fun (j, ys) => (j, ys.filter fun y => compatible H G i j x y)

/-- A structurally recursive sort, so finite checks reduce inside the kernel. -/
def domainInsert {a n : Nat} (p : Fin a × List (Fin n)) : Domains a n → Domains a n
  | [] => [p]
  | q :: qs => if p.2.length ≤ q.2.length then p :: q :: qs else q :: domainInsert p qs

def domainSort {a n : Nat} : Domains a n → Domains a n
  | [] => []
  | p :: ps => domainInsert p (domainSort ps)

@[simp] theorem length_domainInsert {a n : Nat} (p : Fin a × List (Fin n)) (ds : Domains a n) :
    (domainInsert p ds).length = ds.length + 1 := by
  induction ds with
  | nil => rfl
  | cons q qs ih => simp only [domainInsert]; split_ifs <;> simp_all <;> omega

@[simp] theorem mem_domainInsert {a n : Nat} (p q : Fin a × List (Fin n)) (ds : Domains a n) :
    q ∈ domainInsert p ds ↔ q = p ∨ q ∈ ds := by
  induction ds with
  | nil => simp [domainInsert]
  | cons r rs ih =>
    simp only [domainInsert]
    split_ifs <;> simp_all [or_left_comm, or_assoc, or_comm]

@[simp] theorem length_domainSort {a n : Nat} (ds : Domains a n) :
    (domainSort ds).length = ds.length := by
  induction ds with
  | nil => rfl
  | cons p ps ih => simp [domainSort, ih]

@[simp] theorem mem_domainSort {a n : Nat} (p : Fin a × List (Fin n)) (ds : Domains a n) :
    p ∈ domainSort ds ↔ p ∈ ds := by
  induction ds with
  | nil => rfl
  | cons q qs ih => simp [domainSort, ih]

/-- Exhaust all consistent assignments; fuel is the number of unassigned vertices. -/
def search {a n : Nat} (H : Reln (Fin a)) (G : Reln (Fin n))
    [DecidableRel H] [DecidableRel G] : Nat → Domains a n → Bool
  | 0, ds => ds.isEmpty
  | fuel + 1, ds =>
    match domainSort ds with
    | [] => true
    | (i, xs) :: rest => xs.any fun x => search H G fuel (restrict H G i x rest)

/-- Every genuine induced embedding survives every branch constraint. -/
theorem compatible_copy {a n : Nat} {H : Reln (Fin a)} {G : Reln (Fin n)}
    [DecidableRel H] [DecidableRel G] {f : Fin a → Fin n} (hf : Copy H G f)
    (i j : Fin a) : compatible H G i j (f i) (f j) = true := by
  simp only [compatible, decide_eq_true_eq]
  exact ⟨⟨congrArg f, hf.1 i j⟩, hf.2 i j⟩

/-- Completeness is sufficient to turn a negative search result into exclusion. -/
theorem search_complete {a n : Nat} {H : Reln (Fin a)} {G : Reln (Fin n)}
    [DecidableRel H] [DecidableRel G] {f : Fin a → Fin n} (hf : Copy H G f)
    (fuel : Nat) (ds : Domains a n) (size : ds.length ≤ fuel)
    (live : ∀ i xs, (i, xs) ∈ ds → f i ∈ xs) : search H G fuel ds = true := by
  induction fuel generalizing ds with
  | zero =>
    have : ds = [] := List.eq_nil_of_length_eq_zero (by omega)
    simp [this, search]
  | succ fuel ih =>
    have slen : (domainSort ds).length = ds.length :=
      length_domainSort _
    have slive : ∀ i xs, (i, xs) ∈ domainSort ds → f i ∈ xs := by
      simpa only [mem_domainSort] using live
    unfold search
    split
    · rfl
    · rename_i i xs rest heq
      simp only [heq, List.mem_cons, Prod.mk.injEq] at slive
      apply List.any_eq_true.mpr
      refine ⟨f i, slive i xs (Or.inl ⟨rfl, rfl⟩), ?_⟩
      apply ih
      · simp only [restrict, List.length_map]
        rw [heq] at slen
        simp only [List.length_cons] at slen
        omega
      · intro j ys hys
        obtain ⟨⟨k, zs⟩, hm, he⟩ := List.mem_map.mp hys
        simp only [Prod.mk.injEq] at he
        rcases he with ⟨rfl, rfl⟩
        apply List.mem_filter.mpr
        exact ⟨slive k zs (Or.inr hm), compatible_copy hf i k⟩

/-- Initial domains: the distinguished vertex maps to zero; all others are free. -/
def rootedDomains (n : Nat) : Domains 7 (n + 1) :=
  (List.finRange 7).map fun i => (i, if i = 0 then [0] else List.finRange (n + 1))

def rootedSearch (h m b : Nat) : Bool :=
  search (maskGraph 7 h).Adj (host m b).Adj 7 (rootedDomains m)

theorem rootedSearch_free (h m b : Nat) (checked : rootedSearch h m b = false) :
    ∀ f, f 0 = 0 → ¬ Copy (maskGraph 7 h).Adj (host m b).Adj f := by
  intro f hzero hf
  have hs := search_complete hf 7 (rootedDomains m) (by simp [rootedDomains]) ?_
  · rw [← rootedSearch, checked] at hs
    contradiction
  · intro i xs hi
    obtain ⟨j, hj, he⟩ := List.mem_map.mp hi
    simp only [Prod.mk.injEq] at he
    rcases he with ⟨rfl, rfl⟩
    split_ifs with hz
    · subst j
      simp [hzero]
    · simp

/-- Adjacency lookup in an explicit bit matrix. Matrix agreement with the
mathematical graphs is checked independently before this fast search is used. -/
def tableRel {n : Nat} (rows : Array Nat) : Reln (Fin n) :=
  fun i j => rows[i.val]!.testBit j.val = true

instance {n : Nat} (rows : Array Nat) : DecidableRel (tableRel (n := n) rows) :=
  fun _ _ => inferInstanceAs (Decidable (_ = true))

def tableSearch (m : Nat) (hr gr : Array Nat) : Bool :=
  search (tableRel (n := 7) hr) (tableRel (n := m + 1) gr) 7 (rootedDomains m)

theorem tableSearch_free (h m b : Nat) (hr gr : Array Nat)
    (hc : ∀ i j, (maskGraph 7 h).Adj i j ↔ tableRel hr i j)
    (gc : ∀ i j, (host m b).Adj i j ↔ tableRel gr i j)
    (checked : tableSearch m hr gr = false) :
    ∀ f, f 0 = 0 → ¬ Copy (maskGraph 7 h).Adj (host m b).Adj f := by
  intro f hz hf
  have ht : Copy (tableRel hr) (tableRel gr) f :=
    ⟨hf.1, fun i j => (hc i j).symm.trans ((hf.2 i j).trans (gc _ _))⟩
  have hs := search_complete ht 7 (rootedDomains m) (by simp [rootedDomains]) ?_
  · rw [← tableSearch, checked] at hs
    contradiction
  · intro i xs hi
    obtain ⟨j, hj, he⟩ := List.mem_map.mp hi
    simp only [Prod.mk.injEq] at he
    rcases he with ⟨rfl, rfl⟩
    split_ifs with hzero
    · subst j
      simp [hz]
    · simp

end Seven
