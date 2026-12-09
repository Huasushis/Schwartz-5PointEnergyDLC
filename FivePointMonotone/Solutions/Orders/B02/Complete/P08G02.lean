import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry08_12 from batch08Witnesses 12 axes [100] claims 1
theorem geometry08_12 : PositiveResidual batch08Witnesses[12]! := local_geometry08_12
geometric_case_auto local_geometry08_13 from batch08Witnesses 13 axes [100] claims 1
theorem geometry08_13 : PositiveResidual batch08Witnesses[13]! := local_geometry08_13
geometric_case_auto local_geometry08_14 from batch08Witnesses 14 axes [100] claims 1
theorem geometry08_14 : PositiveResidual batch08Witnesses[14]! := local_geometry08_14
geometric_case_auto local_geometry08_15 from batch08Witnesses 15 axes [100] claims 1
theorem geometry08_15 : PositiveResidual batch08Witnesses[15]! := local_geometry08_15
geometric_case_auto local_geometry08_16 from batch08Witnesses 16 axes [107] claims 1
theorem geometry08_16 : PositiveResidual batch08Witnesses[16]! := local_geometry08_16
geometric_case_auto local_geometry08_17 from batch08Witnesses 17 axes [100] claims 1
theorem geometry08_17 : PositiveResidual batch08Witnesses[17]! := local_geometry08_17
geometric_case_auto local_geometry08_18 from batch08Witnesses 18 axes [90] claims 1
theorem geometry08_18 : PositiveResidual batch08Witnesses[18]! := local_geometry08_18
geometric_case_auto local_geometry08_19 from batch08Witnesses 19 axes [107] claims 1
theorem geometry08_19 : PositiveResidual batch08Witnesses[19]! := local_geometry08_19
geometric_case_auto local_geometry08_20 from batch08Witnesses 20 axes [90] claims 1
theorem geometry08_20 : PositiveResidual batch08Witnesses[20]! := local_geometry08_20
geometric_case_auto local_geometry08_21 from batch08Witnesses 21 axes [110] claims 1
theorem geometry08_21 : PositiveResidual batch08Witnesses[21]! := local_geometry08_21
geometric_case_auto local_geometry08_22 from batch08Witnesses 22 axes [100] claims 1
theorem geometry08_22 : PositiveResidual batch08Witnesses[22]! := local_geometry08_22
geometric_case_auto local_geometry08_23 from batch08Witnesses 23 axes [100] claims 1
theorem geometry08_23 : PositiveResidual batch08Witnesses[23]! := local_geometry08_23

end FivePointMonotone.Solutions.Orders.B02.Complete
