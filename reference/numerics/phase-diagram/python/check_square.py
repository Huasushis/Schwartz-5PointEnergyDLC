"""Exact rational certificate for the maximum shallow depth in the five-point family.
Uses only Python standard library.  No floating point is used for decisions.
Analytic justification: see the accompanying discussion (M-2, low moments,
Bernstein representation, monotonicity/convexity, and interpolation error).
"""
from fractions import Fraction as Q
from math import factorial
from functools import lru_cache

SCALE = 10**30

def floor(x):
    return x.numerator // x.denominator

def ceil(x):
    return -floor(-x)

@lru_cache(None)
def exp_bounds(x):
    """Rational enclosure of exp(x), for |x| <= 32."""
    x = Q(x)
    y = x/32
    assert abs(y) <= 1
    p = term = Q(1)
    for j in range(1, 25):
        term = term*y/j
        p += term
    r = 3*abs(y)**25/Q(factorial(25))
    lo, hi = floor(SCALE*(p-r)), ceil(SCALE*(p+r))
    assert lo > 0
    for _ in range(5):
        lo, hi = lo*lo//SCALE, -(-hi*hi//SCALE)
    return Q(lo,SCALE), Q(hi,SCALE)

class I:
    def __init__(self, lo, hi=None):
        if isinstance(lo,I):
            assert hi is None
            self.lo,self.hi=lo.lo,lo.hi
        else:
            self.lo=Q(lo);self.hi=Q(lo if hi is None else hi)
        assert self.lo <= self.hi
    def __add__(self,b):
        b=I(b);return I(self.lo+b.lo,self.hi+b.hi)
    __radd__=__add__
    def __neg__(self):return I(-self.hi,-self.lo)
    def __sub__(self,b):return self+-I(b)
    def __rsub__(self,b):return I(b)+-self
    def __mul__(self,b):
        b=I(b);v=[self.lo*b.lo,self.lo*b.hi,self.hi*b.lo,self.hi*b.hi];return I(min(v),max(v))
    __rmul__=__mul__
    def __truediv__(self,b):
        b=I(b);assert b.lo*b.hi>0;return self*I(1/b.hi,1/b.lo)
    def __rtruediv__(self,b):return I(b)/self
    def __pow__(self,n):
        assert isinstance(n,int) and n>=0
        if n==0:return I(1)
        if n%2:return I(self.lo**n,self.hi**n)
        return I(0 if self.lo<=0<=self.hi else min(self.lo**n,self.hi**n),max(self.lo**n,self.hi**n))
    def exp(self):return I(exp_bounds(self.lo)[0],exp_bounds(self.hi)[1])
    def inside(self,a,b):return Q(a)<=self.lo<=self.hi<=Q(b)

def D(s,l):
    s,l=I(s),I(l)
    return (-l*s).exp()-2*s*((l*s**2).exp()+(l*(2*s**2-1)).exp())

def delta(s,l):
    s,l=I(s),I(l)
    return 4*(-l*s).exp()+4*(l*s**2).exp()+2*(l*(2*s**2-1)).exp()-6-3*(-l/2).exp()-(-l).exp()

def D_l(s,l):
    s,l=I(s),I(l)
    return -s*(-l*s).exp()-2*s*(s**2*(l*s**2).exp()+(2*s**2-1)*(l*(2*s**2-1)).exp())

def delta_l(s,l):
    s,l=I(s),I(l)
    return -4*s*(-l*s).exp()+4*s**2*(l*s**2).exp()+2*(2*s**2-1)*(l*(2*s**2-1)).exp()+Q(3,2)*(-l/2).exp()+(-l).exp()

def P(a,b,l):
    a,b,l=I(a),I(b),I(l)
    return 2*(-l*a).exp()+2*(-l*b).exp()+4*(l*a*b).exp()+(l*(2*a**2-1)).exp()+(l*(2*b**2-1)).exp()

def grad(a,b,l):
    a,b,l=I(a),I(b),I(l)
    return (-(-l*a).exp()+2*b*(l*a*b).exp()+2*a*(l*(2*a**2-1)).exp(),
            -(-l*b).exp()+2*a*(l*a*b).exp()+2*b*(l*(2*b**2-1)).exp())

def hessian(a,b,l):
    a,b,l=I(a),I(b),I(l)
    def diag(a,b):
        return (2*l**2*(-l*a).exp()+4*b**2*l**2*(l*a*b).exp()
                +(4*l+16*a**2*l**2)*(l*(2*a**2-1)).exp())
    return diag(a,b),diag(b,a),4*l*(1+l*a*b)*(l*a*b).exp()

# 1. Existence and uniqueness of the critical Gaussian tie in a tiny box.
L=I('6.88616081062','6.88616081064')
T=I('0.15095585984','0.15095585986')
# For the two endpoints use narrower brackets for the unique square stationary depth.
for l, lo, hi, sign in [
    (L.lo,'0.1509558598492817','0.1509558598492819',1),
    (L.hi,'0.1509558598490603','0.1509558598490605',-1),
]:
    assert D(lo,l).lo>0 and D(hi,l).hi<0
    z=delta(I(lo,hi),l)
    assert (z.lo>0 if sign==1 else z.hi<0)
assert D(T.lo,L).lo>0 and D(T.hi,L).hi<0
assert delta_l(T,L).hi<0
alpha=delta_l(T,L)/(L*D_l(T,L))
assert alpha.inside('0.144178459','0.144178463')
A=I('0.144178459','0.144178463')
print('1. critical tie and supporting slope enclosed')


for n in range(1,20):
    dn=4*(1-T)**n+4*(1+T*T)**n+2*(2*T*T)**n-6-3*I('0.5')**n
    Dn=(1-T)**(n-1)-2*T*((1+T*T)**(n-1)+(2*T*T)**(n-1))
    cn=dn-A*n*Dn
    assert (cn.hi<0 if 6<=n<=10 else cn.lo>0),(n,cn.lo,cn.hi)
assert (4*(1+T*T)**20-6-3*I('0.5')**20).lo>0
assert (2*T*((1+T*T)/(1-T))**19).lo>1
assert (2*T+A/2-I('.3739')).lo>0
assert delta_l(T,I('6.88616','6.942232')).hi<0
print('PASS square support: 19 coefficients, tail, slope, phase trial comparison')
