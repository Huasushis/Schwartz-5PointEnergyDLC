import FivePointMonotone.TaskStatements.PhaseDiagram.Phases

namespace FivePointMonotone.Solutions.PhaseDiagram.N

open FivePointMonotone.PhaseDiagram.Phases

theorem na : assembleSpec := by
  intro classified h01 h02 h03 h04 h05 h06 h07 h08 h09 h10 h11 h12 h13t h13 h14
  have coexistence := h12 classified h01 h07 h08 h09 h06 h10 h11
  exact
    { finite := h05 classified h01 h02 h03 h04
      coexistence := coexistence
      jointRealization := h13 h13t coexistence h09 h08 h07 h06 h10 h11
      localCoordinates := h14 h06 h07 h08 h09 h10 h11 }

end FivePointMonotone.Solutions.PhaseDiagram.N
