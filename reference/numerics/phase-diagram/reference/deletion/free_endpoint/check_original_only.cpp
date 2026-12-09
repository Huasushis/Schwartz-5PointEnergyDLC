#include "../interval.hpp"
#include "../energy_difference.hpp"
struct Box {I a,b;int dep;};
int main(){
 I s(.1509558598491899,.1509558598492001),l(6.59852651946710,6.59852651946757);
 I us=1-s,zs=1+sq(s),as=2*sq(s),A=2*sq(s)-1;
 I kp=s*(2-l*s)*ex(-l*s)+4*s*(2*sq(s)+(1+2*l*sq(s))*A)*ex(l*A);
 if(kp.l<=0){fprintf(stderr,"kp fail\n");return 1;}
 I uS[80],zS[80],aS[80],ks[80];uS[0]=zS[0]=aS[0]=1;ks[1]=4*s-1;
 for(int n=1;n<80;n++){uS[n]=uS[n-1]*us;zS[n]=zS[n-1]*zs;aS[n]=aS[n-1]*as;if(n>=2)ks[n]=(n*s-1)*uS[n-2]+4*n*s*aS[n-1];}
 vector<Box> stack{{I(0,s.h),I(s.l,.5),0}};long long visited=0,p[5]={};int maxdep=0;double betaMin=1e99,margin=1e99,maxz=0;
 while(!stack.empty()){Box box=stack.back();stack.pop_back();visited++;maxdep=max(maxdep,box.dep);I a=box.a,b=box.b,z=a*b,d=sq(s)-z,r=(b-a)/2,w=sq(r),m=(a+b)/2;
  if(a.l>s.h||b.h<s.l||a.l>b.h||d.h<0){p[0]++;continue;}
  if(d.h<=.0002999999999999&&w.h<=.0001999999999999){p[1]++;continue;}
  auto [F,Fl]=Ffun(s,d,w,r,m,l);
  if(F.l>0||F.h<0){p[2]++;continue;}
  I beta=Fl/(l*kp);bool ok=beta.l>0&&z.h<.015;
  double mar=1e99;
  if(ok){
   I c1=2*sq(2*s-.5)-2*sq(a+b-.5)+beta*ks[1];mar=min(mar,c1.l);if(c1.l<=0)ok=false;
   I u=1-a,v=1-b,Z=1+z,Aa=2*sq(a),Ab=2*sq(b),up=u,vp=v,Zp=Z,Ap=Aa,Bp=Ab;
   for(int n=2;n<80&&ok;n++){up=up*u;vp=vp*v;Zp=Zp*Z;Ap=Ap*Aa;Bp=Bp*Ab;I dn=4*uS[n]+4*zS[n]+2*aS[n]-2*up-2*vp-4*Zp-Ap-Bp;I C=dn+beta*n*ks[n];bool pos=n<=4||n>=10;double v=pos?C.l:-C.h;mar=min(mar,v);if(v<=0)ok=false;}
  }
  if(ok){p[3]++;margin=min(margin,mar);betaMin=min(betaMin,beta.l);maxz=max(maxz,z.h);continue;}
  I pa=2*l*(-ex(-l*a)+2*b*ex(l*z)+2*a*ex(l*(2*sq(a)-1))),pb=2*l*(-ex(-l*b)+2*a*ex(l*z)+2*b*ex(l*(2*sq(b)-1)));
  double ac=(a.l+a.h)/2,bc=(b.l+b.h)/2;I zc=I(ac)*I(bc),dc=sq(s)-zc,rc=(I(bc)-I(ac))/2,wc=sq(rc),mc=(I(ac)+I(bc))/2;
  I Fc=Ffun(s,dc,wc,rc,mc,l).first;I Ft=Fc+pa*(a-I(ac))+pb*(b-I(bc));if(Ft.l>0||Ft.h<0){p[4]++;continue;}
  if(box.dep>=80){fprintf(stderr,"unresolved %.17g %.17g %.17g %.17g F %.17g %.17g beta %.17g %.17g\n",a.l,a.h,b.l,b.h,F.l,F.h,beta.l,beta.h);return 1;}
  I *i=a.h-a.l>=b.h-b.l?&box.a:&box.b;double mid=(i->l+i->h)/2,hi=i->h;i->h=mid;box.dep++;stack.push_back(box);i->l=mid;i->h=hi;stack.push_back(box);
 }
 printf("PASS visited %lld discard %lld local %lld natural %lld coeffs %lld centered %lld depth %d margin %.9g beta min %.9g z max %.9g\n",visited,p[0],p[1],p[2],p[3],p[4],maxdep,margin,betaMin,maxz);
}
