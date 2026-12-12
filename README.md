# Circulant deletion witnesses for all seven-vertex graphs

**Computer-assisted theorem.** For every non-complete simple graph H on seven vertices there exists a circulant G on at most 49 vertices with at least one edge, with no induced H, such that deleting any one edge produces an induced H.

Fan, Hajebi, Hajebi and Spirkl posed Conjecture 1.7 in [Asymmetric induced saturation](https://arxiv.org/abs/2606.24763). Haochen Liu reported a general existence proof on 18 September 2026 in [arXiv:2609.21388](https://arxiv.org/abs/2609.21388). The result here supplies explicit circulants of order at most 49 for seven vertices. Neither priority nor optimality is claimed.

## Certificates

Each row of certificates.txt contains four decimal integers i, h, n, b. The identifier i is the NetworkX Graph Atlas index and is optional for the mathematics. In h, the bit at position v(v−1)/2+u records adjacency of u and v for 0 ≤ u < v ≤ 6. Bit positions begin at zero. The host G has vertices 0 through n−1. Distinct x and y are adjacent exactly when bit d−1 of b is set, for d = min(|x−y|, n−|x−y|). All masks are nonzero with no bits beyond distance floor(n/2).

For example, row 670 gives H = K₂,₅. Its host on 49 vertices uses distances 2, 3, 7, 8, 10, 11, 18, 22 and 24. Row 1172 handles a six-clique and one isolated vertex on a different 49-vertex host.

## Proof

1. **Coverage.** Relabel each h by all 7! permutations. The checkers mark all 2²¹−1 non-complete masks and confirm that no two rows represent isomorphic graphs. Thus it suffices to verify the 1,043 rows.
2. **Exclusion.** Translation modulo n preserves all cyclic distances. If a forbidden induced copy existed, translating one of its vertices to zero would yield such a copy containing zero. The exhaustive checker visits every six-element subset of the remaining vertices, appends it to zero and computes the induced mask. None belongs to the current row's permutation class.
3. **Creation.** Every edge of distance d can be carried to {0,d} by translation and, if necessary, reflection. For each allowed d the exhaustive checker finds a seven-set containing 0 and d whose induced mask, after clearing just the bit for that pair, is a relabeling of h. Applying the inverse symmetry gives an induced H after any edge of this distance is removed. There are 4,108 such distance checks across the rows.
4. **Conclusion.** Each row supplies a nonempty host and satisfies both conditions. Coverage transfers the conclusion to every labeling. The finite checks below complete the computer-assisted proof.

## Reproduction

Run from the extracted directory with assertions enabled. Either checker alone suffices. Neither needs NetworkX or internet access.

```sh
python3 verify.py
g++ -std=c++17 -O3 enumerate.cpp -o enumerate
./enumerate
```

The C++ checker visits 61,310,926 rooted subsets in total. It fills the relabeling table one row at a time. At each visit it only tests membership in the current row, whose entire orbit is already present.

The independent Python 3.10+ checker instead searches for injective maps. It fixes the image of vertex 0 at zero for exclusion. For creation it tries each nonedge ij of H as the pair mapped to 0,d in an embedding of H+ij. Reflection x ↦ d−x exchanges the endpoints, so one orientation suffices. Each assignment intersects remaining domains with required neighbors or nonneighbors and removes the used vertex. Branches exhaust all compatible assignments. The output files record both checks.

The certificates were discovered by enumerating cyclic distance masks for small orders and sampling larger masks, with induced-subgraph backtracking for residual cases. The proof depends only on the supplied certificates.

SHA-256 of certificates.txt

```
fcb5d7ac8d9fcc2e0b13c2c099315bb62a5683618a50128d04d94928d5681712
```

## Worked example for row 670

Each line below gives a deleted edge and the two independent parts of an induced complete bipartite graph after deletion. All ten cross edges remain. The host and its distances are specified on page one. Translation and reflection cover the remaining edges.
Edge (0, 2)     •     Pair (10, 24)     •     Five (0, 2, 17, 21, 34)
Edge (0, 3)     •     Pair (11, 27)     •     Five (0, 3, 9, 29, 35)
Edge (0, 7)     •     Pair (18, 38)     •     Five (0, 7, 16, 20, 36)
Edge (0, 8)     •     Pair (10, 39)     •     Five (0, 8, 12, 17, 21)
Edge (0, 10)     •     Pair (2, 7)     •     Five (0, 4, 5, 9, 10)
Edge (0, 11)     •     Pair (18, 38)     •     Five (0, 11, 16, 28, 45)
Edge (0, 18)     •     Pair (7, 42)     •     Five (0, 4, 17, 18, 32)
Edge (0, 22)     •     Pair (11, 25)     •     Five (0, 1, 22, 35, 36)
Edge (0, 24)     •     Pair (2, 22)     •     Five (0, 4, 20, 24, 33)

## Formalization status

The Lean 4 development proves the bounded seven-vertex theorem directly from the explicit certificates and exhaustive coverage. The public results are `Seven.seven_vertex_circulant_deletion_saturation` for graphs on `Fin 7` and `Seven.seven_vertex_circulant_deletion_saturation_of_card` for any finite vertex type of cardinality seven. Their conclusion includes a circulant of order between 7 and 49, a well-formed nonzero distance mask, exclusion of H, and an induced H after every individual edge deletion.

The repository supplies explicit bounded witnesses for seven vertices and a kernel-checked formalization of that finite result. Haochen Liu's cited general theorem concerns general existence. The Lean proof derives its conclusion from the certificate data, the symmetry reduction, and finite coverage.

With Elan installed, run:

```sh
lake exe cache get Mathlib.Combinatorics.SimpleGraph.Circulant \
  Mathlib.Tactic.FinCases Mathlib.Tactic.SplitIfs \
  Mathlib.Tactic.IntervalCases Mathlib.Logic.Equiv.Fin.Basic
lake build
```

`lean-toolchain` pins Lean 4.24.0; Lake pins Mathlib to commit `f897ebcf72cd16f89ab4577d0c826cd14afaafc7` and records its transitive dependencies in `lake-manifest.json`. The finite checks use `decide +kernel`. Verification can take substantial CPU time; `LEAN_NUM_THREADS=1 lake build` reduces concurrent memory use.

The development has these parts:

- `Reduction.lean`: the original abstract symmetry argument, preserved unchanged.
- `Circulant/Basic.lean`: triangular graph masks, Mathlib circulants, translation symmetry, and transport under relabeling.
- `Circulant/Search.lean` and `Circulant/BitSearch.lean`: exhaustive search and proofs that every induced embedding survives the domain restrictions.
- `Circulant/Certificates/Row*.lean`: explicit deletion maps, checked agreement of adjacency tables with the mathematical graphs, rooted exclusion, and saturation for all 1,043 rows. Every neighbor of zero is checked, so translation suffices for individual deletions.
- `Circulant/Classification.lean` and `Circulant/Coverage*.lean`: classification by adding one vertex at a time. The kernel checks 11,291 neighborhood transitions across orders one through seven; the proved extension argument gives coverage of every labeled seven-vertex graph. Pairwise non-isomorphism is unnecessary for this argument.
- `Circulant/Assembly.lean`, `Circulant/Verified/`, and `Circulant/Theorem.lean`: small representative proof blocks, the universal bounded theorem, transfer to arbitrary seven-element vertex types, and a transitive axiom audit.

The final theorem uses only Lean's standard `propext`, `Classical.choice`, and `Quot.sound`. The build rejects any additional axiom in its transitive dependencies, including `sorryAx` or a native-computation axiom. The original Python/C++ checks remain independent reproductions of the computer-assisted proof, and `audit.py` checks all 68,742 individual edge deletions.

The generated Lean data can optionally be reproduced with:

```sh
python3 scripts/generate_certificates.py
python3 scripts/generate_coverage.py
python3 scripts/generate_theorem.py
lake build
```

Only the optional coverage generator requires NetworkX. The generators are untrusted: their emitted maps and transitions are verified by Lean. `Circulants.pdf` preserves the original proof note and its earlier formalization-status paragraph; this README describes the completed Lean development.
