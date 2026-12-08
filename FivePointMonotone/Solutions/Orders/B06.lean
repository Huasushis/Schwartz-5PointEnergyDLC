import FivePointMonotone.Solutions.Orders.B06.Conditional
import FivePointMonotone.Solutions.Orders.B01
import FivePointMonotone.Solutions.Orders.B02

namespace FivePointMonotone.Solutions.Orders
open OrderCertificate

/-- The registered coverage theorem with both certificate results supplied. -/
theorem b06 : CoverageComplete := b06_conditional b01 b02

end FivePointMonotone.Solutions.Orders
