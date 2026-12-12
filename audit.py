"""Check an explicit embedding for each individual edge removal."""
from verify import V, pairs, bit, host, Path
from itertools import permutations
if not __debug__:raise RuntimeError("Enable assertions")
def witness(h,N,d):
    n=len(N)
    def go(f):
        if len(f)==7:return [f[i] for i in V]
        i=next(i for i in V if i not in f)
        for x in range(n):
            if x in f.values():continue
            if all(bool(h&bit(i,j))==bool(N[x]>>y&1) for j,y in f.items()):
                ans=go({**f,i:x})
                if ans:return ans
    for i,j in pairs:
        if not h&bit(i,j):
            ans=go({i:0,j:d})
            if ans:return ans
    raise ValueError(d)
count=0
for line in Path(__file__).with_name("certificates.txt").read_text().splitlines():
    idx,h,n,b=map(int,line.split())
    N=host(n,b)
    maps={d:witness(h,N,d) for d in range(1,n//2+1) if N[0]>>d&1}
    for x in range(n):
        for y in range(x+1,n):
            if not N[x]>>y&1:continue
            M=N.copy()
            M[x]^=1<<y
            M[y]^=1<<x
            f=[(x+(1 if 2*(y-x)<=n else -1)*z)%n for z in maps[min(y-x,n-y+x)]]
            assert len(set(f))==7
            assert all(bool(M[f[i]]>>f[j]&1)==bool(h&bit(i,j)) for i,j in pairs)
            count+=1
print(count,"individual edge deletions passed")
