"""Assemble checked certificates in small blocks to bound kernel stack use."""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
rows = [tuple(map(int, l.split())) for l in (ROOT / 'certificates.txt').read_text().splitlines()]
assert len(rows) == 1043
out = ROOT / 'Circulant' / 'Verified'
out.mkdir(parents=True, exist_ok=True)
imports = []
blocks = []
for number, offset in enumerate(range(0, len(rows), 25)):
    block = rows[offset:offset + 25]
    length = len(block)
    imports.append(f'import Circulant.Verified.Block{number}\n')
    blocks.append((number, offset, length))
    text = 'import Circulant.VerifiedBlock\n'
    text += ''.join(f'import Circulant.Certificates.Row{idx}\n' for idx, _, _, _ in block)
    text += f"""
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven.Verified.Block{number}

theorem checked (j : Fin {length}) :
    BoundedSat (maskGraph 7 (reps7 (blockIndex {offset} {length} (by decide) j).castSucc)).Adj := by
  fin_cases j
"""
    for idx, h, n, b in block:
        text += f'  · exact ⟨{n-1}, {b}, by decide, by decide, by decide, by decide, Certificate{idx}.saturated⟩\n'
    text += f'\nend Seven.Verified.Block{number}\n'
    (out / f'Block{number}.lean').write_text(text)
text = 'import Circulant.AllCertificates\nimport Circulant.Coverage\nimport Circulant.Complete\n'
text += ''.join(imports)
text += """
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Seven

theorem representatives_saturated (i : Fin 1043) :
    BoundedSat (maskGraph 7 (reps7 i.castSucc)).Adj := by
  generalize hk : i.val / 25 = k
  have h : k < 42 := by omega
  interval_cases k
"""
for number, offset, length in blocks:
    text += f'  · exact useBlock {offset} {length} (by decide) Verified.Block{number}.checked i (by omega) (by omega)\n'
text += "\n" + """/-- Explicit bounded circulant witnesses for every non-complete seven-vertex graph.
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
"""
(ROOT / 'Circulant' / 'Theorem.lean').write_text(text)
