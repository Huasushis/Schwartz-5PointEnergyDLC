import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry05_24 from batch05Witnesses 24 axes [90] claims 1
theorem geometry05_24 : PositiveResidual batch05Witnesses[24]! := local_geometry05_24
geometric_case_auto local_geometry05_25 from batch05Witnesses 25 axes [107] claims 1
theorem geometry05_25 : PositiveResidual batch05Witnesses[25]! := local_geometry05_25
geometric_case_auto local_geometry05_26 from batch05Witnesses 26 axes [90] claims 1
theorem geometry05_26 : PositiveResidual batch05Witnesses[26]! := local_geometry05_26
geometric_case_auto local_geometry05_27 from batch05Witnesses 27 axes [100] claims 1
theorem geometry05_27 : PositiveResidual batch05Witnesses[27]! := local_geometry05_27
geometric_case_auto local_geometry05_28 from batch05Witnesses 28 axes [90] claims 1
theorem geometry05_28 : PositiveResidual batch05Witnesses[28]! := local_geometry05_28
geometric_case_auto local_geometry05_29 from batch05Witnesses 29 axes [90] claims 1
theorem geometry05_29 : PositiveResidual batch05Witnesses[29]! := local_geometry05_29
geometric_case_auto local_geometry05_30 from batch05Witnesses 30 axes [90] claims 1
theorem geometry05_30 : PositiveResidual batch05Witnesses[30]! := local_geometry05_30
geometric_case_auto local_geometry05_31 from batch05Witnesses 31 axes [100] claims 1
theorem geometry05_31 : PositiveResidual batch05Witnesses[31]! := local_geometry05_31
geometric_case_auto local_geometry05_32 from batch05Witnesses 32 axes [100] claims 1
theorem geometry05_32 : PositiveResidual batch05Witnesses[32]! := local_geometry05_32
geometric_case_auto local_geometry05_33 from batch05Witnesses 33 axes [100] claims 1
theorem geometry05_33 : PositiveResidual batch05Witnesses[33]! := local_geometry05_33
geometric_case_auto local_geometry05_34 from batch05Witnesses 34 axes [44] claims 1
theorem geometry05_34 : PositiveResidual batch05Witnesses[34]! := local_geometry05_34
geometric_case_auto local_geometry05_35 from batch05Witnesses 35 axes [90] claims 1
theorem geometry05_35 : PositiveResidual batch05Witnesses[35]! := local_geometry05_35

end FivePointMonotone.Solutions.Orders.B02.Complete
