#include "../interval.hpp"
I K(I s,I u){I q=1/s-1-2*s;return u-1+4*s*(1+2*s*u)*ex(-q*u);}
map<double,I> cache;
I root(double s){auto it=cache.find(s);if(it!=cache.end())return it->second; double a=.99,b=1;
 for(int j=0;j<46;j++){double c=(a+b)/2;I k=K(s,c);if(k.l>0)b=c;else if(k.h<0)a=c;else {double h=1e-11; if(K(s,c-h).h<0&&K(s,c+h).l>0){a=c-h;b=c+h;break;}else {fprintf(stderr,"root fail\n");abort();}}}
 if(!(K(s,a).h<0 && K(s,b).l>0)){fprintf(stderr,"root bracket fail %.17g\n",s);abort();}return cache[s]=I(a,b);
}
struct Lam{I l,L,Qs;};
Lam ldata(I s){I u(root(s.h).l,root(s.l).h),q=1/s-1-2*s,l=u/s,e=ex(-q*u),ku=1+4*s*(2*s-q*(1+2*s*u))*e,ks=4*(1+4*s*u)*e+4*s*(1+2*s*u)*(1/sq(s)+2)*u*e,L=ks/(ku*s)+u/sq(s);I Qs=4*l*(-ex(-l*s)+2*s*ex(l*sq(s))+2*s*ex(l*(2*sq(s)-1)));return {l,L,Qs};}
#include "../energy_difference.hpp"
struct Box{I s,d,w;int dep;};
long long visited=0,passed[5]={};int maxdepth=0;
int main(){vector<Box> stack{{I(.1436743199999999,.1577788300000001),I(0,.025),I(0,.0625),0}};
 while(!stack.empty()){Box box=stack.back();stack.pop_back();++visited;maxdepth=max(maxdepth,box.dep);I s=box.s,d=box.d,w=box.w; I zz=sq(s)-d;if(zz.h<0){passed[0]++;continue;}I z(max(0.,zz.l),zz.h),r=sqrtI(w),m=sqrtI(z+w),a=m-r,b=m+r;
 if(b.h<s.l || a.l>s.h || b.l>.5 || a.h<0 || d.l>(2*s*r).h){passed[0]++;continue;}
 if(d.h<=.0002999999999999 && w.h<=.0001999999999999){passed[1]++;continue;}
 a=I(max(0.,a.l),min(s.h,a.h));b=I(max(s.l,b.l),min(.5,b.h));if(a.l>a.h||b.l>b.h){passed[0]++;continue;}
 Lam ld=ldata(s); auto [F,Fl]=Ffun(s,d,w,r,m,ld.l);I Fs=-ld.L*Fl-ld.Qs;
 if(F.l>0){passed[2]++;continue;}if(Fs.h<0){passed[3]++;continue;}
 // centered form for F on the entire untrimmed box, wherever m,r>0.
 if(zz.l>0 && r.l>0){
   I aa=m-r,bb=m+r,l=ld.l,zu=zz;
   I pa=2*l*(-ex(-l*aa)+2*bb*ex(l*zu)+2*aa*ex(l*(2*sq(aa)-1)));
   I pb=2*l*(-ex(-l*bb)+2*aa*ex(l*zu)+2*bb*ex(l*(2*sq(bb)-1)));
   I fd=-(pa+pb)/(2*m),fw=(pa+pb)/(2*m)+(pb-pa)/(2*r),fs=Fs+(s/m)*(pa+pb);
   double sc=(s.l+s.h)/2,dc=(d.l+d.h)/2,wc=(w.l+w.h)/2;
   I mc=sqrtI(sq(I(sc))-I(dc)+I(wc)),rc=sqrtI(I(wc));
   I Fc=Ffun(I(sc),I(dc),I(wc),rc,mc,ldata(I(sc)).l).first;
   I Ft=Fc+fs*(s-I(sc))+fd*(d-I(dc))+fw*(w-I(wc));
   if(Ft.l>0){passed[4]++;continue;}
 }
 if(box.dep>=90){fprintf(stderr,"unresolved s %.17g %.17g d %.17g %.17g w %.17g %.17g F %.17g %.17g Fs %.17g %.17g\n",s.l,s.h,d.l,d.h,w.l,w.h,F.l,F.h,Fs.l,Fs.h);return 1;}
 double ws=(s.h-s.l)*.25,wd=d.h-d.l,ww=w.h-w.l;I *p=ws>=wd&&ws>=ww?&box.s:wd>=ww?&box.d:&box.w;double mid=(p->l+p->h)/2,hi=p->h; p->h=mid;box.dep++;stack.push_back(box);p->l=mid;p->h=hi;stack.push_back(box);
 if(visited%1000000==0)fprintf(stderr,"visited %lld stack %zu roots %zu maxdepth %d\n",visited,stack.size(),cache.size(),maxdepth);
 }
 printf("PASS visited %lld discarded %lld local %lld F positive %lld Fs negative %lld centered %lld depth %d roots %zu\n",visited,passed[0],passed[1],passed[2],passed[3],passed[4],maxdepth,cache.size());
}
