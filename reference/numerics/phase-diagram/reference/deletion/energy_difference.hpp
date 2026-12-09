#pragma once
#include "interval.hpp"
I sh(I x){return (em(x)-em(-x))/2;}
I cm(I x){return 2*sq(sh(x/2));}
pair<I,I> Ffun(I s,I d,I w,I r,I m,I l){I F=0,Fl=0;
 auto add=[&](double c,I base,I diff,I arg){I eb=ex(l*base),ed=ex(l*diff),chm=cm(l*arg),ch=1+chm,shv=sh(l*arg),delta=em(l*diff)+ed*chm;F=F+c*eb*delta;Fl=Fl+c*eb*(base*delta+ed*(diff*ch+arg*shv));};
 add(4,-s,-(w-d)/(m+s),r);
 add(4,sq(s),-d,0);
 add(2,2*sq(s)-1,4*w-2*d,4*m*r);
 return {F,Fl};}
