import Circulant.Search

/-! Bit operations accelerate domain restriction. The completeness proof below
connects every bit filter to an actual induced embedding. -/
namespace Seven

def bitsRel {n : Nat} (rows : Fin n → Nat) : Reln (Fin n) :=
  fun i j => (rows i).testBit j.val = true

instance {n : Nat} (rows : Fin n → Nat) : DecidableRel (bitsRel rows) :=
  fun _ _ => inferInstanceAs (Decidable (_ = true))

def allowedMask {a n : Nat} (hr : Fin a → Nat) (gr : Fin n → Nat) (i j : Fin a) (x : Fin n) : Nat :=
  (if (hr i).testBit j.val then (gr x) else (2 ^ n - 1) ^^^ (gr x)) &&&
    ((2 ^ n - 1) ^^^ (2 ^ x.val))

theorem allowedMask_copy {a n : Nat} {hr : Fin a → Nat} {gr : Fin n → Nat} {f : Fin a → Fin n}
    (hf : Copy (bitsRel hr) (bitsRel gr) f) (i j : Fin a) (hne : i ≠ j) :
    (allowedMask hr gr i j (f i)).testBit (f j).val = true := by
  have neval : (f i).val ≠ (f j).val := fun he => hne (hf.1 i j (Fin.ext he))
  have hb := hf.2 i j
  change ((hr i).testBit j.val = true ↔ (gr (f i)).testBit (f j).val = true) at hb
  cases hh : (hr i).testBit j.val <;>
    cases hg : (gr (f i)).testBit (f j).val <;>
    simp_all [allowedMask, Nat.testBit_xor, Nat.testBit_two_pow, neval]

def bitRestrict {a n : Nat} (hr : Fin a → Nat) (gr : Fin n → Nat) (i : Fin a) (x : Fin n)
    (ds : Domains a n) : Domains a n :=
  ds.map fun (j, ys) =>
    (j, if i = j then ys else ys.filter fun y => (allowedMask hr gr i j x).testBit y.val)

def bitSearch {a n : Nat} (hr : Fin a → Nat) (gr : Fin n → Nat) : Nat → Domains a n → Bool
  | 0, ds => ds.isEmpty
  | fuel + 1, ds =>
    match domainSort ds with
    | [] => true
    | (i, xs) :: rest => xs.any fun x => bitSearch hr gr fuel (bitRestrict hr gr i x rest)

theorem bitSearch_complete {a n : Nat} {hr : Fin a → Nat} {gr : Fin n → Nat} {f : Fin a → Fin n}
    (hf : Copy (bitsRel hr) (bitsRel gr) f) (fuel : Nat) (ds : Domains a n)
    (size : ds.length ≤ fuel) (live : ∀ i xs, (i, xs) ∈ ds → f i ∈ xs) :
    bitSearch hr gr fuel ds = true := by
  induction fuel generalizing ds with
  | zero =>
    have : ds = [] := List.eq_nil_of_length_eq_zero (by omega)
    simp [this, bitSearch]
  | succ fuel ih =>
    have slen : (domainSort ds).length = ds.length := length_domainSort _
    have slive : ∀ i xs, (i, xs) ∈ domainSort ds → f i ∈ xs := by
      simpa only [mem_domainSort] using live
    unfold bitSearch
    split
    · rfl
    · rename_i i xs rest heq
      simp only [heq, List.mem_cons, Prod.mk.injEq] at slive
      apply List.any_eq_true.mpr
      refine ⟨f i, slive i xs (Or.inl ⟨rfl, rfl⟩), ?_⟩
      apply ih
      · simp only [bitRestrict, List.length_map]
        rw [heq] at slen
        simp only [List.length_cons] at slen
        omega
      · intro j ys hys
        obtain ⟨⟨k, zs⟩, hm, he⟩ := List.mem_map.mp hys
        simp only [Prod.mk.injEq] at he
        rcases he with ⟨rfl, rfl⟩
        split_ifs with hk
        · exact slive k zs (Or.inr hm)
        · exact List.mem_filter.mpr ⟨slive k zs (Or.inr hm), allowedMask_copy hf i k hk⟩

def rootedBitSearch (m : Nat) (hr : Fin 7 → Nat) (gr : Fin (m + 1) → Nat) : Bool :=
  bitSearch hr gr 7 (rootedDomains m)

theorem rootedBitSearch_free (h m b : Nat) (hr : Fin 7 → Nat) (gr : Fin (m + 1) → Nat)
    (hc : ∀ i j, (maskGraph 7 h).Adj i j ↔ bitsRel hr i j)
    (gc : ∀ i j, (host m b).Adj i j ↔ bitsRel gr i j)
    (checked : rootedBitSearch m hr gr = false) :
    ∀ f, f 0 = 0 → ¬ Copy (maskGraph 7 h).Adj (host m b).Adj f := by
  intro f hz hf
  have ht : Copy (bitsRel hr) (bitsRel gr) f :=
    ⟨hf.1, fun i j => (hc i j).symm.trans ((hf.2 i j).trans (gc _ _))⟩
  have hs := bitSearch_complete ht 7 (rootedDomains m) (by simp [rootedDomains]) ?_
  · rw [← rootedBitSearch, checked] at hs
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
