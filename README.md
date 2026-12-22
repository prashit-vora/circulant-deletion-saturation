# The sharp circulant bound for seven-vertex deletion witnesses

Pick any non-complete graph **H** on seven vertices. Can you build a graph **G** that contains no induced copy of H, yet produces one when you delete **any** edge?

**Yes. You can always do it with at most 40 vertices arranged on a circle. For one target, 39 cannot suffice.** In a circulant graph, the shorter distance around the circle determines whether two vertices are adjacent. We require G to have at least one edge.

[Read the four-page proof](Circulants.pdf) · [Inspect the certificates](certificates.txt) · [See the lower-bound counts](lower.txt)

## Why deleting an edge can create a graph

An induced copy must match every edge and every missing edge. One extra edge can spoil a match. In [row 670](certificates.txt#L462), deleting (0, 2) in a 36-vertex host leaves the two independent parts {0, 2} and {4, 7, 10, 28, 29} with all ten cross edges present. That is an induced complete bipartite graph K₂,₅. Run `python3 example.py` for every edge distance in this host.

## Why exactly 40?

**Upper bound.** The certificates give one host per isomorphism class. Five smaller constructions improve the [previous bound of 49](https://github.com/prashit-vora/circulant-deletion-saturation/tree/5194036de15425531771c863909382e70a3375bf).

| Atlas ID | Previous order | New order | Distance mask |
|---:|---:|---:|---:|
| 270 | 45 | 40 | 46785 |
| 670 | 49 | 36 | 33754 |
| 1172 | 49 | 40 | 541683 |
| 1184 | 44 | 36 | 28093 |
| 1213 | 41 | 33 | 3949 |

**Lower bound.** Take a six-clique plus an isolated vertex (row 1172). Write X for the nonneighbors of 0, excluding 0 itself. By translation, the host contains the target exactly when X contains a six-clique. If the host is target-free, deleting an edge (0, d) must make one endpoint the isolate. Reflection exchanges the endpoints, so take 0 as the isolate. The other five clique vertices must form a five-clique in X among the neighbors of d. Conversely, any such five-clique works.

[The exhaustive checker](lower.cpp) tested all 2,097,095 nonempty masks on 7 through 39 vertices. Of these, 575,768 already contained the target and 1,521,327 failed a deletion. At order 40 the distances **1, 2, 5, 6, 7, 8, 9, 10, 15, 20** pass both tests.

The minimum here concerns **circulant hosts**. [Fan et al.](https://arxiv.org/abs/2606.24763) posed the general existence question in Conjecture 1.7. [Liu](https://arxiv.org/abs/2609.21388) proved existence for arbitrary non-complete targets.

## Review materials

[LaTeX source](paper/circulants.tex) · [Reviewer checklist](paper/README.md) · [Lean verification guide](EXPERIMENT.md)

The [lean-40 branch](https://github.com/prashit-vora/circulant-deletion-saturation/tree/lean-40) records the computational checks for 40. The separate [lean-formalization branch](https://github.com/prashit-vora/circulant-deletion-saturation/tree/lean-formalization) covers the earlier upper bound of 49.

## Reproduce the proof

```sh
sh check.sh
```

Read Circulants.pdf and run `sh check.sh` in this directory with Python 3.10+, a POSIX shell and g++ supporting C++17. Keep assertions enabled. No downloads are needed. The script recompiles both C++ checkers, runs both Python checks and compares all four outputs with the supplied logs. An exit code of zero means all four matched.

* lower.cpp checks every mask at orders 7 through 39 for the six-clique plus one isolated vertex. It also accepts the order-40 positive control. Columns in lower.txt partition masks by the first failed condition.
* enumerate.cpp proves coverage and tests every rooted seven-set for each of the 1,043 rows. verify.py checks the same theorem via injective maps. audit.py checks an explicit induced copy after each edge deletion.
* certificates.txt replaces only rows 270, 670, 1172, 1184 and 1213 of the original GitHub data at commit 5194036de15425531771c863909382e70a3375bf. Its new SHA-256 is 1e806ae534db3901bb40278b89184e87e1df9aa5b5c6375e55869118a0dfa939.

## Optional discovery search

Run these commands to regenerate the five replacements. The output ends with FOUND, row ID, host order and mask. This program skips masks related by multiplication by a unit modulo n, which just relabels vertices. The proof checkers do not depend on this optimization or the discovery code.

```sh
g++ -std=c++17 -O3 search.cpp -o search
for id in 270 670 1172 1184 1213; do ./search "$id" | tail -1; done
```

## What Lean verifies

Run `sh lean-check.sh` with the pinned Lean 4.24.0 toolchain. No Mathlib dependency is required. [The log](lean-check.txt) includes the axiom reports.

- [Reduction.lean](Reduction.lean) proves that representative checks suffice given the stated symmetry and orbit hypotheses.
- [Lower.lean](Lower.lean) proves that the new isolate must be a deleted endpoint and characterizes the rooted six-clique after deletion in terms of the original edges.

[Bridge.lean](Bridge.lean) proves the concrete symmetry reductions. The experimental Lean code also checks both finite searches via native_decide. The proof that these programs implement the graph predicates remains open.

## Research disclosure

OpenAI Codex (GPT-6.3 Astra) assisted with the search, verification code and writing. The author personally reviewed and verified the earlier 49-vertex proof. The author also personally reviewed the proof of the sharp 40-vertex bound. This preprint has not undergone external peer review.
