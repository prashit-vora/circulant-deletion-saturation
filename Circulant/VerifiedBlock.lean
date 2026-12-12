import Circulant.Representatives
import Circulant.Assembly

namespace Seven

def blockIndex (offset len : Nat) (bound : offset + len ≤ 1043) (j : Fin len) : Fin 1043 :=
  ⟨offset + j.val, by omega⟩

theorem useBlock (offset len : Nat) (bound : offset + len ≤ 1043)
    (checked : ∀ j : Fin len,
      BoundedSat (maskGraph 7 (reps7 (blockIndex offset len bound j).castSucc)).Adj)
    (i : Fin 1043) (lo : offset ≤ i.val) (hi : i.val < offset + len) :
    BoundedSat (maskGraph 7 (reps7 i.castSucc)).Adj := by
  let j : Fin len := ⟨i.val - offset, by omega⟩
  have he : blockIndex offset len bound j = i := by
    apply Fin.ext
    simp only [blockIndex, j]
    omega
  have hc := checked j
  rw [he] at hc
  exact hc

end Seven
