"""Scaled proof of the candidate boundary for b close to 1/2.
All root/dual/coefficient checks use exact outward fixed-point intervals.
Floating-point arithmetic only supplies starting values. Assumes previous
five-point reduction and the first six shifted moment inequalities.
"""
from five_point_boundary_wide_certificate import I,S,pt
from functools import lru_cache
import math,sys,time
from root_guess import root

@lru_cache(maxsize=200000)
def epoint(j,k,x):
 X=pt(x)
 if abs(x)>=S//1000:
  e=X.exp();e1=(e-1)/X;e2=(e1-1)/X
  if not k:return e1 if j==1 else e2
  d1=(e-e1)/X;d2=(d1-e2)/X
  return d1 if j==1 else d2
 # E_j^(k)(x) = sum_{n>=0} (n+k)! / n! / (n+k+j)! * x^n
 y=I(0)
 for n in range(12,-1,-1):y=y*X+I(math.factorial(n+k))/(I(math.factorial(n))*I(math.factorial(n+k+j)))
 return y+I.raw(-1,1)
def ef(j,k,x):return I.raw(epoint(j,k,x.lo).lo,epoint(j,k,x.hi).hi)
class AD:
 __slots__=('v','d')
 def __init__(self,v,d=None):self.v=I(v);self.d=[I(0)]*3 if d is None else d
 @staticmethod
 def c(x):return x if isinstance(x,AD) else AD(x)
 def __add__(a,b):b=AD.c(b);return AD(a.v+b.v,[x+y for x,y in zip(a.d,b.d)])
 __radd__=__add__
 def __neg__(a):return AD(-a.v,[-x for x in a.d])
 def __sub__(a,b):return a+-AD.c(b)
 def __rsub__(a,b):return AD.c(b)+-a
 def __mul__(a,b):b=AD.c(b);return AD(a.v*b.v,[x*b.v+a.v*y for x,y in zip(a.d,b.d)])
 __rmul__=__mul__
 def __truediv__(a,b):b=AD.c(b);return AD(a.v/b.v,[(x*b.v-a.v*y)/b.v**2 for x,y in zip(a.d,b.d)])
 def __rtruediv__(a,b):return AD.c(b)/a
 def __pow__(a,n):return AD(a.v**n,[n*a.v**(n-1)*x for x in a.d]) if n else AD(1)
 def exp(a):v=a.v.exp();return AD(v,[v*x for x in a.d])
 def E(a,j):v=ef(j,0,a.v);der=ef(j,1,a.v);return AD(v,[der*x for x in a.d])
def fscaled(r,d,l):
 R,D,L=[AD(x,[I(int(i==j)) for j in range(3)]) for i,x in enumerate((r,d,l))]
 b=AD('.5')-D;a=R*D;v=L*D*(3-2*D)
 kk=(R*(-L*a).exp()-2*R**2*D*(L*(2*a*a-1)).exp()-b*(-L*b).exp()*(2+2*b*L*(3-2*D)*(-v).E(1)))/(b-a)
 J1=-L*R;J2=L;J3=L*R*b;J4=2*L*R**2*D;J5=L*(-2+2*D)
 ee=-4*L*R+2*L*R**2*(-L).exp()+2*L*(-L/2).exp()+2*J1**2*(J1*D).E(2)+2*(-L/2).exp()*J2**2*(J2*D).E(2)+4*J3**2*(J3*D).E(2)+(-L).exp()*J4**2*(J4*D).E(2)+(-L/2).exp()*J5**2*(J5*D).E(2)
 return kk,ee

def E1(x):return math.expm1(x)/x if abs(x)>.001 else sum(x**n/math.factorial(n+1) for n in range(10))
def E2(x):return (math.expm1(x)-x)/x**2 if abs(x)>.001 else sum(x**n/math.factorial(n+2) for n in range(10))
@lru_cache(maxsize=100000)
def guess2(dd):
 d=dd/S;b=.5-d
 def F(y):
  r,l=y;a=r*d;v=l*d*(3-2*d)
  k=(r*math.exp(-l*a)-2*r*r*d*math.exp(l*(2*a*a-1))-b*math.exp(-l*b)*(2+2*b*l*(3-2*d)*E1(-v)))/(b-a)
  j1=-l*r;j2=l;j3=l*r*b;j4=2*l*r*r*d;j5=l*(-2+2*d)
  e=-4*l*r+2*l*r*r*math.exp(-l)+2*l*math.exp(-l/2)+2*j1*j1*E2(j1*d)+2*math.exp(-l/2)*j2*j2*E2(j2*d)+4*j3*j3*E2(j3*d)+math.exp(-l)*j4*j4*E2(j4*d)+math.exp(-l/2)*j5*j5*E2(j5*d)
  return k,e
 r,l=root(F,[.14352+.25*d,9.29-14*d],tol=1e-11).x
 if not (.13<r<.25 and 7<l<10):raise ValueError((d,r,l))
 return I(str(r)),I(str(l))
def rootbox2(d, center=None, radius=(4, 50)):
 dc=pt((d.lo+d.hi)//2);r,l=guess2(dc.lo) if center is None else center;w=max(dc.lo-d.lo,d.hi-dc.hi);wr=max((radius[0]*w+1)//2,10**11);wl=max((radius[1]*w+1)//2,10**12)
 rr=I.raw(r.lo-wr,r.hi+wr);ll=I.raw(l.lo-wl,l.hi+wl)
 if rr.lo<=0 or rr.hi>I('.4').hi or ll.lo<I('6.9').lo or ll.hi>I('10').hi:return None
 F=fscaled(r,dc,l);J0=[[x.d[j] for j in (0,2)] for x in F];det=J0[0][0]*J0[1][1]-J0[0][1]*J0[1][0]
 if det.lo*det.hi<=0:return None
 inv0=[[J0[1][1]/det,-J0[0][1]/det],[-J0[1][0]/det,J0[0][0]/det]];inv=[[pt((x.lo+x.hi)//2) for x in row] for row in inv0]
 JJ=fscaled(rr,d,ll);J=[[x.d[j] for j in (0,2)] for x in JJ];Jd=[x.d[1] for x in fscaled(r,d,l)]
 Dm=[[I(int(i==j))-sum(inv[i][q]*J[q][j] for q in range(2)) for j in range(2)] for i in range(2)];width=[I.raw(-wr,wr),I.raw(-wl,wl)]
 TT=[-sum(inv[i][q]*F[q].v for q in range(2))-sum(inv[i][q]*Jd[q] for q in range(2))*(d-dc)+sum(Dm[i][j]*width[j] for j in range(2)) for i in range(2)]
 for i in range(2):
  if not width[i].lo<TT[i].lo<=TT[i].hi<width[i].hi:return None
  if not sum(max(abs(Dm[i][j].lo),abs(Dm[i][j].hi))*width[j].hi for j in range(2))<S*width[i].hi:return None
 rr=r+TT[0];ll=l+TT[1];K,E=fscaled(rr,d,ll);kr,kd,kl=K.d;er,ed,el=E.d
 if min(kr.lo,kl.lo)<=0 or (er-el*kr/kl).lo<=0:return None
 # lambda decreases strictly with delta (hence increases with b)
 if (kd*er-kr*ed).lo<=0:return None
 be=-el/(ll*kl) # beta/delta
 if be.lo<=0:return None
 b=I('.5')-d
 if (rr*d+b-I('.5')).hi>0 and d.lo>0:return None
 if rr.hi>=S:return None # a+b<1/2 for delta>0
 return rr,ll,be

def sec(u,v,n):
 # (u^n-v^n)/(u-v), also valid on diagonal
 s=I(0);w=I(1)
 for j in range(n):s=u*s+w;w=w*v
 return s
def sec2(u,v,n):
 s=I(0);p=I(1)
 for j in range(1,n):s=v*s+j*p;p=p*u
 return s

def geom(r,d):
 b=I('.5')-d;a=r*d;u=1-a;v=1-b;z=1+a*b;A=2*a*a;B=2*b*b;D0=b-a
 return b,a,u,v,z,A,B,D0

def scaled_mom(r,d,n,geo=None):
 b,a,u,v,z,A,B,D0=geo or geom(r,d)
 # Delta_n / delta^2, first-order terms cancel exactly
 return -4*n*r+2*n*I('.5')**(n-1)+2*r*r*sec2(I(1),u,n)+4*r*r*b*b*sec2(I(1),z,n)+2*sec2(I('.5'),v,n)+(2-2*d)**2*sec2(I('.5'),B,n)+2**n*r**(2*n)*d**(2*n-2)
def scaled_k(r,d,n,geo=None):
 b,a,u,v,z,A,B,D0=geo or geom(r,d)
 ha=r*u**(n-1)-2**n*r**(2*n)*d**(2*n-1)
 hb=2*b*v**(n-1)+2*b*b*(3-2*d)*sec(v,B,n-1)
 return (ha-hb)/D0
