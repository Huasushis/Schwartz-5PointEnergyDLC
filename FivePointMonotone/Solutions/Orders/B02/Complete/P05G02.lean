import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry05_12 from batch05Witnesses 12 axes [90] claims 1
theorem geometry05_12 : PositiveResidual batch05Witnesses[12]! := local_geometry05_12
geometric_case_auto local_geometry05_13 from batch05Witnesses 13 axes [110] claims 1
theorem geometry05_13 : PositiveResidual batch05Witnesses[13]! := local_geometry05_13
geometric_case_auto local_geometry05_14 from batch05Witnesses 14 axes [100] claims 1
theorem geometry05_14 : PositiveResidual batch05Witnesses[14]! := local_geometry05_14
geometric_case_auto local_geometry05_15 from batch05Witnesses 15 axes [100] claims 1
theorem geometry05_15 : PositiveResidual batch05Witnesses[15]! := local_geometry05_15
geometric_case_auto local_geometry05_16 from batch05Witnesses 16 axes [90] claims 1
theorem geometry05_16 : PositiveResidual batch05Witnesses[16]! := local_geometry05_16
geometric_case_auto local_geometry05_17 from batch05Witnesses 17 axes [100] claims 1
theorem geometry05_17 : PositiveResidual batch05Witnesses[17]! := local_geometry05_17
geometric_case_auto local_geometry05_18 from batch05Witnesses 18 axes [100] claims 1
theorem geometry05_18 : PositiveResidual batch05Witnesses[18]! := local_geometry05_18
geometric_case_auto local_geometry05_19 from batch05Witnesses 19 axes [100] claims 1
theorem geometry05_19 : PositiveResidual batch05Witnesses[19]! := local_geometry05_19
geometric_case_auto local_geometry05_20 from batch05Witnesses 20 axes [100] claims 1
theorem geometry05_20 : PositiveResidual batch05Witnesses[20]! := local_geometry05_20
geometric_case_auto local_geometry05_21 from batch05Witnesses 21 axes [109] claims 1
theorem geometry05_21 : PositiveResidual batch05Witnesses[21]! := local_geometry05_21
geometric_case_auto local_geometry05_22 from batch05Witnesses 22 axes [100] claims 1
theorem geometry05_22 : PositiveResidual batch05Witnesses[22]! := local_geometry05_22
geometric_case_auto local_geometry05_23 from batch05Witnesses 23 axes [90] claims 1
theorem geometry05_23 : PositiveResidual batch05Witnesses[23]! := local_geometry05_23

end FivePointMonotone.Solutions.Orders.B02.Complete
