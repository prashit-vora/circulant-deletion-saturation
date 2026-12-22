// Exhaust every nonempty distance set. No isomorphism pruning.
// Target: a six-clique and an isolated vertex.
#include <algorithm>
#include <cstdint>
#include <iostream>
using Set = uint64_t;
Set neighbors[41];
Set vertex(int i) { return Set(1) << i; }

// Partition all possible cliques by their least vertex.
bool contains_clique(Set candidates, int needed) {
  if (needed == 0)
    return true;
  while (__builtin_popcountll(candidates) >= needed) {
    int x = __builtin_ctzll(candidates);
    candidates ^= vertex(x);
    if (contains_clique(candidates & neighbors[x], needed - 1))
      return true;
  }
  return false;
}

enum Result { forbidden, fails_deletion, witness };
Result classify(int n, int mask) {
  for (int x = 0; x < n; ++x) {
    neighbors[x] = 0;
    for (int d = 1; d <= n / 2; ++d) {
      if (mask & (1 << (d - 1))) {
        neighbors[x] |= vertex((x + d) % n) | vertex((x + n - d) % n);
      }
    }
  }
  Set outside = (vertex(n) - 1) & ~(neighbors[0] | vertex(0));
  if (contains_clique(outside, 6))
    return forbidden;
  // Deleting 0--d must leave 0 isolated and d in the clique,
  // up to reflection x -> d-x. Choose its five other vertices.
  for (int d = 1; d <= n / 2; ++d)
    if ((neighbors[0] & vertex(d)) &&
        !contains_clique(outside & neighbors[d], 5))
      return fails_deletion;
  return witness;
}

int main() {
  int total = 0;
  std::cout << "order masks forbidden fails_deletion witnesses\n";
  for (int n = 7; n < 40; ++n) {
    int count[3] = {};
    int limit = 1 << (n / 2);
    for (int mask = 1; mask < limit; ++mask) {
      Result r = classify(n, mask);
      if (r == witness) {
        std::cerr << "Counterexample: " << n << " " << mask << '\n';
        return 1;
      }
      ++count[r];
      ++total;
    }
    std::cout << n << ' ' << limit - 1 << ' ' << count[0] << ' ' << count[1]
              << ' ' << count[2] << '\n';
  }
  if (classify(40, 541683) != witness)
    return 2;
  std::cout << "Excluded " << total
            << " masks. Positive control 40 541683 passed.\n";
}
