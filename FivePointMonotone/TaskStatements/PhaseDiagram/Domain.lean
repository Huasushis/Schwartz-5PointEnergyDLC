import FivePointMonotone.TaskStatements.PhaseDiagram.Basic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

open scoped BigOperators ContDiff ENNReal Topology
open Filter MeasureTheory Set

namespace FivePointMonotone.PhaseDiagram.Domain

noncomputable section

abbrev Param := ℝ × ℝ

def triangle (p : Param) : Prop := DepthDomain p.1 p.2
def domain : Set Param := {p | triangle p}
def square (s : ℝ) : Param := (s, s)
def endpoint : Param := (0, 1 / 2)
def offDiagonal : Set Param := {p | p.1 < p.2}
def z (p : Param) : ℝ := p.1 * p.2
def w (p : Param) : ℝ := (p.2 - p.1)^2 / 4

def gaussian (l t : ℝ) : ℝ := Real.exp (l * t)
def distanceGaussian (l r : ℝ) : ℝ := gaussian l (1 - r / 2)
def twoDistanceGaussians (l k u v r : ℝ) : ℝ :=
  u * distanceGaussian l r + v * distanceGaussian k r

def familyEnergy (f : ℝ → ℝ) (p : Param) : ℝ := Foundation.depthEnergy f p.1 p.2
def energyAt (l : ℝ) : Param → ℝ := familyEnergy (gaussian l)
def gap (l : ℝ) (p : Param) : ℝ := energyAt l p - energyAt l endpoint
def radial (s l : ℝ) : ℝ :=
  gaussian l (-s) - 2 * s * (gaussian l (s^2) + gaussian l (2 * s^2 - 1))
def h (l x : ℝ) : ℝ := x * gaussian l (-x) - 2 * x^2 * gaussian l (2 * x^2 - 1)
def k (l x : ℝ) : ℝ :=
  (l * x - 1) * gaussian l (-x) + 4 * x * (1 + 2 * l * x^2) * gaussian l (2 * x^2 - 1)

/-- Continuous signed difference quotient, including the diagonal. -/
def kernel (l : ℝ) (p : Param) : ℝ :=
  if p.1 = p.2 then k l p.1 else (h l p.1 - h l p.2) / (p.2 - p.1)

def dA (F : Param → ℝ) (p : Param) : ℝ := deriv (fun a => F (a, p.2)) p.1
def dB (F : Param → ℝ) (p : Param) : ℝ := deriv (fun b => F (p.1, b)) p.2

def momentAt (n : ℕ) (p : Param) : ℝ := familyEnergy (fun t => (1 + t)^n) p
def shiftedMoment (n : ℕ) (p : Param) : ℝ := momentAt n p - momentAt n endpoint
def powerSum (n : ℕ) (u v : ℝ) : ℝ :=
  ∑ j ∈ Finset.range n, u^(n-1-j) * v^j

def momentKernel (n : ℕ) (p : Param) : ℝ :=
  p.1 * powerSum (n-1) (1-p.1) (1-p.2) - (1-p.2)^(n-1) +
    2*(p.1+p.2)*powerSum n (2*p.1^2) (2*p.2^2)

def radialMoment (n : ℕ) (s : ℝ) : ℝ :=
  (1-s)^(n-1) - 2*s*((1+s^2)^(n-1)+(2*s^2)^(n-1))

def coeff (n : ℕ) (p : Param) (beta : ℝ) : ℝ :=
  shiftedMoment n p + beta * n * momentKernel n p

def squareAlpha (s l : ℝ) : ℝ :=
  deriv (fun x => gap x (square s)) l / (l * deriv (radial s) l)

def boundaryBeta (p : Param) (l : ℝ) : ℝ :=
  -(deriv (fun x => gap x p) l) / (l * deriv (fun x => kernel x p) l)

def squareCritical (s l : ℝ) : Prop :=
  s ∈ Icc (15095585984 / 10^11) (15095585986 / 10^11) ∧
  l ∈ Icc (688616081062 / 10^11) (688616081064 / 10^11) ∧
  radial s l = 0 ∧ gap l (square s) = 0

def diagonalCritical (s l : ℝ) : Prop :=
  s ∈ Icc (14367432065510 / 10^14) (14367432065513 / 10^14) ∧
  l ∈ Icc (69422312794580 / 10^13) (69422312794585 / 10^13) ∧
  k l s = 0 ∧ gap l (square s) = 0

def realizable : Set Param :=
  {p | triangle p ∧ ∃ V, Foundation.PositiveHalfline V ∧
    IsGlobalDepthMinimizer V p.1 p.2}

def uniqueSphereClass (V : ℝ → ℝ) (p : Param) : Prop :=
  ∀ X : Config, Valid X →
    (IsMinimizer (pullbackPotential V) X ↔ Congruent X (depthConfig p.1 p.2))

def isMinOn (f : ℝ → ℝ) (Ω : Set Param) (p : Param) : Prop :=
  p ∈ Ω ∧ ∀ q ∈ Ω, familyEnergy f p ≤ familyEnergy f q

def uniqueMinOn (f : ℝ → ℝ) (Ω : Set Param) (p : Param) : Prop :=
  ∀ q, isMinOn f Ω q ↔ q = p

def constrained (Ω : Set Param) (u : ℝ) : Set Param := Ω ∩ {p | z p ≤ u}
def fiber (u : ℝ) : Set Param := domain ∩ {p | z p = u}

def boundaryCandidate (s : ℝ) (p : Param) : Prop :=
  0 < p.1 ∧ p.1 < p.2 ∧ p.1 + p.2 < 1 / 2 ∧ p.1 < s ∧ z p < 33 / 1000

def boundaryRoot (p : Param) (l : ℝ) : Prop :=
  0 < l ∧ kernel l p = 0 ∧ gap l p = 0

def exteriorCandidate (s : ℝ) (p : Param) : Prop :=
  0 < p.1 ∧ p.1 < p.2 ∧ p.2 < 1 / 2 ∧ p.1 < s ∧ z p < 33 / 1000

def interiorBand (s : ℝ) (A : ℝ → ℝ) : Set Param :=
  {p | 0 < p.1 ∧ p.1 < p.2 ∧
    (p.2 ≤ s ∨ (s < p.2 ∧ p.2 < 1 / 2 ∧ p.1 < A p.2))}

def expectedDomain (s t : ℝ) (A : ℝ → ℝ) : Set Param :=
  {endpoint} ∪ (square '' Ioc 0 s) ∪ interiorBand t A

def boundaryCurve (s l : ℝ) (A L : ℝ → ℝ) (lT : ℝ) : Prop :=
  0 < s ∧ s < 1 / 2 ∧ 0 < l ∧ l < lT ∧
  ContinuousOn A (Ico s (1 / 2)) ∧ ContinuousOn L (Ico s (1 / 2)) ∧
  StrictMonoOn L (Ico s (1 / 2)) ∧ A s = s ∧ L s = l ∧
  Tendsto A (𝓝[<] (1 / 2)) (𝓝 0) ∧ Tendsto L (𝓝[<] (1 / 2)) (𝓝 lT) ∧
  ∀ b ∈ Ioo s (1 / 2), boundaryCandidate s (A b, b) ∧ boundaryRoot (A b, b) (L b)

def uniqueBoundaryRoots (s : ℝ) (A L : ℝ → ℝ) : Prop :=
  ∀ a b l, (boundaryCandidate s (a,b) ∧ boundaryRoot (a,b) l) ↔
    (b ∈ Ioo s (1 / 2) ∧ a = A b ∧ l = L b)

def hasTwoGaussianRealization (p : Param) : Prop :=
  ∃ l k u v : ℝ, 0 < l ∧ l < k ∧ 0 < u ∧ 0 < v ∧
    Foundation.PositiveHalfline (twoDistanceGaussians l k u v) ∧
    uniqueSphereClass (twoDistanceGaussians l k u v) p

def hasOneGaussianRealization (p : Param) : Prop :=
  ∃ l > 0, Foundation.PositiveHalfline (distanceGaussian l) ∧
    uniqueSphereClass (distanceGaussian l) p

def endpointSpectrum (l : ℝ) (V : ℝ → ℝ) : Prop :=
  ∃ c₀ c₁ : ℝ, 0 ≤ c₀ ∧ 0 < c₁ ∧
    ∀ x > 0, V x = c₀ + c₁ * distanceGaussian l x

def realizesBothEndpointClasses (l s : ℝ) : Prop :=
  Foundation.PositiveHalfline (distanceGaussian l) ∧
  ∀ X : Config, Valid X →
    (IsMinimizer (pullbackPotential (distanceGaussian l)) X ↔
      Congruent X tbp ∨ Congruent X (depthConfig s s))

/-- The exact realizable region and its boundary, including rigidity of the realizing potentials. -/
def exactDomainAt (s l t m : ℝ) (A L : ℝ → ℝ) (lT : ℝ) : Prop :=
  (∃! q : Param, squareCritical q.1 q.2) ∧ (∃! q : Param, diagonalCritical q.1 q.2) ∧
  squareCritical s l ∧ diagonalCritical t m ∧
  boundaryCurve t m A L lT ∧ uniqueBoundaryRoots t A L ∧
  realizable = expectedDomain s t A ∧
  (∀ p ∈ interiorBand t A, hasTwoGaussianRealization p) ∧
  (∀ x ∈ Ioo 0 s, hasOneGaussianRealization (square x)) ∧
  realizesBothEndpointClasses l s ∧
  (∀ V, Foundation.PositiveHalfline V → IsGlobalDepthMinimizer V s s → endpointSpectrum l V) ∧
  (realizable ∩ Set.range square) \ closure (realizable ∩ offDiagonal) = square '' Ioc t s

def ExactRealizableDomain : Prop :=
  ∃ (s l t m : ℝ) (A L : ℝ → ℝ) (lT : ℝ), exactDomainAt s l t m A L lT

def SphericalReduction : Prop :=
  ∀ V, Foundation.PositiveHalfline V →
    (∀ p : Param, triangle p →
      (IsGlobalDepthMinimizer V p.1 p.2 ↔ isMinOn (pullbackPotential V) domain p) ∧
      (isMinOn (pullbackPotential V) domain p → Main.BoundaryShapes p.1 p.2)) ∧
    ∀ X, Valid X → IsMinimizer (pullbackPotential V) X →
      ∃ q, isMinOn (pullbackPotential V) domain q ∧ Congruent X (depthConfig q.1 q.2)

/-- Matching the spherical theorem already proved in DLC to the ordered two-depth parameters. -/
def a01Spec : Prop := Main.PositiveHalfLineClassification → Foundation.CoreIdentities →
  DepthIdentifiability → SphericalReduction ∧ DepthIdentifiability

def gaussianSpectrum (V : ℝ → ℝ) (nu : Measure ℝ) : Prop :=
  nu (Iio 0) = 0 ∧ nu (Ioi 0) ≠ 0 ∧
  (∀ t < 1, ∀ n : ℕ, Integrable (fun l => l ^ n * gaussian l t) nu) ∧
  ∀ t < 1, pullbackPotential V t = ∫ l, gaussian l t ∂nu

def SpectralRepresentation : Prop :=
  ∀ V, Foundation.PositiveHalfline V → ∃ nu : Measure ℝ, gaussianSpectrum V nu

def StationarySpectrum : Prop :=
  ∀ V (nu : Measure ℝ), gaussianSpectrum V nu → ∀ p,
    isMinOn (pullbackPotential V) domain p →
    dA (familyEnergy (pullbackPotential V)) p = 0 ∧
    dB (familyEnergy (pullbackPotential V)) p = 0 ∧
    (∫ l, gap l p ∂nu) ≤ 0 ∧
    (p.1 < p.2 → (∫ l, l * kernel l p ∂nu) = 0) ∧
    (p.1 = p.2 → (∫ l, l * radial p.1 l ∂nu) = 0)

def a02Spec : Prop := SpectralRepresentation
def MoreThanSignChanges (a : ℕ → ℝ) (r : ℕ) : Prop :=
  ∃ f : Fin (r + 2) → ℕ, StrictMono f ∧
    ∀ i : Fin (r+1), a (f i.castSucc) * a (f i.succ) < 0

def OnlyPositiveDoubleRootSupport (F : ℝ → ℝ) (x : ℝ) : Prop :=
  ∀ t > 0, 0 ≤ F t ∧ (F t = 0 ↔ t = x)

/-- The sign argument used for all Gaussian supports. The first nonzero coefficient is positive. -/
def PowerSeriesSupport : Prop :=
  ∀ (F : ℝ → ℝ) (a : ℕ → ℝ) (j : ℕ) (x : ℝ),
    (∀ t, HasSum (fun n : ℕ => a n * t^n) (F t)) →
    (∀ i < j, a i = 0) → 0 < a j → ¬ MoreThanSignChanges a 2 →
    0 < x → F x = 0 → deriv F x = 0 → OnlyPositiveDoubleRootSupport F x

def ExponentialFourTermZeros : Prop :=
  ∀ (c u : Fin 4 → ℝ), StrictMono u → (∀ i, c i ≠ 0) →
    let F := fun x : ℝ => ∑ i, c i * Real.exp (u i * x)
    ∀ x₁ x₂ x₃, x₁ < x₂ → x₂ < x₃ → F x₁ = 0 → F x₂ = 0 → F x₃ = 0 →
      (∀ y, F y = 0 → y = x₁ ∨ y = x₂ ∨ y = x₃) ∧
      deriv F x₁ ≠ 0 ∧ deriv F x₂ ≠ 0 ∧ deriv F x₃ ≠ 0

def a04Spec : Prop := PowerSeriesSupport ∧ ExponentialFourTermZeros

def LowDegreeMoments : Prop :=
  ∀ p, triangle p → ∀ n : ℕ, 1 ≤ n → n ≤ 6 → 0 ≤ shiftedMoment n p

def MomentMixing : Prop :=
  ∀ V (nu : Measure ℝ), gaussianSpectrum V nu →
    ∃ c : ℕ → ℝ, (∀ n, 0 < c n) ∧
      (∀ p, triangle p → HasSum (fun n => c n * shiftedMoment n p)
        (familyEnergy (pullbackPotential V) p - familyEnergy (pullbackPotential V) endpoint)) ∧
      c 7 ^ 2 ≤ (8/7) * c 6 * c 8 ∧
      c 7 ≤ (114/100) * (2*c 6+c 9)/3 ∧ c 8 ≤ (114/100) * (c 6+2*c 9)/3

def a05Spec : Prop := LowDegreeMoments ∧ MomentMixing

def PolynomialExpansion : Prop :=
  (∀ p beta l, triangle p →
    HasSum (fun n : ℕ => if n = 0 then 0 else coeff n p beta * l^n / n.factorial)
      (Real.exp l * (gap l p + beta * l * kernel l p))) ∧
  ∀ s l, HasSum (fun n : ℕ => if n = 0 then 0 else
    n * radialMoment n s * l^n / n.factorial) (Real.exp l * l * radial s l)

def a06Spec : Prop := PolynomialExpansion ∧
  Continuous (fun p : ℝ × Param => kernel p.1 p.2) ∧
  ∀ l x, HasDerivAt (h l) (-(k l x)) x

def SquareCalibration (s l : ℝ) : Prop :=
  let alpha := squareAlpha s l
  0 < alpha ∧ (3739/10000 : ℝ) < 2*s + alpha/2 ∧
  (∀ n : ℕ, 1 ≤ n → n ≤ 19 →
    let c := shiftedMoment n (square s) - alpha * n * radialMoment n s
    if 6 ≤ n ∧ n ≤ 10 then c < 0 else 0 < c) ∧
  6 + 3 * (1/2 : ℝ)^20 < 4 * (1+s^2)^20 ∧
  1 < 2*s*((1+s^2)/(1-s))^19 ∧
  ∀ v ∈ Icc (688616/100000) (6942232/1000000), deriv (fun x => gap x (square s)) v < 0

def n01Spec : Prop :=
  (∃! q : Param, squareCritical q.1 q.2) ∧
  ∀ s l, squareCritical s l → SquareCalibration s l

def n02Spec : Prop :=
  (∀ a ∈ Icc (1509/10000) (3739/20000),
    let b := 3739/10000 - a
    let p : Param := (a,b)
    (1-a)^5 < 2*b*(1+z p)^5 ∧ (1-b)^5 < 2*a*(1+z p)^5 ∧
    20/1000 < shiftedMoment 6 p ∧ -(3/1000) < shiftedMoment 7 p ∧
    6/1000 < shiftedMoment 8 p ∧ momentAt 8 p < momentAt 9 p) ∧
  (∀ a ∈ Icc (66/1000) (151/1000),
    let b := (33/1000)/a
    let p : Param := (a,b)
    (1-b)^5 < 2*a*(1+(33/1000 : ℝ))^5 ∧
    17/1000 < shiftedMoment 6 p ∧ -(12/1000) < shiftedMoment 7 p ∧
    -(9/1000) < shiftedMoment 8 p ∧ 26/1000 < shiftedMoment 9 p ∧
    momentAt 9 p < momentAt 10 p)

def DiagonalCalibration (s l : ℝ) : Prop :=
  let beta := boundaryBeta (square s) l
  0 < beta ∧ beta ≤ 198/1000 ∧
  (∀ n : ℕ, 1 ≤ n → n ≤ 19 →
    if 6 ≤ n ∧ n ≤ 9 then coeff n (square s) beta < 0
    else 0 < coeff n (square s) beta) ∧
  1 < 20*s ∧ 6 + 3 * (1/2 : ℝ)^20 < 4 * (1+s^2)^20 ∧
  ∀ p : Param, s ≤ p.1 → p.1 ≤ 151/1000 → p.1 ≤ p.2 → p.2 ≤ 23/100 →
    0 < beta - 2*(p.1+p.2-2*s) ∧
    ∀ n : ℕ, 2 ≤ n → n ≤ 31 →
      let G := fun q : Param => coeff n q (beta - 2*(q.1+q.2-2*s))
      0 < dA G p ∧ 0 < dB G p

def n03Spec : Prop :=
  (∃! q : Param, diagonalCritical q.1 q.2) ∧
  ∀ s l, diagonalCritical s l → DiagonalCalibration s l

def SquareSupport (s l : ℝ) : Prop :=
  OnlyPositiveDoubleRootSupport (fun x => gap x (square s) - squareAlpha s l * x * radial s x) l

def DiagonalSupport (s l : ℝ) : Prop :=
  OnlyPositiveDoubleRootSupport
    (fun x => gap x (square s) + boundaryBeta (square s) l * x * k x s) l

def LargeDiagonalExclusion (s : ℝ) (l : ℝ) : Prop :=
  ∀ V, Foundation.PositiveHalfline V → ∀ p, isMinOn (pullbackPotential V) domain p →
    p.1 ≤ s ∧ (p.1 = s → p = square s ∧ endpointSpectrum l V) ∧ z p < 33/1000

def DiagonalStripSupport (s l : ℝ) : Prop :=
  ∀ p : Param, s ≤ p.1 → p.1 ≤ 151/1000 → p.1 < p.2 → p.2 ≤ 23/100 →
    ∀ x > 0, 0 < gap x p + (boundaryBeta (square s) l - 2*(p.1+p.2-2*s)) * x * kernel x p

def CriticalSupports : Prop :=
  (∀ s l, squareCritical s l → SquareSupport s l) ∧
  ∀ s l, diagonalCritical s l → DiagonalSupport s l ∧ DiagonalStripSupport s l

def a07Spec : Prop := PowerSeriesSupport → PolynomialExpansion → n01Spec → n03Spec → CriticalSupports

def a08Spec : Prop := SpectralRepresentation → StationarySpectrum → LowDegreeMoments →
  MomentMixing → n02Spec → CriticalSupports →
  ∀ s l t v, squareCritical s l → diagonalCritical t v →
  LargeDiagonalExclusion s l ∧
  ∀ V, Foundation.PositiveHalfline V → ∀ p,
    isMinOn (pullbackPotential V) domain p → p.1 < p.2 → p ≠ endpoint → p.1 < t



def LocalArcSigns (p : Param) (l : ℝ) : Prop :=
  let beta := boundaryBeta p l
  0 < deriv (fun x => kernel x p) l ∧ 0 < beta ∧ 0 < coeff 1 p beta ∧
  ¬ MoreThanSignChanges (fun n => if n = 0 then 0 else if n < 48 then coeff n p beta else 1) 2 ∧
  ∀ n : ℕ, 48 ≤ n → 0 < coeff n p beta

def ExteriorArcSigns (p : Param) (l : ℝ) : Prop :=
  let B := fun a : ℝ => boundaryBeta p l - 2*(a-p.1)
  ∀ a, p.1 ≤ a → a ≤ p.2 → a ≤ 143675/1000000 →
    a * p.2 ≤ 33/1000 →
    (∀ n : ℕ, 2 ≤ n →
      0 ≤ B a → 0 < deriv (fun x => coeff n (x,p.2) (B x)) a) ∧
    (B a < 0 → ∀ n : ℕ, 7 ≤ n → 0 < shiftedMoment n (a,p.2))

/-- One continuous exact root chart. The chart endpoints are physical coordinates. -/
def CertifiedArc (s x y : ℝ) (A L : ℝ → ℝ) : Prop :=
  ContinuousOn A (Icc x y) ∧ ContinuousOn L (Icc x y) ∧ StrictMonoOn L (Icc x y) ∧
  ∀ b ∈ Icc x y, s < b → b < 1 / 2 →
    (0 < A b ∧ A b < b ∧ A b + b < 1 / 2 ∧ A b ≤ 151/1000 ∧
      z (A b,b) < 33/1000) ∧ boundaryRoot (A b,b) (L b) ∧
    LocalArcSigns (A b,b) (L b) ∧ ExteriorArcSigns (A b,b) (L b)

def n04Spec : Prop :=
  ∀ s l, diagonalCritical s l →
    ∃ A L : ℝ → ℝ, CertifiedArc s s (18/100) A L ∧ A s = s ∧ L s = l

def n05Spec : Prop :=
  ∀ s l, diagonalCritical s l →
    ∃ A L : ℝ → ℝ, CertifiedArc s (18/100) (32/100) A L

def n06Spec : Prop :=
  ∀ s l, diagonalCritical s l →
    ∃ A L : ℝ → ℝ, CertifiedArc s (32/100) (35/100) A L

def n07Spec : Prop :=
  ∀ s l, diagonalCritical s l →
    ∃ A L : ℝ → ℝ, CertifiedArc s (35/100) (1/2) A L ∧
      A (1/2) = 0 ∧ 0 < L (1/2)

def AxisAndDepthDerivatives : Prop :=
  ∀ V (nu : Measure ℝ), gaussianSpectrum V nu →
    let F := familyEnergy (pullbackPotential V)
    (∀ p, triangle p → 0 < dA (dA F) p ∧ 0 < dB (dB F) p ∧ 0 < dA (dB F) p) ∧
    (∀ b ∈ Ioo 0 (1/2), dB F (0,b) < 0) ∧
    (∀ x ∈ Icc 0 (1/2),
      deriv (fun s => F (square s)) x =
        -4 * (∫ l, l * radial x l ∂nu))

def a03Spec : Prop := StationarySpectrum ∧ AxisAndDepthDerivatives

def productEnergy (l u b : ℝ) : ℝ := energyAt l (u/b,b)

def GaussianShape : Prop :=
  ∀ l > 0, ∃ c ∈ Ioo 0 (1/2),
    k l c = 0 ∧ StrictMonoOn (h l) (Ioo 0 c) ∧ StrictAntiOn (h l) (Ioo c (1/2)) ∧
    (∀ x ∈ Ioo 0 (1/2), k l x = 0 ↔ x = c) ∧
    uniqueMinOn (gaussian l) (fiber 0) endpoint ∧
    (∀ u ∈ Icc (c^2) (1/4), uniqueMinOn (gaussian l) (fiber u) (square (Real.sqrt u))) ∧
    ∃ a : ℝ → ℝ,
      ContinuousOn a (Ioo c (1/2)) ∧ StrictAntiOn a (Ioo c (1/2)) ∧
      StrictAntiOn (fun b => a b*b) (Ioo c (1/2)) ∧
      Tendsto a (𝓝[<] (1/2)) (𝓝 0) ∧
      Tendsto (fun b => a b*b) (𝓝[>] c) (𝓝 (c^2)) ∧
      (∀ b ∈ Ioo c (1/2), 0 < a b ∧ a b < c ∧ h l (a b) = h l b ∧
        uniqueMinOn (gaussian l) (fiber (a b*b)) (a b,b) ∧
        0 < deriv (h l) (a b) ∧ deriv (h l) b < 0 ∧
        0 < deriv (deriv (productEnergy l (a b*b))) b) ∧
      ∀ u ∈ Ioo 0 (c^2), ∃ b ∈ Ioo c (1/2), a b*b = u

def softIndexDomain : Set Param := {p | 0 < p.1 ∧ p.1 < p.2 ∧ p.1+p.2 < 1/2}

def SoftIndexTheory : Prop :=
  ∃ L : Param → ℝ,
    (∀ p ∈ softIndexDomain, 0 < L p ∧ kernel (L p) p = 0 ∧
      0 < deriv (fun l => kernel l p) (L p) ∧
      (∀ x > 0, (kernel x p = 0 ↔ x = L p) ∧ (kernel x p < 0 ↔ x < L p)) ∧
      uniqueMinOn (gaussian (L p)) (fiber (z p)) p) ∧
    (∀ b, StrictAntiOn (fun a => L (a,b)) {a | (a,b) ∈ softIndexDomain})

def a09Spec : Prop := ExponentialFourTermZeros → GaussianShape ∧ SoftIndexTheory

def CurveSeparation (s : ℝ) (A L : ℝ → ℝ) : Prop :=
  ∀ b ∈ Ioo s (1/2),
    OnlyPositiveDoubleRootSupport
      (fun x => gap x (A b,b) + boundaryBeta (A b,b) (L b) * x * kernel x (A b,b)) (L b) ∧
    ∀ a, A b < a → exteriorCandidate s (a,b) →
      ∃ beta : ℝ, ∀ x > 0, 0 < gap x (a,b) + beta * x * kernel x (a,b)

def BoundaryTheory : Prop :=
  ∀ s l, diagonalCritical s l → ∃ A L : ℝ → ℝ, ∃ lT,
    boundaryCurve s l A L lT ∧ CurveSeparation s A L

def a10Spec : Prop := PowerSeriesSupport → PolynomialExpansion → LowDegreeMoments →
  SoftIndexTheory → (∀ s l, diagonalCritical s l → DiagonalStripSupport s l) →
  n04Spec → n05Spec → n06Spec → n07Spec → BoundaryTheory

def softAt (l : ℝ) (p : Param) : Prop :=
  0 < l ∧ kernel l p = 0 ∧ uniqueMinOn (gaussian l) (constrained domain (z p)) p ∧ gap l p < 0 ∧
  deriv (fun u => productEnergy l u p.2) (z p) < 0 ∧
  deriv (productEnergy l (z p)) p.2 = 0 ∧
  0 < deriv (deriv (productEnergy l (z p))) p.2 ∧
  0 < deriv (fun x => deriv (productEnergy x (z p)) p.2) l

def RadialTheory : Prop :=
  ∀ s l A L lT, diagonalCritical s l → boundaryCurve s l A L lT → CurveSeparation s A L →
    (∀ p ∈ interiorBand s A, ∃ v, softAt v p) ∧
    (∀ b ∈ Ioo s (1/2), ∃ p ∈ domain, energyAt (L b) p < energyAt (L b) (A b,b)) ∧
    ∀ v > l, ∃ p ∈ domain, gap v p < 0

def a11Spec : Prop := GaussianShape → SoftIndexTheory → RadialTheory

def relativeInterior (Ω : Set Param) (p : Param) : Prop :=
  ∃ U : Set Param, IsOpen U ∧ p ∈ U ∧ domain ∩ U ⊆ Ω

def symmetricProductEnergy (l u v : ℝ) : ℝ :=
  energyAt l (Real.sqrt u * Real.exp (-v), Real.sqrt u * Real.exp v)

def OffDiagonalGaussianConstruction : Prop :=
  ∀ Ω : Set Param, IsClosed Ω → Ω ⊆ domain → ∀ p,
    0 < p.1 → p.1 < p.2 → p.2 < 1/2 → relativeInterior Ω p → ∀ l > 0,
    uniqueMinOn (gaussian l) (constrained Ω (z p)) p →
    deriv (fun u => productEnergy l u p.2) (z p) < 0 →
    deriv (productEnergy l (z p)) p.2 = 0 →
    0 < deriv (deriv (productEnergy l (z p))) p.2 →
    0 < deriv (fun x => deriv (productEnergy x (z p)) p.2) l →
    ∃ K₀ : ℝ, ∀ K > K₀, ∃ v u : ℝ, 0 < v ∧ v < K ∧ 0 < u ∧
      uniqueMinOn (fun t => gaussian v t + u / K * gaussian K (t-z p)) Ω p

def DiagonalGaussianConstruction : Prop :=
  ∀ Ω : Set Param, IsClosed Ω → Ω ⊆ domain → ∀ s ∈ Ioo 0 (1/2),
    relativeInterior Ω (square s) → ∀ l > 0,
    uniqueMinOn (gaussian l) (constrained Ω (s^2)) (square s) →
    deriv (fun u => symmetricProductEnergy l u 0) (s^2) < 0 →
    0 < deriv (deriv (symmetricProductEnergy l (s^2))) 0 →
    ∃ K₀ : ℝ, ∀ K > K₀, ∃ u > 0,
      l < K ∧ uniqueMinOn (fun t => gaussian l t + u / K * gaussian K (t-s^2)) Ω (square s)

def a12Spec : Prop := OffDiagonalGaussianConstruction ∧ DiagonalGaussianConstruction

def GaussianFamilyPhase (s l : ℝ) : Prop :=
  (∀ v ∈ Ioo 0 l, uniqueMinOn (gaussian v) domain endpoint) ∧
  (∀ q, isMinOn (gaussian l) domain q ↔ q = endpoint ∨ q = square s) ∧
  (∀ v > l, ∃ t ∈ Ioo 0 s, uniqueMinOn (gaussian v) domain (square t)) ∧
  ∀ t ∈ Ioo 0 s, ∃ v > l, uniqueMinOn (gaussian v) domain (square t)

def CoexistenceExclusion (t : ℝ) (A : ℝ → ℝ) : Prop :=
  ∀ p : Param, p ∈ realizable → p.1 < p.2 → p ≠ endpoint → p ∈ interiorBand t A

def DomainWitnesses (s l t : ℝ) (A : ℝ → ℝ) : Prop :=
  endpoint ∈ realizable ∧ realizesBothEndpointClasses l s ∧
  (∀ x ∈ Ioc 0 s, square x ∈ realizable) ∧
  (∀ x ∈ Ioo 0 s, hasOneGaussianRealization (square x)) ∧
  ∀ p ∈ interiorBand t A, p ∈ realizable ∧ hasTwoGaussianRealization p

def a13Spec : Prop := SphericalReduction → SpectralRepresentation → StationarySpectrum →
  AxisAndDepthDerivatives →
  SoftIndexTheory → RadialTheory → OffDiagonalGaussianConstruction →
  (∀ s l, squareCritical s l → SquareCalibration s l) →
  ∀ s l t m A L lT, squareCritical s l → diagonalCritical t m →
    boundaryCurve t m A L lT → CurveSeparation t A L → LargeDiagonalExclusion s l →
    (∀ V, Foundation.PositiveHalfline V → ∀ p, isMinOn (pullbackPotential V) domain p →
      p.1 < p.2 → p ≠ endpoint → p.1 < t) →
    GaussianFamilyPhase s l ∧ CoexistenceExclusion t A ∧ DomainWitnesses s l t A

def a14Spec : Prop := SphericalReduction →
  (∃! q : Param, squareCritical q.1 q.2) →
  (∃! q : Param, diagonalCritical q.1 q.2) →
  ∀ s l t m A L lT, squareCritical s l → diagonalCritical t m →
    boundaryCurve t m A L lT → CurveSeparation t A L → LargeDiagonalExclusion s l →
    CoexistenceExclusion t A → DomainWitnesses s l t A → SoftIndexTheory → RadialTheory →
    exactDomainAt s l t m A L lT



def restrictedRealizable (Ω : Set Param) : Set Param :=
  {p | ∃ V, Foundation.PositiveHalfline V ∧ isMinOn (pullbackPotential V) Ω p}

def offDiagonalClosure (Ω : Set Param) : Set Param :=
  closure (restrictedRealizable Ω ∩ offDiagonal)

def noIsolatedDiagonal (Ω : Set Param) : Prop :=
  restrictedRealizable Ω ∩ Set.range square ⊆ offDiagonalClosure Ω

def retainedClass (Ω : Set Param) (s : ℝ) : Prop :=
  IsClosed Ω ∧ Ω ⊆ domain ∧ square '' Icc 0 s ⊆ Ω ∧ noIsolatedDiagonal Ω

def stableCritical (s l : ℝ) : Prop :=
  s ∈ Icc (15777882923426/10^14) (15777882923428/10^14) ∧
  l ∈ Icc (6302371340488/10^12) (6302371340492/10^12) ∧
  radial s l = 0 ∧ k l s = 0

def softDiagonalProfile (L : ℝ → ℝ) : Prop :=
  DifferentiableOn ℝ L (Ioo 0 (158/1000)) ∧
  ∀ s ∈ Ioc 0 (158/1000),
    0 < L s ∧ k (L s) s = 0 ∧ 0 < deriv (fun l => k l s) (L s) ∧
    ∀ l > 0, k l s = 0 ↔ l = L s

def diagonalGap (l s : ℝ) (p : Param) : ℝ :=
  energyAt l p - energyAt l (square s)

def stableDeletion (s l : ℝ) : Set Param :=
  {p | triangle p ∧ diagonalGap l s p < 0}

def softDeletion (L : ℝ → ℝ) (s : ℝ) : Set Param :=
  {p | triangle p ∧ z p < s^2 ∧ diagonalGap (L s) s p < 0}

def thinStrip (s d : ℝ) : Set Param :=
  {p | triangle p ∧ 2*s < p.1+p.2 ∧ p.2-p.1 < d}

def StabilitySupportKernel (s l : ℝ) : Prop :=
  ∃ γ > 0,
    (∀ x > 0,
      k x s + γ * radial s x ≤ 0 ∧ (k x s + γ * radial s x = 0 ↔ x = l)) ∧
    (∀ t ∈ Ioc s (185/1000), ∀ x > 0, k x t + γ * radial t x < 0) ∧
    (∀ t ∈ Icc (185/1000) (262/1000), ∀ x > 0, k x t + radial t x < 0) ∧
    ∀ t ∈ Icc (262/1000) (1/2), ∀ x > 0, radial t x < 0

def hatP (s : ℝ) : ℝ := 1+s
def hatQ (s : ℝ) : ℝ := 1/s-1-2*s

def hatK (s u : ℝ) : ℝ :=
  u-1+4*s*(1+2*s*u)*Real.exp (-(hatQ s)*u)

def hatD (s u : ℝ) : ℝ :=
  1-2*s*(Real.exp (hatP s*u)+Real.exp (-(hatQ s)*u))

def stabilityGamma (s u : ℝ) : ℝ :=
  -(deriv (hatK s) u) / deriv (hatD s) u

def stabilityA (s gamma : ℝ) : ℝ := (hatQ s)^2*(2-gamma)-8*s*hatQ s
def stabilityB (s : ℝ) : ℝ := 4*s*(hatQ s)^2

def StableTailTest (u : ℝ) : ℝ :=
  2*(262/1000 : ℝ)*(Real.exp (hatP (262/1000)*u)+Real.exp (-(hatQ (262/1000))*u))

/-- The real inequalities certified on the bounded domains in D1. -/
def StabilityCalibration : Prop :=
  hatK (158/1000) (993/1000) < 0 ∧ hatK (155/1000) (99/100) < 0 ∧
  2*(155/1000 : ℝ)*(Real.exp (hatP (155/1000)) +
    Real.exp (-(hatQ (155/1000))*(99/100))) < 1 ∧
  (∀ s ∈ Icc (155/1000) (158/1000), ∀ u ∈ Icc (993/1000) 1,
    0 < deriv (hatK s) u ∧
    deriv (fun t => hatD t u) s -
      deriv (hatD s) u * deriv (fun t => hatK t u) s / deriv (hatK s) u < 0) ∧
  (∀ s l, stableCritical s l →
    let u := l*s
    let gamma := stabilityGamma s u
    let A := stabilityA s gamma
    let B := stabilityB s
    let v := hatP s + hatQ s
    gamma ∈ Ioo (850/1000) (851/1000) ∧ 0 < A ∧ B-v*A < 0 ∧
    A+B*u-gamma*(hatP s)^2*Real.exp (v*u) < 0) ∧
  (∀ s ∈ Icc (1577/10000) (185/1000), ∀ gamma ∈ Icc (850/1000) (851/1000),
    let A := stabilityA s gamma
    let B := stabilityB s
    let v := hatP s + hatQ s
    0 < A ∧ gamma*(hatP s)^2 < A ∧
    gamma*(hatP s)^2 < (A+(2/5)*B)*Real.exp (-(2/5)*v)) ∧
  (23/10 + (186/10 : ℝ)*(2/5) + (86/10)*(2/5)^2) * Real.exp (-(507/100)*(2/5)) < 17/10 ∧
  deriv StableTailTest (167/1000) < 0 ∧ 0 < deriv StableTailTest (169/1000) ∧
  ∀ u ∈ Icc (167/1000) (169/1000), 1 < StableTailTest u

def n08Spec : Prop :=
  (∃! q : Param, stableCritical q.1 q.2) ∧ StabilityCalibration

def StabilityTheory : Prop :=
  (∃! q : Param, stableCritical q.1 q.2) ∧
  ∀ s l, stableCritical s l → StabilitySupportKernel s l ∧
    ∃ L : ℝ → ℝ, softDiagonalProfile L ∧ L s = l ∧
      ∀ t ∈ Ioo 0 s, 0 < radial t (L t)

def NearDiagonal (s : ℝ) (p : Param) : Prop :=
  s^2-z p ≤ 3/10000 ∧ w p ≤ 2/10000

def NestingSign (L : ℝ → ℝ) (s : ℝ) (p : Param) : Prop :=
  diagonalGap (L s) s p ≤ 0 → deriv (fun x => diagonalGap (L x) x p) s < 0

def n09Spec : Prop :=
  ∀ t m s₀ l₀ L, diagonalCritical t m → stableCritical s₀ l₀ → softDiagonalProfile L →
    ∀ s ∈ Icc t s₀, 0 ≤ radial s (L s) →
      ∀ p, triangle p → z p < s^2 → NearDiagonal s p → NestingSign L s p

def n10Spec : Prop :=
  ∀ t m s₀ l₀ L, diagonalCritical t m → stableCritical s₀ l₀ → softDiagonalProfile L →
    ∀ s ∈ Icc t s₀, ∀ p, triangle p → s < p.2 → z p < s^2 →
      ¬ NearDiagonal s p → NestingSign L s p

def n11Spec : Prop :=
  ∀ s l L, squareCritical s l → softDiagonalProfile L →
    s ∈ Icc (15095585984919/10^14) (15095585984920/10^14) ∧
    L s ∈ Icc (659852651946710/10^14) (659852651946757/10^14) ∧
    50977/10000 < 4*((1+s^2)^80 - (1015/1000 : ℝ)^80)-6

def normalizedDifference (s : ℝ) (p : Param) (l : ℝ) : ℝ :=
  if l = 0 then deriv (fun x => -diagonalGap x s p) 0 else -diagonalGap l s p / l

def radialAlpha (s l : ℝ) (p : Param) : ℝ :=
  (deriv (fun x => -diagonalGap x s p) l) / (l * deriv (radial s) l)

def softBeta (s l : ℝ) (p : Param) : ℝ :=
  -(deriv (fun x => -diagonalGap x s p) l) / (l * deriv (fun x => k x s) l)

def RadialPointSigns (s l : ℝ) (p : Param) : Prop :=
  let a := radialAlpha s l p
  0 < a ∧ 0 < normalizedDifference s p 0 - a * radial s 0 ∧
    normalizedDifference s p (-1) - a * radial s (-1) < 0

def RadialCompetitor (s l : ℝ) (p : Param) : Prop :=
  triangle p ∧ p.1 < s ∧ s < p.2 ∧ z p < s^2 ∧
    0 < l ∧ radial s l = 0 ∧ diagonalGap l s p = 0

def n12Spec : Prop :=
  ∀ t l₀ s₀ l₁, squareCritical t l₀ → stableCritical s₀ l₁ →
    ∀ s ∈ Icc t s₀, ∀ l p, 0 ≤ k l s →
      RadialCompetitor s l p → NearDiagonal s p → RadialPointSigns s l p

def n13Spec : Prop :=
  ∀ t l₀ s₀ l₁, squareCritical t l₀ → stableCritical s₀ l₁ →
    ∀ s ∈ Icc t s₀, ∀ l p, RadialCompetitor s l p → ¬ NearDiagonal s p → RadialPointSigns s l p

def n14Spec : Prop :=
  ∀ s l L, squareCritical s l → softDiagonalProfile L → 0 < radial s (L s) → ∀ p,
    triangle p → p.1 < s → s < p.2 → z p < s^2 → diagonalGap (L s) s p = 0 →
    let beta := softBeta s (L s) p
    0 < beta ∧ z p < 15/1000 ∧
    ∀ n : ℕ, 1 ≤ n → n ≤ 79 →
      let c := momentAt n (square s) - momentAt n p + beta * n * momentKernel n (square s)
      if 5 ≤ n ∧ n ≤ 9 then c < 0 else 0 < c

def n15Spec : Prop :=
  ∀ s l, stableCritical s l →
    ENNReal.ofReal (67519204 / 2^33) ≤ volume (stableDeletion s l) ∧
    volume (stableDeletion s l) ≤ ENNReal.ofReal (67637906 / 2^33)

def n16Spec : Prop :=
  ∀ s l L, squareCritical s l → softDiagonalProfile L →
    ENNReal.ofReal (26247826 / 2^33) ≤ volume (softDeletion L s) ∧
    volume (softDeletion L s) ≤ ENNReal.ofReal (26290711 / 2^33)

def LocalStability : Prop :=
  ∀ s l, stableCritical s l → StabilitySupportKernel s l →
    ∀ V, Foundation.PositiveHalfline V → ∀ Ω : Set Param, Ω ⊆ domain →
      ∀ t ∈ Ioo 0 (1/2), relativeInterior Ω (square t) →
        isMinOn (pullbackPotential V) Ω (square t) →
        t ≤ s ∧ (t = s → endpointSpectrum l V)

def a15Spec : Prop := SpectralRepresentation → AxisAndDepthDerivatives → n08Spec →
  StabilityTheory ∧ LocalStability

def StrictNesting : Prop :=
  ∀ t m s₀ l₀ L, diagonalCritical t m → stableCritical s₀ l₀ → softDiagonalProfile L →
    ∀ x y : ℝ, t ≤ x → x < y → y ≤ s₀ →
      (∀ p, triangle p → z p < x^2 → diagonalGap (L x) x p ≤ 0 →
        p ∈ softDeletion L y) ∧
      volume (softDeletion L x) < volume (softDeletion L y)

def a16Spec : Prop := AxisAndDepthDerivatives → StabilityTheory → n09Spec → n10Spec → StrictNesting

def constrainedInteriorRealizations (Ω : Set Param) (s : ℝ) : Prop :=
  ∀ t ∈ Ioo 0 s, square t ∈ restrictedRealizable Ω ∩ offDiagonalClosure Ω

def InteriorDeletionSufficiency : Prop :=
  ∀ s l t m A L lT s₀ l₀ K,
    exactDomainAt s l t m A L lT → stableCritical s₀ l₀ →
    softDiagonalProfile K → K s₀ = l₀ → (∀ x ∈ Ioo 0 s₀, 0 < radial x (K x)) →
    ∀ e ∈ Ioc t s₀, ∀ Ω : Set Param, IsClosed Ω → Ω ⊆ domain \ softDeletion K e →
    (∀ x ∈ Ioo 0 e, relativeInterior Ω (square x)) → constrainedInteriorRealizations Ω e

def a17Spec : Prop := GaussianShape → SoftIndexTheory → a12Spec → StrictNesting →
  InteriorDeletionSufficiency

def SpectralLimitComparisons : Prop :=
  ∀ Ω : Set Param, IsClosed Ω → Ω ⊆ domain → ∀ b ∈ Ioo 0 (1/2),
  square '' Icc 0 b ⊆ Ω → ∀ t ∈ Ioc 0 b, ∀ seq : ℕ → Param,
    (∀ n, seq n ∈ restrictedRealizable Ω ∧ (seq n).1 < (seq n).2 ∧ z (seq n) ≤ b^2) →
    Tendsto seq atTop (𝓝 (square t)) →
    ∃ rho : Measure ℝ, IsProbabilityMeasure rho ∧ rho (Iio 0) = 0 ∧
      Integrable (fun l => gaussian l (t^2)) rho ∧
      0 ≤ (∫ l, radial t l ∂rho) ∧ (∫ l, k l t ∂rho) ≤ 0 ∧
      ∀ p ∈ Ω, z p < t^2 → (∫ l, normalizedDifference t p l ∂rho) ≤ 0

def a18Spec : Prop := SpectralRepresentation → SpectralLimitComparisons

/-- The sign-variation principle for a difference of ordered nonnegative Laplace integrals. -/
def LaplaceFiveBlockZeros : Prop :=
  ∀ (mu : Fin 5 → Measure ℝ) (x : Fin 6 → ℝ),
    Monotone x → (∀ i, IsFiniteMeasure (mu i)) →
    (∀ i : Fin 5, mu i ((Icc (x i.castSucc) (x i.succ))ᶜ) = 0) →
    let J (l : ℝ) := ∑ i : Fin 5, (-1 : ℝ)^(i : ℕ) * (∫ y, gaussian l y ∂mu i)
    (∀ y₁ y₂ y₃, y₁ < y₂ → y₂ < y₃ →
      J y₁ = 0 → J y₂ = 0 → J y₃ = 0 → deriv J y₃ = 0 →
      (∃ y, J y ≠ 0) →
      (∀ y, J y = 0 → y = y₁ ∨ y = y₂ ∨ y = y₃) ∧ deriv (deriv J) y₃ ≠ 0)

def a19Spec : Prop := LaplaceFiveBlockZeros

def EqualEnergyTransmission : Prop :=
  ∀ s ∈ Ioo 0 (1/2), ∀ l > 0,
  (∀ p, triangle p → z p < s^2 → diagonalGap l s p ≤ 0 → p.1 < s ∧ s < p.2) →
  (∀ b ∈ Ioc s (1/2), 0 < diagonalGap l s (s^2/b,b)) → 0 < diagonalGap l s (0,s) →
  ∀ G : Param → ℝ,
    ContinuousOn G (constrained domain (s^2)) →
    (∀ b ∈ Ioc s (1/2), StrictConvexOn ℝ (Icc 0 (s^2/b)) (fun a => G (a,b))) →
    StrictAntiOn (fun b => G (0,b)) (Icc 0 (1/2)) →
    (∀ p, triangle p → z p < s^2 → diagonalGap l s p = 0 → G p ≤ G (square s)) →
    ∀ p, triangle p → z p < s^2 → diagonalGap l s p < 0 → G p < G (square s)

def a20Spec : Prop := EqualEnergyTransmission

def NecessaryDeletions : Prop :=
  ∀ s l b v L, squareCritical s l → stableCritical b v →
    softDiagonalProfile L → L b = v → (∀ x ∈ Ioo 0 b, 0 < radial x (L x)) →
    GaussianFamilyPhase s l →
    (∀ Ω, retainedClass Ω b → stableDeletion b v ⊆ domain \ Ω) ∧
    ∀ Ω, retainedClass Ω s → softDeletion L s ⊆ domain \ Ω

def a21Spec : Prop := SpectralLimitComparisons → GaussianShape → AxisAndDepthDerivatives →
  PowerSeriesSupport → LaplaceFiveBlockZeros → EqualEnergyTransmission →
  n11Spec → n12Spec → n13Spec → n14Spec → NecessaryDeletions

def NaturalDeletionAt (b v : ℝ) : Prop :=
  let H := stableDeletion b v
  let Ω := domain \ H
  retainedClass Ω b ∧ Set.range square ∩ domain ⊆ Ω ∧
  (∀ p ∈ H, z p < b^2) ∧ restrictedRealizable Ω ∩ Set.range square = square '' Ioc 0 b ∧
  (∀ Θ, retainedClass Θ b → H ⊆ domain \ Θ) ∧
  IsLeast {a : ℝ≥0∞ | ∃ Θ, retainedClass Θ b ∧ a = volume (domain \ Θ)} (volume H)

def EndpointDeletionAt (s : ℝ) (L : ℝ → ℝ) : Prop :=
  let H := softDeletion L s
  (∀ Ω, retainedClass Ω s → H ⊆ domain \ Ω ∧ volume H < volume (domain \ Ω)) ∧
  sInf {a : ℝ≥0∞ | ∃ Ω, retainedClass Ω s ∧ a = volume (domain \ Ω)} = volume H ∧
  ∀ d > 0,
    let Ω := domain \ (H ∪ thinStrip s d)
    retainedClass Ω s ∧ restrictedRealizable Ω ∩ Set.range square = square '' Ioc 0 s ∧
    volume H ≤ volume (domain \ Ω) ∧
    volume (domain \ Ω) ≤ volume H + ENNReal.ofReal (d*(1/2-s))

def a22Spec : Prop :=
  LocalStability → GaussianShape → AxisAndDepthDerivatives → InteriorDeletionSufficiency →
  NecessaryDeletions →
  ∀ s l t m A L lT b v K, exactDomainAt s l t m A L lT → stableCritical b v →
    StabilitySupportKernel b v → softDiagonalProfile K → K b = v →
      (∀ x ∈ Ioo 0 b, 0 < radial x (K x)) → GaussianFamilyPhase s l → NaturalDeletionAt b v

def a23Spec : Prop :=
  StrictNesting → InteriorDeletionSufficiency → NecessaryDeletions →
  ∀ s l t m A L lT b v K, exactDomainAt s l t m A L lT → stableCritical b v →
    softDiagonalProfile K → K b = v → (∀ x ∈ Ioo 0 b, 0 < radial x (K x)) →
    NaturalDeletionAt b v → GaussianFamilyPhase s l → EndpointDeletionAt s K

end

end FivePointMonotone.PhaseDiagram.Domain
