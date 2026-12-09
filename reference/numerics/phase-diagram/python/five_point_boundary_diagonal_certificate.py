"""Candidate boundary at the diagonal. Parameter w=(b-a)^2/4 removes
coalescing divided differences. Exact intervals prove all assertions.
Assumes earlier a<s_dagger<.143675 and Gaussian local-minimum strip.
"""
from five_point_boundary_tip_certificate import AD, I,S,pt,sec,sec2
from root_guess import root
from functools import lru_cache
import math,sys,time

@lru_cache(maxsize=100000)
def CSval(j,k,x):
 # cosh(sqrt x) for j=0, sinh(sqrt x)/sqrt x for j=1.
 # x between 0 and 1/2; derivatives also bounded by geometric tail.
 assert 0<=x<=S//2
 X=pt(x);y=I(0)
 for n in range(12,-1,-1):y=y*X+I(math.factorial(n+k))/(I(math.factorial(n))*I(math.factorial(2*(n+k)+j)))
 return y+I.raw(-1,1)
def CS(j,k,x):return I.raw(CSval(j,k,x.lo).lo,CSval(j,k,x.hi).hi)
def csad(x,j):
 v=CS(j,0,x.v);dv=CS(j,1,x.v);return AD(v,[dv*y for y in x.d])
def fdiag(m,w,l):
 M,W,L=[AD(x,[I(int(i==j)) for j in range(3)]) for i,x in enumerate((m,w,l))]
 A=M*M+W;t=L*L*W;q=16*L*L*M*M*W
 c=csad(t,0);s=csad(t,1);cc=csad(q,0);ss=csad(q,1)
 K=(-L*M).exp()*(M*L*s-c)+4*M*(L*(2*A-1)).exp()*(cc+2*L*A*ss)
 E=4*(-L*M).exp()*c+4*(L*(M*M-W)).exp()+2*(L*(2*A-1)).exp()*cc-6-3*(-L/2).exp()-(-L).exp()
 return K,E
@lru_cache(maxsize=100000)
def guess(wp):
 w=wp/S;v=math.sqrt(w)
 def F(x):
  m,l=x;A=m*m+w;u=l*v;y=4*l*m*v
  S1=math.sinh(u)/u if u else 1;S2=math.sinh(y)/y if y else 1
  k=math.exp(-l*m)*(m*l*S1-math.cosh(u))+4*m*math.exp(l*(2*A-1))*(math.cosh(y)+2*l*A*S2)
  e=4*math.exp(-l*m)*math.cosh(u)+4*math.exp(l*(m*m-w))+2*math.exp(l*(2*A-1))*math.cosh(y)-6-3*math.exp(-l/2)-math.exp(-l)
  return k,e
 m,l=root(F,[.143674320655+1.8*w,6.942231279+30*w],tol=1e-11).x
 return I(str(m)),I(str(l))
def sqrt_i(x):return I.raw(math.isqrt(x.lo*S),math.isqrt(x.hi*S)+1)
def rootbox(w, center=None, radius=(6, 90)):
 wc=pt((w.lo+w.hi)//2);m,l=guess(wc.lo) if center is None else center;d=max(wc.lo-w.lo,w.hi-wc.hi);dm=max((radius[0]*d+1)//2,10**10);dl=max((radius[1]*d+1)//2,10**11)
 mm=I.raw(m.lo-dm,m.hi+dm);ll=I.raw(l.lo-dl,l.hi+dl)
 if mm.lo<I('.14').lo or mm.hi>I('.15').hi or ll.lo<I('6.9').lo or ll.hi>I('7.1').hi:return None
 F=fdiag(m,wc,l);J0=[[x.d[j] for j in (0,2)] for x in F];det=J0[0][0]*J0[1][1]-J0[0][1]*J0[1][0]
 if det.lo*det.hi<=0:return None
 iv=[[J0[1][1]/det,-J0[0][1]/det],[-J0[1][0]/det,J0[0][0]/det]];inv=[[pt((x.lo+x.hi)//2) for x in row] for row in iv]
 J=[[x.d[j] for j in (0,2)] for x in fdiag(mm,w,ll)];Jw=[x.d[1] for x in fdiag(m,w,l)]
 Dm=[[I(int(i==j))-sum(inv[i][q]*J[q][j] for q in range(2)) for j in range(2)] for i in range(2)];width=[I.raw(-dm,dm),I.raw(-dl,dl)]
 TT=[-sum(inv[i][q]*F[q].v for q in range(2))-sum(inv[i][q]*Jw[q] for q in range(2))*(w-wc)+sum(Dm[i][j]*width[j] for j in range(2)) for i in range(2)]
 for i in range(2):
  if not width[i].lo<TT[i].lo<=TT[i].hi<width[i].hi:return None
  if not sum(max(abs(Dm[i][j].lo),abs(Dm[i][j].hi))*width[j].hi for j in range(2))<S*width[i].hi:return None
 mm=m+TT[0];ll=l+TT[1];K,E=fdiag(mm,w,ll);km,kw,kl=K.d;em,ew,el=E.d
 det=km*el-kl*em
 if det.hi>=0 or kl.lo<=0:return None
 mw=(kl*ew-el*kw)/det;lw=(em*kw-km*ew)/det
 if mw.lo<=0 or lw.lo<=0:return None
 v=sqrt_i(w);aa=mm-v;bb=mm+v
 ka=km/2-v*kw;da=em/2-v*ew
 if ka.lo<=0 or (da-el*ka/kl).lo<=0:return None
 be=-el/(ll*kl)
 if be.lo<=0:return None
 z=mm*mm-w;sq=pt(math.isqrt(z.hi*S)+1)
 if ((-ll*sq).exp()-2*sq*((ll*sq**2).exp()+(ll*(2*sq**2-1)).exp())).lo<=0:return None
 return aa,bb,ll,be

def secder(u,v,n):
 s=I(0);ds=I(0);p=I(1)
 for j in range(n):ds=s+u*ds;s=u*s+p;p=p*v
 return s,ds
# polynomial K_n and d/da K_n, no division by b-a.
def kk(a,b,n):
 u=1-a;v=1-b;A=2*a*a;B=2*b*b
 s,ds=secder(u,v,n-1);ss,dss=secder(A,B,n)
 return a*s-v**(n-1)+2*(a+b)*ss,s-a*ds+2*ss+8*a*(a+b)*dss

def coeff(a,b,be,n):
 k,_=kk(a,b,n)
 return 2*(1-a)**n+2*(1-b)**n+4*(1+a*b)**n+(2*a*a)**n+(2*b*b)**n-6-3*I('.5')**n+be*n*k
