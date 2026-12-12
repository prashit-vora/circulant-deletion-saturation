import Circulant.AllCertificates
import Circulant.Coverage
import Circulant.Complete
import Circulant.Verified.Block0
import Circulant.Verified.Block1
import Circulant.Verified.Block2
import Circulant.Verified.Block3
import Circulant.Verified.Block4
import Circulant.Verified.Block5
import Circulant.Verified.Block6
import Circulant.Verified.Block7
import Circulant.Verified.Block8
import Circulant.Verified.Block9
import Circulant.Verified.Block10
import Circulant.Verified.Block11
import Circulant.Verified.Block12
import Circulant.Verified.Block13
import Circulant.Verified.Block14
import Circulant.Verified.Block15
import Circulant.Verified.Block16
import Circulant.Verified.Block17
import Circulant.Verified.Block18
import Circulant.Verified.Block19
import Circulant.Verified.Block20
import Circulant.Verified.Block21
import Circulant.Verified.Block22
import Circulant.Verified.Block23
import Circulant.Verified.Block24
import Circulant.Verified.Block25
import Circulant.Verified.Block26
import Circulant.Verified.Block27
import Circulant.Verified.Block28
import Circulant.Verified.Block29
import Circulant.Verified.Block30
import Circulant.Verified.Block31
import Circulant.Verified.Block32
import Circulant.Verified.Block33
import Circulant.Verified.Block34
import Circulant.Verified.Block35
import Circulant.Verified.Block36
import Circulant.Verified.Block37
import Circulant.Verified.Block38
import Circulant.Verified.Block39
import Circulant.Verified.Block40
import Circulant.Verified.Block41

set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven

theorem representatives_saturated (i : Fin 1043) :
    BoundedSat (maskGraph 7 (reps7 i.castSucc)).Adj := by
  generalize hk : i.val / 25 = k
  have h : k < 42 := by omega
  interval_cases k
  · exact useBlock 0 25 (by decide) Verified.Block0.checked i (by omega) (by omega)
  · exact useBlock 25 25 (by decide) Verified.Block1.checked i (by omega) (by omega)
  · exact useBlock 50 25 (by decide) Verified.Block2.checked i (by omega) (by omega)
  · exact useBlock 75 25 (by decide) Verified.Block3.checked i (by omega) (by omega)
  · exact useBlock 100 25 (by decide) Verified.Block4.checked i (by omega) (by omega)
  · exact useBlock 125 25 (by decide) Verified.Block5.checked i (by omega) (by omega)
  · exact useBlock 150 25 (by decide) Verified.Block6.checked i (by omega) (by omega)
  · exact useBlock 175 25 (by decide) Verified.Block7.checked i (by omega) (by omega)
  · exact useBlock 200 25 (by decide) Verified.Block8.checked i (by omega) (by omega)
  · exact useBlock 225 25 (by decide) Verified.Block9.checked i (by omega) (by omega)
  · exact useBlock 250 25 (by decide) Verified.Block10.checked i (by omega) (by omega)
  · exact useBlock 275 25 (by decide) Verified.Block11.checked i (by omega) (by omega)
  · exact useBlock 300 25 (by decide) Verified.Block12.checked i (by omega) (by omega)
  · exact useBlock 325 25 (by decide) Verified.Block13.checked i (by omega) (by omega)
  · exact useBlock 350 25 (by decide) Verified.Block14.checked i (by omega) (by omega)
  · exact useBlock 375 25 (by decide) Verified.Block15.checked i (by omega) (by omega)
  · exact useBlock 400 25 (by decide) Verified.Block16.checked i (by omega) (by omega)
  · exact useBlock 425 25 (by decide) Verified.Block17.checked i (by omega) (by omega)
  · exact useBlock 450 25 (by decide) Verified.Block18.checked i (by omega) (by omega)
  · exact useBlock 475 25 (by decide) Verified.Block19.checked i (by omega) (by omega)
  · exact useBlock 500 25 (by decide) Verified.Block20.checked i (by omega) (by omega)
  · exact useBlock 525 25 (by decide) Verified.Block21.checked i (by omega) (by omega)
  · exact useBlock 550 25 (by decide) Verified.Block22.checked i (by omega) (by omega)
  · exact useBlock 575 25 (by decide) Verified.Block23.checked i (by omega) (by omega)
  · exact useBlock 600 25 (by decide) Verified.Block24.checked i (by omega) (by omega)
  · exact useBlock 625 25 (by decide) Verified.Block25.checked i (by omega) (by omega)
  · exact useBlock 650 25 (by decide) Verified.Block26.checked i (by omega) (by omega)
  · exact useBlock 675 25 (by decide) Verified.Block27.checked i (by omega) (by omega)
  · exact useBlock 700 25 (by decide) Verified.Block28.checked i (by omega) (by omega)
  · exact useBlock 725 25 (by decide) Verified.Block29.checked i (by omega) (by omega)
  · exact useBlock 750 25 (by decide) Verified.Block30.checked i (by omega) (by omega)
  · exact useBlock 775 25 (by decide) Verified.Block31.checked i (by omega) (by omega)
  · exact useBlock 800 25 (by decide) Verified.Block32.checked i (by omega) (by omega)
  · exact useBlock 825 25 (by decide) Verified.Block33.checked i (by omega) (by omega)
  · exact useBlock 850 25 (by decide) Verified.Block34.checked i (by omega) (by omega)
  · exact useBlock 875 25 (by decide) Verified.Block35.checked i (by omega) (by omega)
  · exact useBlock 900 25 (by decide) Verified.Block36.checked i (by omega) (by omega)
  · exact useBlock 925 25 (by decide) Verified.Block37.checked i (by omega) (by omega)
  · exact useBlock 950 25 (by decide) Verified.Block38.checked i (by omega) (by omega)
  · exact useBlock 975 25 (by decide) Verified.Block39.checked i (by omega) (by omega)
  · exact useBlock 1000 25 (by decide) Verified.Block40.checked i (by omega) (by omega)
  · exact useBlock 1025 18 (by decide) Verified.Block41.checked i (by omega) (by omega)

/-- Explicit bounded circulant witnesses for every non-complete seven-vertex graph.
This is the certificate-based seven-vertex refinement; it does not claim priority
for the general existence theorem attributed to Haochen Liu. -/
theorem seven_vertex_circulant_deletion_saturation
    (H : SimpleGraph (Fin 7)) (noncomplete : H ≠ ⊤) : BoundedSat H.Adj :=
  saturation_of_classification reps7 classified7 complete_representative
    representatives_saturated H noncomplete

/-- Vertex labels are arbitrary: only the cardinality seven matters. -/
theorem seven_vertex_circulant_deletion_saturation_of_card
    {V : Type} [Fintype V] (hcard : Fintype.card V = 7)
    (H : SimpleGraph V) (noncomplete : H ≠ ⊤) : BoundedSat H.Adj :=
  boundedSat_of_card hcard seven_vertex_circulant_deletion_saturation H noncomplete

#print axioms seven_vertex_circulant_deletion_saturation
#print axioms seven_vertex_circulant_deletion_saturation_of_card

end Seven

-- This audit makes the build fail if a computational axiom, sorryAx, or any
-- custom axiom enters the final theorem's transitive dependencies.
open Lean in
run_cmd do
  let allowed : Array Name := #[`propext, `Classical.choice, `Quot.sound]
  for name in [`Seven.seven_vertex_circulant_deletion_saturation,
      `Seven.seven_vertex_circulant_deletion_saturation_of_card] do
    let axioms ← collectAxioms name
    for ax in axioms do
      unless allowed.contains ax do
        throwError "Unexpected axiom {ax} in {name}"
    logInfo m!"Axiom audit passed for {name}: {axioms}"
