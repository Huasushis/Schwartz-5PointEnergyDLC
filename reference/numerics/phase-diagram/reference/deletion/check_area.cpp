#include "interval.hpp"

#include <cstdint>
#include <limits>
#include <cstring>
// Full square [0,1/2]^2, divide its area by two by exchange symmetry.
I s,l;
I P(I a,I b){return 2*ex(-l*a)+2*ex(-l*b)+4*ex(l*a*b)+ex(l*(2*sq(a)-1))+ex(l*(2*sq(b)-1));}
struct Cell{uint32_t x,y;int d;};
int main(int argc,char**argv){
 if(argc<2 || (strcmp(argv[1],"stable") && strcmp(argv[1],"original"))){fprintf(stderr,"usage: check_area stable|original [depth=15]\n");return 1;}
 const bool original=!strcmp(argv[1],"original");
 if(original){s=I(.1509558598491899,.1509558598492001);l=I(6.59852651946710,6.59852651946757);}
 else{s=I(.1577788292342599,.1577788292342801);l=I(6.302371340488,6.302371340492);}
 int depth=argc>2?atoi(argv[2]):15; if(depth<1 || depth>26)return 1;
 const I Q=P(s,s); vector<Cell> st{{0,0,0}};uint64_t inside=0,unknown=0,vis=0,ni=0,no=0,nu=0;
 while(!st.empty()){auto c=st.back();st.pop_back();++vis;
  double h=ldexp(.5,-c.d); I a(c.x*h,(c.x+1)*h),b(c.y*h,(c.y+1)*h);
  uint64_t weight=uint64_t(1)<<(2*(depth-c.d));
  // The strict sublevel set has ab<s_b^2 (R12, E1), and except for T,
  // it lies off the diagonal in either half. These are safe exclusions.
  if((a*b).l>=sq(s).h){++no;continue;}
  I F=P(a,b)-Q;
  if(F.l>=0){++no;continue;}if(F.h<0 && (!original || (a*b).h<sq(s).l)){inside+=weight;++ni;continue;}
  I pa=2*l*(-ex(-l*a)+2*b*ex(l*a*b)+2*a*ex(l*(2*sq(a)-1)));
  I pb=2*l*(-ex(-l*b)+2*a*ex(l*a*b)+2*b*ex(l*(2*sq(b)-1)));
  double ac=(a.l+a.h)/2,bc=(b.l+b.h)/2;
  F=P(I(ac),I(bc))-Q+pa*(a-I(ac))+pb*(b-I(bc));
  if(F.l>=0){++no;continue;}if(F.h<0 && (!original || (a*b).h<sq(s).l)){inside+=weight;++ni;continue;}
  if(c.d==depth){unknown+=weight;++nu;continue;}
  for(int dx=0;dx<2;dx++)for(int dy=0;dy<2;dy++)st.push_back({2*c.x+dx,2*c.y+dy,c.d+1});
 }
 double lo=ldexp(double(inside),-2*depth-3),hi=ldexp(double(inside+unknown),-2*depth-3);
 printf("depth %d, visited %llu, inside %llu, outside %llu, uncertain %llu\n",depth,(unsigned long long)vis,(unsigned long long)ni,(unsigned long long)no,(unsigned long long)nu);
 printf("Exact area enclosure [%llu/2^%d, %llu/2^%d]\n",(unsigned long long)inside,2*depth+3,(unsigned long long)(inside+unknown),2*depth+3);
 printf("Area [%.15g, %.15g]; percent [%.12g, %.12g]\n",lo,hi,800*lo,800*hi);
}
