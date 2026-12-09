"""Verified boundary via polynomial coefficients and sign variation. Floating-point arithmetic only supplies starting values; proof checks use outward fixed-point intervals.
Assumes the earlier five-point classification, a<.143675, ab<.033, and Gaussian local-minimum strip [6.88616081062,8.1]."""
from decimal import Decimal as D, getcontext, ROUND_FLOOR, ROUND_CEILING
from functools import lru_cache
getcontext().prec=40
S=10**24
DS=D(S)
# Integer fixed-point intervals with outward rounding.
class I:
 __slots__=('lo','hi')
 def __init__(self,l,h=None):
  if isinstance(l,I):self.lo,self.hi=l.lo,l.hi;return
  self.lo=int((D(str(l))*DS).to_integral_value(rounding=ROUND_FLOOR));self.hi=int((D(str(l if h is None else h))*DS).to_integral_value(rounding=ROUND_CEILING))
 @staticmethod
 def raw(lo,hi):
  a=object.__new__(I);a.lo,a.hi=lo,hi;return a
 def __add__(a,b):
  if not isinstance(b,I):b=I(b)
  return I.raw(a.lo+b.lo,a.hi+b.hi)
 __radd__=__add__
 def __neg__(a):return I.raw(-a.hi,-a.lo)
 def __sub__(a,b):return a+-I(b)
 def __rsub__(a,b):return I(b)+-a
 def __mul__(a,b):
  if not isinstance(b,I):b=I(b)
  x=(a.lo*b.lo,a.lo*b.hi,a.hi*b.lo,a.hi*b.hi);return I.raw(min(x)//S,-(-max(x)//S))
 __rmul__=__mul__
 def __truediv__(a,b):
  b=I(b);assert b.lo*b.hi>0
  return a*I.raw(S*S//b.hi,-(-S*S//b.lo))
 def __rtruediv__(a,b):return I(b)/a
 def __pow__(a,n):
  if n==0:return I(1)
  if n%2:return I.raw(a.lo**n//S**(n-1),-(-a.hi**n//S**(n-1)))
  return I.raw((0 if a.lo<=0<=a.hi else min(abs(a.lo),abs(a.hi)))**n//S**(n-1),-(-max(abs(a.lo),abs(a.hi))**n//S**(n-1)))
 def exp(a):return I.raw(expb(a.lo)[0],expb(a.hi)[1])
 def __repr__(a):return str((a.lo/S,a.hi/S))
@lru_cache(maxsize=200000)
def expb(x):
 # Scale |x/S|<=32 to |y|<=1. The degree-28 Taylor remainder is < 3/29! < 1/S.
 assert abs(x)<=32*S
 y=I.raw(x//32,-((-x)//32)); p=I(1)
 for j in range(28,0,-1): p=1+y*p/j
 p=p+I.raw(-1,1);assert p.lo>0
 for j in range(5):p=p**2
 return p.lo,p.hi

def pt(x):return I.raw(x,x)
def h(x,l):return x*(-l*x).exp()-2*x*x*(l*(2*x*x-1)).exp()
def hx(x,l):return (1-l*x)*(-l*x).exp()-4*x*(1+2*l*x*x)*(l*(2*x*x-1)).exp()
def hl(x,l):return -x*x*(-l*x).exp()-2*x*x*(2*x*x-1)*(l*(2*x*x-1)).exp()
def K(a,b,l):return (h(a,l)-h(b,l))/(b-a)
def Ka(a,b,l):return (hx(a,l)+K(a,b,l))/(b-a)
def Kb(a,b,l):return (-hx(b,l)-K(a,b,l))/(b-a)
def Kl(a,b,l):return (hl(a,l)-hl(b,l))/(b-a)
def P(a,b,l):return 2*(-l*a).exp()+2*(-l*b).exp()+4*(l*a*b).exp()+(l*(2*a*a-1)).exp()+(l*(2*b*b-1)).exp()
def Delta(a,b,l):return P(a,b,l)-P(I(0),I('.5'),l)
def Delta_l(a,b,l):
 return -2*a*(-l*a).exp()-2*b*(-l*b).exp()+4*a*b*(l*a*b).exp()+(2*a*a-1)*(l*(2*a*a-1)).exp()+(2*b*b-1)*(l*(2*b*b-1)).exp()+I('1.5')*(-l/2).exp()+(-l).exp()
def grad(a,b,l):
 z=(l*a*b).exp()
 return -(-l*a).exp()+2*b*z+2*a*(l*(2*a*a-1)).exp(),-(-l*b).exp()+2*a*z+2*b*(l*(2*b*b-1)).exp()
def hessian(a,b,l):
 def diag(a,b):return 2*l*l*(-l*a).exp()+4*b*b*l*l*(l*a*b).exp()+(4*l+16*a*a*l*l)*(l*(2*a*a-1)).exp()
 return diag(a,b),diag(b,a),4*l*(1+l*a*b)*(l*a*b).exp()
import math,sys,time
from root_guess import root
@lru_cache(maxsize=100000)
def guess(b):
 B=b/S
 def H(x,l):return x*math.exp(-l*x)-2*x*x*math.exp(l*(2*x*x-1))
 def Pn(a,b,l):return 2*math.exp(-l*a)+2*math.exp(-l*b)+4*math.exp(l*a*b)+math.exp(l*(2*a*a-1))+math.exp(l*(2*b*b-1))
 a0=.14367432*(.5-B)/(.5-.14367432)*math.exp(-4*(B-.14367432)); l0=6.9422+2.35*((B-.14367432)/(.5-.14367432))**2
 a,l=root(lambda x:[(H(x[0],x[1])-H(B,x[1]))/(B-x[0]),Pn(x[0],B,x[1])-Pn(0,.5,x[1])],[a0,l0],tol=1e-11).x
 if not (0<a<B and 6.9<l<8.1):raise ValueError((B,a,l))
 return I(str(a)),I(str(l))
def root_box(b, center=None, radius=(4, 16)):
 bc=pt((b.lo+b.hi)//2);a,l=guess(bc.lo) if center is None else center;d=max(bc.lo-b.lo,b.hi-bc.hi);da=max((radius[0]*d+1)//2,10**10);dl=max((radius[1]*d+1)//2,10**11)
 aa=I.raw(a.lo-da,a.hi+da);ll=I.raw(l.lo-dl,l.hi+dl)
 if aa.lo<=0 or aa.hi>=b.lo or ll.lo<I('6.9').lo or ll.hi>I('8.1').hi:return None
 j=[[Ka(a,bc,l),Kl(a,bc,l)],[2*l*grad(a,bc,l)[0],Delta_l(a,bc,l)]];det=j[0][0]*j[1][1]-j[0][1]*j[1][0]
 if det.lo*det.hi<=0:return None
 inv0=[[j[1][1]/det,-j[0][1]/det],[-j[1][0]/det,j[0][0]/det]];inv=[[pt((x.lo+x.hi)//2) for x in rr] for rr in inv0]
 J=[[Ka(aa,b,ll),Kl(aa,b,ll)],[2*ll*grad(aa,b,ll)[0],Delta_l(aa,b,ll)]];Jb=[Kb(a,b,l),2*l*grad(a,b,l)[1]];F=[K(a,bc,l),Delta(a,bc,l)]
 Dm=[[I(int(i==j))-sum(inv[i][r]*J[r][j] for r in range(2)) for j in range(2)] for i in range(2)];width=[I.raw(-da,da),I.raw(-dl,dl)]
 TT=[-sum(inv[i][r]*F[r] for r in range(2))-sum(inv[i][r]*Jb[r] for r in range(2))*(b-bc)+sum(Dm[i][j]*width[j] for j in range(2)) for i in range(2)]
 for i in range(2):
  if not (width[i].lo<TT[i].lo<=TT[i].hi<width[i].hi):return None
  if not sum(max(abs(Dm[i][j].lo),abs(Dm[i][j].hi))*width[j].hi for j in range(2))<S*width[i].hi:return None
 aa=a+TT[0];ll=l+TT[1];ka=Ka(aa,b,ll);kl=Kl(aa,b,ll)
 if min(ka.lo,kl.lo)<=0:return None
 da=2*ll*grad(aa,b,ll)[0];dl=Delta_l(aa,b,ll)
 if (da-dl*ka/kl).lo<=0:return None
 if max(x.hi for x in grad(aa,b,ll))>=0:return None
 be=-dl/(ll*kl)
 if be.lo<=0:return None
 zz=aa*b;sq=pt(math.isqrt(zz.hi*S)+1)
 dd=(-ll*sq).exp()-2*sq*((ll*sq**2).exp()+(ll*(2*sq**2-1)).exp())
 if dd.lo<=0:return None
 return aa,ll,be

def hpow(x,n):return x*(1-x)**(n-1)-(2*x*x)**n
def kpow(a,b,n):return (hpow(a,n)-hpow(b,n))/(b-a)
def cpow(a,b,be,n):return 2*(1-a)**n+2*(1-b)**n+4*(1+a*b)**n+(2*a*a)**n+(2*b*b)**n-6-3*I('.5')**n+be*n*kpow(a,b,n)
