"""Run with Python 3.10+ without -O. No dependencies."""
from itertools import permutations,combinations
from pathlib import Path
from collections import Counter
if not __debug__: raise RuntimeError("Assertions must be enabled")
V=range(7)
pairs=list(combinations(V,2))
def bit(i,j):
    if i>j: i,j=j,i
    return 1<<(j*(j-1)//2+i)
def host(n,b):
    return [sum(1<<j for j in range(n) if i!=j and b&(1<<(min(abs(i-j),n-abs(i-j))-1))) for i in range(n)]
def embeds(E,N,fixed):
    # Assign distinct images, intersecting domains with every adjacency
    # and nonadjacency constraint, branching on the smallest domain.
    full=(1<<len(N))-1
    def dfs(D):
        if not D:return True
        i=min(D,key=lambda k:D[k].bit_count())
        options=D[i]
        while options:
            z=options&-options
            options-=z
            nb=N[z.bit_length()-1]
            if dfs({j:d&(nb if bit(i,j)&E else ~(nb|z)) for j,d in D.items() if i!=j}):return True
        return False
    return dfs({i:1<<fixed[i] if i in fixed else full for i in V})
def check(E,n,b):
    assert 7<=n<=100 and 0<b<1<<(n//2)
    N=host(n,b)
    assert not embeds(E,N,{0:0}),"forbidden induced subgraph"
    for d in range(1,n//2+1):
        if N[0]>>d&1:
            assert any(embeds(E|bit(i,j),N,{i:0,j:d}) for i,j in pairs if not E&bit(i,j)),d
def cover(rows):
    # Every labeled noncomplete graph occurs under a relabeling.
    table=[[bit(p[i],p[j]) for i,j in pairs] for p in permutations(V)]
    seen=bytearray(1<<21)
    for _,E,_,_ in rows:
        assert 0<=E<(1<<21)-1 and not seen[E]
        idx=[k for k,(i,j) in enumerate(pairs) if E&bit(i,j)]
        for row in table:seen[sum(row[k] for k in idx)]=1
    assert sum(seen)==(1<<21)-1
if __name__=='__main__':
    rows=[tuple(map(int,l.split())) for l in Path(__file__).with_name("certificates.txt").read_text().splitlines()]
    assert len(rows)==1043
    cover(rows)
    print("Coverage passed for all 2,097,151 labeled noncomplete graphs",flush=True)
    for i,E,n,b in rows:
        check(E,n,b)
    print("All 1,043 circulants passed. Host orders and counts:",sorted(Counter(r[2] for r in rows).items()))
