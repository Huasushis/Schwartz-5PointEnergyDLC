import FivePointMonotone.TaskStatements.PhaseDiagram.Basic
import FivePointMonotone.Solutions.Main.M2
import FivePointMonotone.Verification.TaskAudit

namespace FivePointMonotone.PhaseDiagram

/-- Instantiate the preset from the existing DLC proof. -/
theorem classificationPreset : Classification :=
  FivePointMonotone.Solutions.Main.m2

end FivePointMonotone.PhaseDiagram

#audit_task FivePointMonotone.PhaseDiagram.classificationPreset :
  FivePointMonotone.Main.PositiveHalfLineClassification
