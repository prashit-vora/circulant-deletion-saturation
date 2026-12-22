# What can appear when you delete one edge?

Pick any graph **H** on seven vertices, except the complete graph. Can you build a graph **G** where H never appears as an induced subgraph, yet deleting **any** edge makes H appear?

**Yes. All 1,043 cases fit on a circle of at most 49 vertices.** Number the vertices around the circle and choose which cyclic distances count as edges. This gives a *circulant graph*. The [certificate file](certificates.txt) records one such construction per case.

The key word is *induced*. The seven chosen vertices must have exactly the edges of H. Deleting one extra edge can make an almost perfect match exact. In [row 670](#worked-example-for-row-670), deleting (0, 2) leaves two groups of sizes 2 and 5 with every edge between groups and none within either group.

## What this establishes

49 is an upper bound. Only two supplied constructions use all 49 vertices. Smaller witnesses may exist.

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
python3 audit.py  # optional check of every edge deletion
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

Each line below gives a deleted edge and the two independent parts of an induced complete bipartite graph after deletion. All ten cross edges remain. The nine distances are listed above. Translation and reflection cover the remaining edges.

| Deleted edge | Part of size 2 | Part of size 5 |
|---|---|---|
| (0, 2) | (10, 24) | (0, 2, 17, 21, 34) |
| (0, 3) | (11, 27) | (0, 3, 9, 29, 35) |
| (0, 7) | (18, 38) | (0, 7, 16, 20, 36) |
| (0, 8) | (10, 39) | (0, 8, 12, 17, 21) |
| (0, 10) | (2, 7) | (0, 4, 5, 9, 10) |
| (0, 11) | (18, 38) | (0, 11, 16, 28, 45) |
| (0, 18) | (7, 42) | (0, 4, 17, 18, 32) |
| (0, 22) | (11, 25) | (0, 1, 22, 35, 36) |
| (0, 24) | (2, 22) | (0, 4, 20, 24, 33) |

## Formalization status

Lean accepted Seven.reduction in Reduction.lean, the abstract symmetry argument conditional on the orbit and representative checks. Coverage and the finite certificates were checked outside Lean. A further run of python3 audit.py verified all 68,742 individual edge deletions.
