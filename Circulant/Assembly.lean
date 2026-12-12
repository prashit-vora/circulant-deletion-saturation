import Circulant.Classification

namespace Seven

/-- The precise bounded conclusion, including well-formed, nonzero distance masks. -/
def BoundedSat {A : Type} (H : Reln A) : Prop :=
  ∃ m b, 7 ≤ m + 1 ∧ m + 1 ≤ 49 ∧ 0 < b ∧ b < 2 ^ ((m + 1) / 2) ∧
    Sat H (host m b).Adj

theorem boundedSat_of_iso {A B : Type} {H : Reln A} {K : Reln B}
    (e : A ≃ B) (h : ∀ i j, H i j ↔ K (e i) (e j))
    (hk : BoundedSat K) : BoundedSat H := by
  obtain ⟨m, b, hlo, hhi, hb, hbits, hs⟩ := hk
  exact ⟨m, b, hlo, hhi, hb, hbits, sat_of_iso e h hs⟩

/-- Combine exhaustive classification and verified bounded representatives.
The complete graph is kept as the last representative for the coverage induction
and then excluded by the mathematical hypothesis. -/
theorem saturation_of_classification (reps : Fin 1044 → Nat)
    (classification : Classifies 7 1044 reps)
    (complete : maskGraph 7 (reps (Fin.last 1043)) = ⊤)
    (witnesses : ∀ i : Fin 1043, BoundedSat (maskGraph 7 (reps i.castSucc)).Adj)
    (H : SimpleGraph (Fin 7)) (noncomplete : H ≠ ⊤) : BoundedSat H.Adj := by
  obtain ⟨i, ⟨e⟩⟩ := classification H
  by_cases hi : i.val < 1043
  · let k : Fin 1043 := ⟨i.val, hi⟩
    have hk : k.castSucc = i := Fin.ext rfl
    have hs := witnesses k
    rw [hk] at hs
    exact boundedSat_of_iso e.toEquiv (fun x y => e.map_rel_iff.symm) hs
  · have hi' : i = Fin.last 1043 := by apply Fin.ext; simp; omega
    subst i
    exfalso
    apply noncomplete
    apply SimpleGraph.ext
    funext x y
    apply propext
    have he := e.map_rel_iff (a := x) (b := y)
    have hne : e x = e y ↔ x = y := ⟨fun h => e.injective h, fun h => congrArg e h⟩
    simpa only [complete, SimpleGraph.top_adj, ne_eq, hne] using he.symm

/-- Transfer a theorem on `Fin 7` to any seven-element vertex type. -/
theorem boundedSat_of_card {V : Type} [Fintype V] (hcard : Fintype.card V = 7)
    (result : ∀ H : SimpleGraph (Fin 7), H ≠ ⊤ → BoundedSat H.Adj)
    (H : SimpleGraph V) (noncomplete : H ≠ ⊤) : BoundedSat H.Adj := by
  classical
  let e : V ≃ Fin 7 := Fintype.equivFinOfCardEq hcard
  let K := H.comap e.symm
  have hn : K ≠ ⊤ := by
    intro he
    apply noncomplete
    apply SimpleGraph.ext
    funext x y
    apply propext
    have h := congrArg (fun G : SimpleGraph (Fin 7) => G.Adj (e x) (e y)) he
    simpa [K] using h
  apply boundedSat_of_iso e _ (result K hn)
  intro x y
  simp [K]

end Seven
