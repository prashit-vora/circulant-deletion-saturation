from verify import *
from itertools import combinations
N=host(49,10618566)
for d in range(1,25):
 if not N[0]>>d&1:continue
 M=N.copy(); M[0]^=1<<d;M[d]^=1
 def find():
  for a,b in combinations(range(49),2):
   if M[a]>>b&1:continue
   for S in combinations([v for v in range(49) if M[a]&M[b]&(1<<v)],5):
    if {0,d}<={a,b,*S} and all(not M[x]>>y&1 for x,y in combinations(S,2)):
     return (a,b),S
 a,b=find(); print(f'Edge (0, {d})     •     Pair {a}     •     Five {b}')
