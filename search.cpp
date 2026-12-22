#include <bits/stdc++.h>
using namespace std;
using U = uint64_t;
U A[50], C[50];
int n;
U bit(int i) { return U(1) << i; }
int pop(U &x) {
  int i = __builtin_ctzll(x);
  x &= x - 1;
  return i;
}
bool clique(U s, int k, const U *adj) {
  while (__builtin_popcountll(s) >= k) {
    if (k == 1)
      return true;
    int i = pop(s);
    if (clique(s & adj[i], k - 1, adj))
      return true;
  }
  return false;
}
bool isolated(U mask) {
  if (clique(C[0], 6, A))
    return false;
  while (mask) {
    int d = 1 + pop(mask);
    if (!clique(C[0] & A[d], 5, A))
      return false;
  }
  return true;
}
bool bip(U mask) {
  for (int d = 1; d <= n / 2; d++)
    if ((C[0] & bit(d)) && clique(A[0] & A[d], 5, C))
      return false;
  while (mask) {
    int d = 1 + pop(mask);
    U s = A[0] & A[d];
    if (clique(s, 5, C))
      continue;
    bool ok = false;
    U pool = s;
    while (pool && !ok) {
      int x = pop(pool);
      U pairs = pool & C[x];
      while (pairs) {
        int y = pop(pairs);
        if (clique(A[x] & A[y] & C[0] & C[d], 3, C)) {
          ok = true;
          break;
        }
      }
    }
    if (!ok)
      return false;
  }
  return true;
}
bool star(U mask) {
  if (clique(A[0], 6, C))
    return false;
  while (mask) {
    int d = 1 + pop(mask);
    U hubs = A[0] & A[d];
    bool ok = false;
    while (hubs)
      if (clique(A[pop(hubs)] & C[0] & C[d], 4, C)) {
        ok = true;
        break;
      }
    if (!ok)
      return false;
  }
  return true;
}
bool triangle(U hubs, U leaves, int k) {
  while (hubs) {
    int x = pop(hubs);
    U more = hubs & A[x];
    while (more) {
      int y = pop(more);
      U rest = more & A[y];
      while (rest)
        if (clique(leaves & A[x] & A[y] & A[pop(rest)], k, C))
          return true;
    }
  }
  return false;
}
bool splitGraph(U mask) {
  if (triangle(A[0], C[0], 3))
    return false;
  while (mask) {
    int d = 1 + pop(mask);
    if (!triangle(A[0] & A[d], C[0] & C[d], 2))
      return false;
  }
  return true;
}
bool pendant(U mask) {
  U hubs = A[0];
  while (hubs)
    if (clique(C[0] & A[pop(hubs)], 5, A))
      return false;
  while (mask) {
    int d = 1 + pop(mask);
    U common = A[0] & A[d];
    bool ok = false;
    while (common)
      if (clique(C[0] & A[d] & A[pop(common)], 4, A)) {
        ok = true;
        break;
      }
    if (!ok)
      return false;
  }
  return true;
}
int main(int argc, char **argv) {
  if (argc != 2)
    return 2;
  int target = stoi(argv[1]);
  if (target != 1172 && target != 270 && target != 1184 && target != 1213 &&
      target != 670)
    return 2;
  for (n = 7; n <= 49; n++) {
    int m = n / 2;
    vector<bool> seen(1 << m);
    vector<vector<int>> perms;
    for (int a = 1; a <= m; a++)
      if (gcd(a, n) == 1) {
        vector<int> p;
        for (int i = 1; i <= m; i++) {
          int j = a * i % n;
          p.push_back(1 << (min(j, n - j) - 1));
        }
        perms.push_back(p);
      }
    int reps = 0;
    for (int b = 1; b < (1 << m); b++) {
      if (seen[b])
        continue;
      reps++;
      for (auto &p : perms) {
        int r = 0;
        U t = b;
        while (t)
          r |= p[pop(t)];
        seen[r] = true;
      }
      U full = bit(n) - 1;
      A[0] = 0;
      for (int i = 1; i <= m; i++)
        if (b & bit(i - 1))
          A[0] |= bit(i) | bit(n - i);
      for (int i = 0; i < n; i++) {
        A[i] = ((A[0] << i) | (A[0] >> (n - i))) & full;
        C[i] = full & ~(A[i] | bit(i));
      }
      if (target == 1172   ? isolated(b)
          : target == 270  ? star(b)
          : target == 1184 ? splitGraph(b)
          : target == 1213 ? pendant(b)
                           : bip(b)) {
        cout << "FOUND " << target << " " << n << " " << b << endl;
        return 0;
      }
    }
    cout << target << " " << n << " " << seen.size() - 1 << " " << reps
         << " excluded" << endl;
  }
  return 1;
}
