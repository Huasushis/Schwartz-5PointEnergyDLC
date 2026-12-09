from five_point_boundary_wide_certificate import I,S
def kk(x,l,order=0):
 e=(-l*x).exp();ee=(l*(2*x*x-1)).exp();z=l*x
 if order==0:return (z-1)*e+4*x*(1+2*l*x*x)*ee
 if order==1:return l*(2-z)*e+(4+40*l*x*x+32*l*l*x**4)*ee
 if order==2:return l*l*(z-3)*e+(96*l*x+288*l*l*x**3+128*l**3*x**5)*ee
 if order==3:return l**3*(4-z)*e+(96*l+1248*l*l*x*x+1792*l**3*x**4+512*l**4*x**6)*ee

def delta(s,l):
 return 4*(-s*l).exp()+4*(s*s*l).exp()+2*((2*s*s-1)*l).exp()-6-3*(-l/2).exp()-(-l).exp()
def delta_l(s,l):
 return -4*s*(-l*s).exp()+4*s*s*(l*s*s).exp()+2*(2*s*s-1)*(l*(2*s*s-1)).exp()+I('1.5')*(-l/2).exp()+(-l).exp()
def kl(s,l):
 return s*(2-l*s)*(-l*s).exp()+4*s*(2*s*s+(2*s*s-1)*(1+2*l*s*s))*(l*(2*s*s-1)).exp()
def ds(s,l):return l*(-4*(-s*l).exp()+8*s*(s*s*l).exp()+8*s*((2*s*s-1)*l).exp())
s0=I('0.14367432065510','0.14367432065513') # narrowed exact enclosure of s0 at the root, via L endpoints below
L=I('6.9422312794580','6.9422312794585')
B0=I('0.197271094034','0.197271094039')
def critical():
 # two endpoint roots bracketed; K increases in s, Delta along its root decreases in lambda.
 for l,lo,hi,sgn in [('6.9422312794580','0.1436743206551200','0.1436743206551203',1),('6.9422312794585','0.1436743206551098','0.1436743206551102',-1)]:
  l=I(l);s=I(lo,hi);assert kk(I(lo),l).hi<0 and kk(I(hi),l).lo>0,(s,l,kk(I(lo),l),kk(I(hi),l));d=delta(s,l);assert (d.lo>0 if sgn==1 else d.hi<0),d
 assert kk(I.raw(s0.lo,s0.lo),L).hi<0 and kk(I.raw(s0.hi,s0.hi),L).lo>0
 k_s=kk(s0,L,1);k_l=kl(s0,L);assert k_s.lo>0
 assert (delta_l(s0,L)-ds(s0,L)*k_l/k_s).hi<0
 beta=-delta_l(s0,L)/(L*k_l);assert B0.lo<=beta.lo<=beta.hi<=B0.hi,beta
 print('critical enclosure',s0,L,beta,flush=True)


critical()
for n in range(1,20):
    dn=4*(1-s0)**n+4*(1+s0*s0)**n+2*(2*s0*s0)**n-6-3*I('.5')**n
    Kn=4*s0-1 if n==1 else (n*s0-1)*(1-s0)**(n-2)+4*n*s0*(2*s0*s0)**(n-1)
    cn=dn+B0*n*Kn
    assert (cn.hi<0 if 6<=n<=9 else cn.lo>0),(n,cn)
assert (4*(1+s0*s0)**20-6-3*I('.5')**20).lo>0
assert (20*s0).lo>S
print('PASS diagonal support: 19 coefficients and tail')
