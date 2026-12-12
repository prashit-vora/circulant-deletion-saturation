// Independent exhaustive verification. Compile with assertions enabled.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
using namespace std;
#ifdef NDEBUG
#error Assertions must be enabled
#endif
constexpr int total=1<<21;
int owner[total],v[7],n,idx;
uint64_t mask,found,sets;
int bit(int a,int b){
    if(a>b)swap(a,b);
    return 1<<(b*(b-1)/2+a);
}
void visit(int k,int start,int graph){
    if(k==7){
        sets++;
        assert(owner[graph]!=idx);
        // Every representative edge has one endpoint at zero.
        for(int j=1;j<7 && v[j]<=n/2;j++){
            int e=bit(0,j);
            if((graph&e) && owner[graph^e]==idx)
                found|=1ULL<<(v[j]-1);
        }
        return;
    }
    for(int a=start;a<=n-7+k;a++){
        v[k]=a;
        int g=graph;
        for(int j=0;j<k;j++){
            int d=min(a-v[j],n-a+v[j]);
            if(mask>>(d-1)&1)g|=bit(j,k);
        }
        visit(k+1,a+1,g);
    }
}
int main(){
    ifstream in("certificates.txt");
    int h,count=0;
    while(in>>idx>>h>>n>>mask){
        assert(idx==209+count++ && h>=0 && h<total-1 && owner[h]==0);
        assert(n>=7 && n<=49 && mask && mask<(1ULL<<(n/2)));
        array<int,7> p={0,1,2,3,4,5,6};
        do{
            int g=0;
            for(int a=0;a<7;a++)for(int b=0;b<a;b++)
                if(h&bit(a,b))g|=bit(p[a],p[b]);
            assert(!owner[g] || owner[g]==idx);
            owner[g]=idx;
        }while(next_permutation(p.begin(),p.end()));
        found=0;
        visit(1,1,0);
        assert(found==mask);
    }
    assert(count==1043);
    for(int i=0;i<total-1;i++)assert(owner[i]);
    cout<<count<<" witnesses passed, "<<sets<<" rooted subsets checked.\n";
}
