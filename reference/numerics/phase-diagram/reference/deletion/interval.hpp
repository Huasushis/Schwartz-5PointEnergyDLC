#pragma once
#include <cmath>
#include <algorithm>
#include <cstdio>
#include <cstdlib>
#include <array>
#include <vector>
#include <map>
using namespace std;
// Outward padding on basic arithmetic. Inputs are represented by binary endpoints.

struct I{double l,h; I(double a=0):l(a),h(a){} I(double a,double b):l(a),h(b){} };
I pad(double a,double b){return I(nextafter(a,-INFINITY),nextafter(b,INFINITY));}
I operator+(I a,I b){return pad(a.l+b.l,a.h+b.h);} I operator-(I a,I b){return pad(a.l-b.h,a.h-b.l);} I operator-(I a){return I(-a.h,-a.l);} I operator*(I a,I b){double x=a.l*b.l,y=a.l*b.h,z=a.h*b.l,w=a.h*b.h;return pad(min({x,y,z,w}),max({x,y,z,w}));} I operator/(I a,I b){if(b.l<=0 && b.h>=0){fprintf(stderr,"division by zero\n");abort();}return a*pad(1/b.h,1/b.l);}
I sq(I a){return pad(a.l<=0&&a.h>=0?0:min(a.l*a.l,a.h*a.h),max(a.l*a.l,a.h*a.h));}
I sqrtI(I a){return pad(sqrt(max(0.,a.l)),sqrt(max(0.,a.h)));}
// Interval Taylor arithmetic. For |u|<=1, exp Taylor remainder after degree 24
// is <= e/25! < 2^-79. Every operation uses outward binary64 rounding.
I ep(double x){if(fabs(x)>16){fprintf(stderr,"exp domain %.17g\n",x);abort();}I u=I(x)/16,p=1;for(int k=24;k>=1;--k)p=1+u*p/k;p=p+I(-0x1p-79,0x1p-79);for(int k=0;k<4;k++)p=sq(p);return p;}
I ex(I x){return I(ep(x.l).l,ep(x.h).h);}
I emp(double x){if(fabs(x)>.5)return ep(x)-1;I p=1;for(int k=24;k>=2;--k)p=1+I(x)*p/k;return I(x)*p+I(-0x1p-79,0x1p-79);}
I em(I x){return I(emp(x.l).l,emp(x.h).h);}
