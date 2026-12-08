import FivePointMonotone.Solutions.Main.M3.Conditional
import FivePointMonotone.Solutions.Orders.B03
import FivePointMonotone.Solutions.Orders.B04
import FivePointMonotone.Solutions.Orders.B06
import FivePointMonotone.Solutions.Orders.B08

namespace FivePointMonotone.Solutions.Main
open FivePointMonotone.Main

/-- The high-order reduction with the four registered dependencies supplied. -/
theorem m3 : HighMinimumReduction :=
  m3_conditional Orders.b03 Orders.b04 Orders.b06 Orders.b08

end FivePointMonotone.Solutions.Main
