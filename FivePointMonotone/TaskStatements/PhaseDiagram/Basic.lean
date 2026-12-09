import FivePointMonotone.TaskStatements.Main

namespace FivePointMonotone.PhaseDiagram

/-- The established half-line classification, with the original DLC type. -/
abbrev Classification := Main.PositiveHalfLineClassification

/-- On the three branches of the existing classification, congruence identifies the ordered depths. -/
def DepthIdentifiability : Prop :=
  ∀ a b c d, Main.BoundaryShapes a b → Main.BoundaryShapes c d →
    Congruent (depthConfig a b) (depthConfig c d) → a = c ∧ b = d

/-- Global minimization uses the physical potential pulled back by the squared chord map. -/
def IsGlobalDepthMinimizer (V : ℝ → ℝ) (a b : ℝ) : Prop :=
  IsMinimizer (pullbackPotential V) (depthConfig a b)

end FivePointMonotone.PhaseDiagram
