#include "../interval.hpp"
I Dr(I s,I l){return ex(-l*s)-2*s*(ex(l*sq(s))+ex(l*(2*sq(s)-1)));}
I Drp(I s,I l){return -s*ex(-l*s)-2*s*(sq(s)*ex(l*sq(s))+(2*sq(s)-1)*ex(l*(2*sq(s)-1)));}
I Drs(I s,I l){return -l*ex(-l*s)-(2+4*l*sq(s))*ex(l*sq(s))-(2+8*l*sq(s))*ex(l*(2*sq(s)-1));}
map<double,I> cache;
I root(double s){auto it=cache.find(s);if(it!=cache.end())return it->second; double a=6.2,b=7.;
 for(int j=0;j<45;j++){double c=(a+b)/2;I k=Dr(s,c);if(k.h<0)b=c;else if(k.l>0)a=c;else {double h=1e-10;if(Dr(s,c-h).l>0&&Dr(s,c+h).h<0){a=c-h;b=c+h;break;}else{fprintf(stderr,"root fail\n");abort();}}}
 if(!(Dr(s,a).l>0 && Dr(s,b).h<0)){fprintf(stderr,"root bracket fail %.17g\n",s);abort();}return cache[s]=I(a,b);
}
I q(I s){return I(root(s.h).l,root(s.l).h);}
#include "../energy_difference.hpp"
struct Box{I s,d,w;int dep;};
long long visited=0,passed[5]={};int maxdepth=0;
int main(){vector<Box> stack{{I(.1509558598491899,.1577788292342801),I(0,.025),I(0,.0625),0}};
 double minA=1e99,minJ0=1e99,maxJm=-1e99;
 while(!stack.empty()){Box box=stack.back();stack.pop_back();++visited;if(visited%10000==0)fprintf(stderr,"progress %lld depth %d roots %zu\n",visited,box.dep,cache.size());maxdepth=max(maxdepth,box.dep);I s=box.s,d=box.d,w=box.w;I zz=sq(s)-d;if(zz.h<0){passed[0]++;continue;}I z(max(0.,zz.l),zz.h),r=sqrtI(w),m=sqrtI(z+w),a=m-r,b=m+r;
 if(b.h<s.l||a.l>s.h||b.l>.5||a.h<0||d.l>(2*s*r).h){passed[0]++;continue;}
 if(d.h<=.0002999999999999&&w.h<=.0001999999999999){passed[1]++;continue;}
 I l=q(s);auto [F,Fl]=Ffun(s,d,w,r,m,l);
 if(F.l>0||F.h<0){passed[2]++;continue;}
 I den=l*Drp(s,l);I alpha(0),J0(0),Jm(0);
 if(den.h<0){
  alpha=-Fl/den;
  J0=-8*(w-d)/(m+s)*(s+m-.5)-alpha*(1-4*s);
  Jm=Ffun(s,d,w,r,m,I(-1)).first-alpha*Dr(s,I(-1));
  if(alpha.l>0&&J0.l>0&&Jm.h<0){passed[3]++;minA=min(minA,alpha.l);minJ0=min(minJ0,J0.l);maxJm=max(maxJm,Jm.h);continue;}
 }
 if(zz.l>0 && r.l>0 && den.h<0){
   I pa=2*l*(-ex(-l*a)+2*b*ex(l*zz)+2*a*ex(l*(2*sq(a)-1)));
   I pb=2*l*(-ex(-l*b)+2*a*ex(l*zz)+2*b*ex(l*(2*sq(b)-1)));
   I fd=-(pa+pb)/(2*m),fw=(pa+pb)/(2*m)+(pb-pa)/(2*r),fs=-Drs(s,l)/Drp(s,l)*Fl+(s/m)*(pa+pb);
   double sc=(s.l+s.h)/2,dc=(d.l+d.h)/2,wc=(w.l+w.h)/2;
   I mc=sqrtI(sq(I(sc))-I(dc)+I(wc)),rc=sqrtI(I(wc));
   I Fc=Ffun(I(sc),I(dc),I(wc),rc,mc,q(I(sc))).first;
   I Ft=Fc+fs*(s-I(sc))+fd*(d-I(dc))+fw*(w-I(wc));
   if(Ft.l>0||Ft.h<0){passed[4]++;continue;}
 }
 if(box.dep>=95){fprintf(stderr,"unresolved s %.17g %.17g d %.17g %.17g w %.17g %.17g F %.17g %.17g alpha %.17g %.17g J0 %.17g %.17g Jm %.17g %.17g\n",s.l,s.h,d.l,d.h,w.l,w.h,F.l,F.h,alpha.l,alpha.h,J0.l,J0.h,Jm.l,Jm.h);return 1;}
 double ws=(s.h-s.l)*.5,wd=d.h-d.l,ww=w.h-w.l;I *p=ws>=wd&&ws>=ww?&box.s:wd>=ww?&box.d:&box.w;double mid=(p->l+p->h)/2,hi=p->h;p->h=mid;box.dep++;stack.push_back(box);p->l=mid;p->h=hi;stack.push_back(box);
 if(visited%1000000==0)fprintf(stderr,"visited %lld stack %zu roots %zu maxdepth %d\n",visited,stack.size(),cache.size(),maxdepth);
 }
 printf("PASS visited %lld discarded %lld local %lld natural %lld signs %lld centered %lld depth %d roots %zu min alpha %.9g min J0 %.9g max Jm %.9g\n",visited,passed[0],passed[1],passed[2],passed[3],passed[4],maxdepth,cache.size(),minA,minJ0,maxJm);
}
