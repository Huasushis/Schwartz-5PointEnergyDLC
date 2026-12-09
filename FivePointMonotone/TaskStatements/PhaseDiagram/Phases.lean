import FivePointMonotone.TaskStatements.PhaseDiagram.Basic
import Mathlib.Analysis.Analytic.Basic

open Set
open scoped BigOperators

namespace FivePointMonotone.PhaseDiagram.Phases

open FivePointMonotone.Foundation
open FivePointMonotone.Main

noncomputable section

abbrev DepthPair := ℝ × ℝ
abbrev Index (n : ℕ) := Fin (n + 1)
abbrev Weights (n : ℕ) := Fin n → ℝ
abbrev Factors (n : ℕ) := Index n → ℝ

def depthSet : Set DepthPair := {p | DepthDomain p.1 p.2}

def familyEnergy (f : ℝ → ℝ) (p : DepthPair) : ℝ := depthEnergy f p.1 p.2

def MinimizesOn (P : DepthPair → ℝ) (S : Set DepthPair) (p : DepthPair) : Prop :=
  p ∈ S ∧ ∀ q ∈ S, P p ≤ P q

def partialA (P : DepthPair → ℝ) (p : DepthPair) : ℝ := deriv (fun a => P (a, p.2)) p.1

def partialB (P : DepthPair → ℝ) (p : DepthPair) : ℝ := deriv (fun b => P (p.1, b)) p.2

def PositiveHessian (P : DepthPair → ℝ) (p : DepthPair) : Prop :=
  ∀ u v : ℝ, (u, v) ≠ (0, 0) →
    0 < partialA (partialA P) p * u ^ 2 +
        2 * partialB (partialA P) p * u * v +
        partialB (partialB P) p * v ^ 2

def Representatives {k : ℕ} (V : ℝ → ℝ) (X : Fin k → Config) : Prop :=
  (∀ i, IsMinimizer (pullbackPotential V) (X i)) ∧
  (∀ i j, Congruent (X i) (X j) → i = j) ∧
  ∀ Y, IsMinimizer (pullbackPotential V) Y → ∃ i, Congruent Y (X i)

def ExactPhases (V : ℝ → ℝ) (k : ℕ) : Prop :=
  ∃ X : Fin k → Config, Representatives V X

abbrev n01Spec : Prop := FivePointMonotone.PhaseDiagram.DepthIdentifiability

def AnalyticPotential (f : ℝ → ℝ) : Prop :=
  AnalyticOnNhd ℝ f (Iio 1) ∧ ∀ t < 1,
    0 < deriv f t ∧ 0 < deriv (deriv f) t ∧ 0 < deriv (deriv (deriv f)) t

def n02Spec : Prop :=
  ∀ V, PositiveHalfline V → AnalyticPotential (pullbackPotential V)

def CoordinateCurve (f : ℝ → ℝ) (s : ℝ) (B : ℝ → ℝ) : Prop :=
  s ∈ Ioo 0 (1 / 2) ∧
  (∀ z ∈ Icc 0 (1 / 2), deriv (fun t => depthEnergy f t t) z = 0 ↔ z = s) ∧
  (∀ a ∈ Icc 0 s, B a ∈ Icc a (1 / 2) ∧
    ∀ b ∈ Icc 0 (1 / 2), partialB (familyEnergy f) (a, b) = 0 ↔ b = B a) ∧
  StrictAntiOn B (Icc 0 s) ∧
  ∀ a b, FamilyMinimizer f a b ↔
    a ∈ Icc 0 s ∧ b = B a ∧
      ∀ t ∈ Icc 0 s, depthEnergy f a (B a) ≤ depthEnergy f t (B t)

def n03Spec : Prop :=
  ∀ f, AnalyticPotential f → ∃ s B, CoordinateCurve f s B

def ExtendedCurve (f : ℝ → ℝ) (s : ℝ) (B : ℝ → ℝ) : Prop :=
  ∃ lo hi : ℝ, ∃ B' : ℝ → ℝ,
    lo < -(1 / 2) ∧ s < hi ∧
    EqOn B' B (Icc 0 s) ∧
    AnalyticOnNhd ℝ B' (Ioo lo hi) ∧
    AnalyticOnNhd ℝ (fun a => depthEnergy f a (B' a)) (Ioo lo hi) ∧
    deriv (fun a => depthEnergy f a (B' a)) (-(1 / 2)) < 0

def n04Spec : Prop :=
  ∀ f s B, AnalyticPotential f → CoordinateCurve f s B → ExtendedCurve f s B

def FiniteResult : Prop :=
  ∀ V, PositiveHalfline V → ∃ n : ℕ, ExactPhases V (n + 1)

def n05Spec : Prop :=
  PositiveHalfLineClassification → n01Spec → n02Spec → n03Spec → n04Spec → FiniteResult

structure Scales (n : ℕ) where
  r : ℝ
  alpha : Factors n
  beta : Factors n
  rLarge : 4000 ≤ r
  rCount : 3 * ((n : ℝ) + 2) ≤ r
  alpha_mem : ∀ i, alpha i ∈ Icc (1 / 2) 2
  beta_mem : ∀ i, beta i ∈ Icc (1 / 2) 2

variable {n : ℕ}

def base (s : Scales n) : ℝ := Real.exp s.r

def bigExponent (s : Scales n) : ℝ := base s ^ (8 * (n + 1) + 4)

def baseLow (s : Scales n) (i : Index n) : ℝ := base s ^ (4 * (i.val + 1))

def baseHigh (s : Scales n) (i : Index n) : ℝ :=
  base s ^ (8 * (n + 1) + 4 - 4 * (i.val + 1) + 1)

def low (s : Scales n) (i : Index n) : ℝ := s.alpha i * baseLow s i

def high (s : Scales n) (i : Index n) : ℝ := s.beta i * baseHigh s i

def coefficient (c : Weights n) (i : Index n) : ℝ :=
  if h : 0 < i.val then c ⟨i.val - 1, by omega⟩ else 1

def weightBox (n : ℕ) : Set (Weights n) := {c | ∀ j, c j ∈ Icc (9 / 10) (11 / 10)}

def mixture (s : Scales n) (c : Weights n) (t : ℝ) : ℝ :=
  Real.exp (bigExponent s * t) +
    (∑ i, Real.exp (low s i * t)) +
    (∑ i, coefficient c i * Real.exp (high s i * t))

def gaussian (s : Scales n) (c : Weights n) (u : ℝ) : ℝ := mixture s c (1 - u / 2)

def totalWeight (c : Weights n) : ℝ := 1 + (n + 1 : ℕ) + ∑ i : Index n, coefficient c i

def energyAt (s : Scales n) (c : Weights n) : DepthPair → ℝ := familyEnergy (mixture s c)

def region (s : Scales n) (i : Index n) : Set DepthPair :=
  {p ∈ depthSet | p.2 ∈ Icc (1 / base s ^ (4 * (i.val + 1) + 1)) (1 / base s ^ (4 * (i.val + 1) - 2))}

def level (_s : Scales n) (c : Weights n) (i : Index n) : ℝ :=
  4 * totalWeight c +
    2 * ((n + 1 : ℕ) + i.val + ∑ j : Index n, if i < j then coefficient c j else 0)

def upperError (s : Scales n) : ℝ := s.r ^ 4 / base s
def lowerError (s : Scales n) : ℝ := s.r ^ 3 / base s ^ 2
def slopeError (s : Scales n) : ℝ := s.r ^ 3 / base s

def scaled (s : Scales n) (i : Index n) (p : DepthPair) : DepthPair :=
  (high s i * p.1, low s i * p.2)

def located (s : Scales n) (i : Index n) (p : DepthPair) : Prop :=
  |(scaled s i p).1 - s.r + Real.log s.r| ≤ 4 ∧
  |(scaled s i p).2 - s.r + Real.log s.r| ≤ 4

def HasExponent (s : Scales n) (l : ℝ) : Prop :=
  l = bigExponent s ∨ (∃ i, l = low s i) ∨ ∃ i, l = high s i

def ScaleEstimates (s : Scales n) (c : Weights n) : Prop :=
  s.r ^ 16 < base s ∧ Real.log s.r + 4 < s.r / 8 ∧ 1 ≤ totalWeight c ∧ totalWeight c ≤ s.r ∧
  0 < lowerError s ∧ lowerError s < upperError s ∧ upperError s < 1 / 100 ∧
  0 < slopeError s ∧ slopeError s < upperError s ∧ 2 * s.r ^ 4 < Real.sqrt (base s) ∧
  (∀ i, low s i * high s i = s.alpha i * s.beta i * (bigExponent s * base s)) ∧
  (∀ l, HasExponent s l → base s ^ 4 / 2 ≤ l ∧ l ≤ bigExponent s ∧
    (l ≠ bigExponent s → l ≤ 2 * bigExponent s / base s ^ 3) ∧
    Real.exp (-l / 2) ≤ 1 / base s ^ 2 ∧ l * Real.exp (-l / 2) ≤ 1 / base s ^ 4) ∧
  (∀ l m, HasExponent s l → HasExponent s m → m ≠ bigExponent s → l < m →
    l / m ≤ 4 / base s ^ 4) ∧
  (∀ l m, HasExponent s l → HasExponent s m → m < l → base s ^ 3 / 4 ≤ l / m) ∧
  (∀ i j, base s ^ 5 / 4 ≤ high s j / low s i) ∧
  (∀ t x : ℝ, base s ^ 3 / 4 ≤ t → s.r / 2 ≤ x →
    Real.exp (-(t * x)) ≤ 1 / base s ^ 2 ∧ t * Real.exp (-(t * x)) ≤ 1 / base s ^ 4) ∧
  ∀ p ∈ depthSet, energyAt s c p ≤ 10 * totalWeight c →
    bigExponent s * (p.1 * p.2) ≤ s.r ∧ p.1 ≤ Real.sqrt s.r / base s ^ (4 * (n + 1) + 2)

def n06Spec : Prop :=
  ∀ (n : ℕ) (s : Scales n) (c : Weights n), c ∈ weightBox n → ScaleEstimates s c

def RegionEstimate (s : Scales n) (c : Weights n) : Prop :=
  (∀ i, IsCompact (region s i) ∧ ∃ p, MinimizesOn (energyAt s c) (region s i) p) ∧
  (∀ i j, i ≠ j → Disjoint (region s i) (region s j)) ∧
  (∀ i p, MinimizesOn (energyAt s c) (region s i) p →
    energyAt s c p ≤ level s c i + upperError s ∧ level s c i + upperError s < 10 * totalWeight c) ∧
  (∀ i p, p ∈ region s i → energyAt s c p ≤ 10 * totalWeight c →
    level s c i + 2 * coefficient c i * Real.exp (-(scaled s i p).1) +
      2 * Real.exp (-(scaled s i p).2) +
      4 * (Real.exp (bigExponent s * (p.1 * p.2)) - 1) - lowerError s ≤ energyAt s c p) ∧
  ∀ p ∈ depthSet, (∀ i, p ∉ region s i) →
    ∃ i q, q ∈ region s i ∧ energyAt s c q < energyAt s c p

def n07Spec : Prop :=
  ∀ (n : ℕ) (s : Scales n) (c : Weights n), c ∈ weightBox n →
    ScaleEstimates s c → RegionEstimate s c

def StationaryLocation (s : Scales n) (c : Weights n) : Prop :=
  ∀ i p, MinimizesOn (energyAt s c) (region s i) p →
    p ∈ interior (region s i) ∧ 0 < p.1 ∧ p.1 < p.2 ∧ p.2 < 1 / 2 ∧
    partialA (energyAt s c) p = 0 ∧ partialB (energyAt s c) p = 0 ∧ located s i p

def n08Spec : Prop :=
  ∀ (n : ℕ) (s : Scales n) (c : Weights n), c ∈ weightBox n →
    ScaleEstimates s c → RegionEstimate s c → StationaryLocation s c

def RegionalMinimizers (s : Scales n) (c : Weights n) (p : Index n → DepthPair) : Prop :=
  (∀ i, MinimizesOn (energyAt s c) (region s i) (p i) ∧
    (∀ q, MinimizesOn (energyAt s c) (region s i) q → q = p i) ∧
    p i ∈ interior (region s i) ∧ PositiveHessian (energyAt s c) (p i) ∧ located s i (p i)) ∧
  Function.Injective p ∧
  ∀ q, MinimizesOn (energyAt s c) depthSet q ↔
    ∃ i, q = p i ∧ ∀ j, energyAt s c (p i) ≤ energyAt s c (p j)

def n09Spec : Prop :=
  ∀ (n : ℕ) (s : Scales n) (c : Weights n), c ∈ weightBox n →
    ScaleEstimates s c → RegionEstimate s c → StationaryLocation s c →
    ∃ p, RegionalMinimizers s c p

def RegionFamily (s : Scales n) (p : Weights n → Index n → DepthPair) : Prop :=
  ∀ c ∈ weightBox n, RegionalMinimizers s c (p c)

def minimumValue (s : Scales n) (p : Weights n → Index n → DepthPair)
    (c : Weights n) (i : Index n) : ℝ := energyAt s c (p c i)

def energyGaps (s : Scales n) (p : Weights n → Index n → DepthPair)
    (c : Weights n) (i : Fin n) : ℝ :=
  minimumValue s p c i.castSucc - minimumValue s p c i.succ

def WeightDifference (s : Scales n) (p : Weights n → Index n → DepthPair) : Prop :=
  (∀ c ∈ weightBox n, ∀ i j : Index n,
    |depthEnergy (fun t => Real.exp (high s j * t)) (p c i).1 (p c i).2 -
       (4 + if i < j then 2 else 0)| ≤ slopeError s) ∧
  ∀ c ∈ weightBox n, ∀ d ∈ weightBox n, ∀ i : Fin n,
    |energyGaps s p d i - energyGaps s p c i - 2 * (d i - c i)| ≤
      2 * n * slopeError s * ‖d - c‖

def n10Spec : Prop :=
  ∀ (n : ℕ) (s : Scales n) (p : Weights n → Index n → DepthPair),
    (∀ c ∈ weightBox n, ScaleEstimates s c) → RegionFamily s p → WeightDifference s p

def balanceMap (s : Scales n) (p : Weights n → Index n → DepthPair)
    (c : Weights n) (i : Fin n) : ℝ :=
  c i - (energyGaps s p c i) / 2

def Balanced (s : Scales n) (p : Weights n → Index n → DepthPair) (c : Weights n) : Prop :=
  c ∈ weightBox n ∧ ∀ i : Fin n, energyGaps s p c i = 0

def BalancingResult (s : Scales n) (p : Weights n → Index n → DepthPair) : Prop :=
  ∃ cStar : Weights n, Balanced s p cStar ∧ cStar ∈ interior (weightBox n) ∧
    (∀ c, Balanced s p c → c = cStar) ∧
    ∀ j : ℕ,
      ‖(balanceMap s p)^[j] (fun _ => 1) - cStar‖ ≤
        ((n : ℝ) * slopeError s) ^ j / (1 - (n : ℝ) * slopeError s) *
        ‖balanceMap s p (fun _ => 1) - (fun _ => 1)‖

def n11Spec : Prop :=
  ∀ (n : ℕ) (s : Scales n) (p : Weights n → Index n → DepthPair),
    (∀ c ∈ weightBox n, ScaleEstimates s c) →
    (∀ c ∈ weightBox n, RegionEstimate s c) →
    RegionFamily s p → WeightDifference s p → BalancingResult s p

def GaussianWitness (s : Scales n) (c : Weights n) (p : Index n → DepthPair) : Prop :=
  c ∈ weightBox n ∧ PositiveHalfline (gaussian s c) ∧
  Representatives (gaussian s c) (fun i => depthConfig (p i).1 (p i).2) ∧
  ∀ i, 0 < (p i).1 ∧ (p i).1 < (p i).2 ∧ (p i).2 < 1 / 2 ∧
    PositiveHessian (energyAt s c) (p i) ∧ located s i (p i)

def CoexistenceResult : Prop :=
  ∀ (n : ℕ) (s : Scales n), ∃ c : Weights n, ∃ p : Index n → DepthPair,
    GaussianWitness s c p ∧
    ∀ d ∈ weightBox n, ExactPhases (gaussian s d) (n + 1) → d = c

def n12Spec : Prop :=
  PositiveHalfLineClassification → n01Spec → n07Spec → n08Spec →
    n09Spec → n06Spec → n10Spec → n11Spec → CoexistenceResult

def finiteBox {k : ℕ} (lo hi : Fin k → ℝ) : Set (Fin k → ℝ) :=
  {x | ∀ i, x i ∈ Icc (lo i) (hi i)}

def n13tSpec : Prop :=
  ∀ (k : ℕ) (lo hi : Fin k → ℝ) (G : (Fin k → ℝ) → Fin k → ℝ),
    (∀ i, lo i < hi i) → ContinuousOn G (finiteBox lo hi) →
    (∀ x ∈ finiteBox lo hi, ∀ i, x i = lo i → 0 ≤ G x i) →
    (∀ x ∈ finiteBox lo hi, ∀ i, x i = hi i → G x i ≤ 0) →
    ∃ x ∈ finiteBox lo hi, G x = 0

def Target (s : Scales n) (i : Index n) (p : DepthPair) : Prop :=
  p.1 ∈ Icc (3 * s.r / (4 * baseHigh s i)) (5 * s.r / (4 * baseHigh s i)) ∧
  p.2 ∈ Icc (3 * s.r / (4 * baseLow s i)) (5 * s.r / (4 * baseLow s i))

def JointRealizationResult : Prop :=
  ∀ (n : ℕ) (s : Scales n) (p : Index n → DepthPair),
    (∀ i, Target s i (p i)) → ∃ t : Scales n, t.r = s.r ∧
      ∃ c : Weights n, GaussianWitness t c p

def n13Spec : Prop :=
  n13tSpec → CoexistenceResult → n09Spec → n08Spec → n07Spec → n06Spec →
    n10Spec → n11Spec → JointRealizationResult

def relativeToLast (z : Weights n) (i : Index n) : ℝ :=
  ∑ j : Fin n, if i.val ≤ j.val then z j else 0

def LowestRegions (s : Scales n) (p : Weights n → Index n → DepthPair)
    (c : Weights n) (I : Finset (Index n)) : Prop :=
  ∀ i, i ∈ I ↔ ∀ j, minimumValue s p c i ≤ minimumValue s p c j

def LocalCoordinates (s : Scales n) (p : Weights n → Index n → DepthPair)
    (center : Weights n) : Prop :=
  ∃ U W : Set (Weights n), ∃ inverse : Weights n → Weights n,
    IsOpen U ∧ IsOpen W ∧ center ∈ U ∧ (0 : Weights n) ∈ W ∧ U ⊆ weightBox n ∧
    MapsTo (energyGaps s p) U W ∧ MapsTo inverse W U ∧
    LeftInvOn inverse (energyGaps s p) U ∧ RightInvOn inverse (energyGaps s p) W ∧
    AnalyticOnNhd ℝ (energyGaps s p) U ∧ AnalyticOnNhd ℝ inverse W ∧
    ∀ I : Finset (Index n), I.Nonempty → ∃ i₀ ∈ I,
      ∃ L : Fin (I.card - 1) → (Weights n →ₗ[ℝ] ℝ),
        LinearIndependent ℝ L ∧
        (∀ c ∈ U, LowestRegions s p c I ↔
          (∀ j, L j (energyGaps s p c) = 0) ∧ ∀ h ∉ I,
            relativeToLast (energyGaps s p c) i₀ < relativeToLast (energyGaps s p c) h) ∧
        ∀ ε : ℝ, 0 < ε → ∃ c ∈ U, ‖c - center‖ < ε ∧ LowestRegions s p c I

def LocalCoordinatesResult : Prop :=
  ∀ (n : ℕ) (s : Scales n),
    ∃ p : Weights n → Index n → DepthPair, ∃ center : Weights n,
      RegionFamily s p ∧ Balanced s p center ∧ LocalCoordinates s p center

def n14Spec : Prop :=
  n06Spec → n07Spec → n08Spec → n09Spec → n10Spec → n11Spec → LocalCoordinatesResult

structure MainResult : Prop where
  finite : FiniteResult
  coexistence : CoexistenceResult
  jointRealization : JointRealizationResult
  localCoordinates : LocalCoordinatesResult

def assembleSpec : Prop :=
  PositiveHalfLineClassification → n01Spec → n02Spec → n03Spec → n04Spec → n05Spec →
    n06Spec → n07Spec → n08Spec → n09Spec → n10Spec → n11Spec → n12Spec →
    n13tSpec → n13Spec → n14Spec → MainResult

end

end FivePointMonotone.PhaseDiagram.Phases
