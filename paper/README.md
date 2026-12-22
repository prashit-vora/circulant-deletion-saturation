# Reviewing the sharp bound

[Read the manuscript](../Circulants.pdf) or [inspect the LaTeX source](circulants.tex). The bibliography is embedded. Run `tectonic paper/circulants.tex` from the repository root to produce `paper/circulants.pdf`.

## Checks for a mathematical reviewer

1. In Lemma 2, can a newly created copy avoid either endpoint of the deleted edge? Check that exchanging endpoints preserves the host with that edge removed.
2. Check the ten five-cliques on page 3 against the distance set. Exclusion of the target before deletion still requires the separate six-clique test.
3. Check that the lower search covers even orders, including distance n/2, and that the conclusion is restricted to circulants.
4. Flag any earlier result giving the same bound under deletion saturation or its complementary addition formulation.

## Checks for a computational reviewer

Run `sh check.sh` from a fresh checkout. Inspect the orbit construction and rooted enumeration in `enumerate.cpp` and the recursion in `lower.cpp`. For an independent check, implement the two clique tests from the paper before comparing your counts with `lower.txt`. Report the commit, compiler, first differing order and mask if you find a discrepancy.

See [the Lean guide](../EXPERIMENT.md) for the separate formal checks and their limitations.
