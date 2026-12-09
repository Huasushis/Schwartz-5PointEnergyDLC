from fractions import Fraction as Q
from five_point_boundary_wide_certificate import I,S

def fun(s,u):
    s,u=I(s),I(u);p=1+s;q=1/s-1-2*s;e=(-q*u).exp();ep=(p*u).exp()
    K=u-1+4*s*(1+2*s*u)*e
    D=1-2*s*(ep+e)
    Ku=1+4*s*(2*s-q*(1+2*s*u))*e
    Ks=4*(1+4*s*u)*e+4*s*(1+2*s*u)*(1/s**2+2)*u*e
    Du=-2*s*(p*ep-q*e)
    Ds=-2*(ep+e)-2*s*(u*ep+(1/s**2+2)*u*e)
    return K,D,Ku,Ks,Du,Ds
assert fun('.158','.993')[0].hi<0
assert fun('.155','.99')[0].hi<0
s=I('.155');assert (2*s*((1+s).exp()+(-(1/s-1-2*s)*I('.99')).exp())).hi<S
s=I('.155','.158');u=I('.993','1');_,_,ku,ks,du,ds=fun(s,u)
assert ku.lo>0 and (ds-du*ks/ku).hi<0
for ss,ul,uh,sign in [('.15777882923426','.99438077150208116','.99438077150208117',1),('.15777882923428','.99438077150207541','.99438077150207542',-1)]:
    assert fun(ss,ul)[0].hi<0 and fun(ss,uh)[0].lo>0
    d=fun(ss,I(ul,uh))[1];assert d.lo>0 if sign>0 else d.hi<0
s=I('.15777882923426','.15777882923428');u=I('.99438077150207541','.99438077150208117');_,_,ku,ks,du,ds=fun(s,u)
c=-ku/du;assert I('.850').hi<c.lo and c.hi<I('.851').lo
l=u/s;assert I('6.302371340488').hi<l.lo and l.hi<I('6.302371340492').lo
p=1+s;q=1/s-1-2*s;A=q*q*(2-c)-8*s*q;B=4*s*q*q
assert A.lo>0 and (B-(p+q)*A).hi<0 and (A+B*u-c*p*p*((p+q)*u).exp()).hi<0
print('PASS root and double maximum',s,u,l,c)
# Analytic convexity on small-u strip; use only 1D s-boxes and two u endpoints.
c=I('.850','.851');count=0;stack=[I('.1577','.185')]
while stack:
    s=stack.pop();count+=1;p=1+s;q=1/s-1-2*s
    A=q*q*(2-c)-8*s*q;B=4*s*q*q
    if A.lo>0 and (A-c*p*p).lo>0 and ((A+I('.4')*B)*(-I('.4')*(p+q)).exp()-c*p*p).lo>0:continue
    m=(s.lo+s.hi)//2;assert s.hi-s.lo>S//1000000
    stack.extend([I.raw(s.lo,m),I.raw(m,s.hi)])
print('PASS small-u convexity endpoint tests',count,'s boxes')
# monotone tail and large depths
assert ((I('2.3')+I('18.6')*I('.4')+I('8.6')*I('.4')**2)*(-I('5.07')*I('.4')).exp()).hi<I('1.7').lo
rr=Q(1293,1000);assert max(Q(n)/rr**(n-1) for n in (2,3,4))<Q(1851,1000)
assert Q(4)/rr>0 and Q(5,4)<rr
assert 2*(1-Q(262,1000)**2)>Q(1851,1000)
s=I('.262');p=1+s;q=1/s-1-2*s
def du(u):return p*(p*I(u)).exp()-q*(-q*I(u)).exp()
# bracket numerical stationary u by verified derivative signs
lo,hi='0.167','0.169'
assert du(lo).hi<0 and du(hi).lo>0
assert (2*s*((p*I(lo,hi)).exp()+(-q*I(lo,hi)).exp())).lo>S
print('PASS large depth and infinite tail bounds')
