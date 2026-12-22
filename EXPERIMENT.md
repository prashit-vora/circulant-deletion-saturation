# Checking the 40-vertex computation in Lean

This experiment implements the two finite checks in Lean 4.24.0. It reads the certificate data directly. It does not import truth values, logs or generated answers from the C++ and Python checkers.

Run `lake build` in a clean checkout with the pinned Lean toolchain. For a fresh run after changing certificates, run `lake clean` first because the data are embedded at elaboration time. The build precompiles the search modules for speed. Use `sh lean-check.sh` for the separate abstract lemmas and `sh check.sh` for the independent C++ and Python checks.

## Statements to inspect

* Functions.lean encodes cyclic neighborhoods as 64-bit sets. The search removes the least candidate at each iteration and intersects the remaining set with that vertex's neighbors. All orders in the sweep are at most 39, and the positive control uses 40. The representations are intended only for this bounded domain.
* Check40.lean checks every order from 7 through 39 and all masks below its limit, including the empty mask, which the predicate rejects. The theorem excluded specializes the Boolean sweep to arbitrary in-range parameters. The theorem attained checks mask 541683 at order 40.
* Minimal.lean combines these into minimum_accepted, a minimum for the executable predicate.
* UpperFunctions.lean builds the target classification by inserting successive labels into all positions of each permutation. It checks coverage of the noncomplete 21-bit masks. For every row it enumerates rooted seven-sets, rejects a forbidden induced mask and collects the edge distances whose deletion produces the target. Check40.lean states upper_ok for the aggregate Boolean result.

## Trust and scope

The native_decide steps rely on Lean's compiler and runtime. The axiom reports expose the native evaluation dependencies. The earlier abstract lemmas use ordinary Lean proofs. The new computations do not by themselves prove that bit masks, permutation tables, clique search and rooted enumeration implement the abstract graph definitions. A complete formalization still needs these correctness proofs and a connection to Seven.Sat. The mathematical argument for these steps is in Circulants.pdf.

## Additional checks

Run `sh bridge-check.sh` for the concrete graph lemmas in Bridge.lean. The target uses one isolated vertex and six clique vertices. The proof constructs the reflection exchanging an edge's endpoints and proves it preserves cyclic distance. These graph lemmas have no native evaluation dependency.

Run `lake build census && .lake/build/bin/census > census.txt && diff lower.txt census.txt` to compare the Lean classification against the C++ log at every order. This separate regression check includes the positive control. It is not used as a premise of any theorem.
