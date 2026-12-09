import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry06_13 from batch06Witnesses 13 axes [100] claims 1
theorem geometry06_13 : PositiveResidual batch06Witnesses[13]! := local_geometry06_13
geometric_case_auto local_geometry06_14 from batch06Witnesses 14 axes [100] claims 1
theorem geometry06_14 : PositiveResidual batch06Witnesses[14]! := local_geometry06_14
geometric_case_auto local_geometry06_15 from batch06Witnesses 15 axes [110] claims 1
theorem geometry06_15 : PositiveResidual batch06Witnesses[15]! := local_geometry06_15
geometric_case_auto local_geometry06_16 from batch06Witnesses 16 axes [100] claims 1
theorem geometry06_16 : PositiveResidual batch06Witnesses[16]! := local_geometry06_16
geometric_case_auto local_geometry06_17 from batch06Witnesses 17 axes [107] claims 1
theorem geometry06_17 : PositiveResidual batch06Witnesses[17]! := local_geometry06_17
geometric_case_auto local_geometry06_18 from batch06Witnesses 18 axes [100] claims 1
theorem geometry06_18 : PositiveResidual batch06Witnesses[18]! := local_geometry06_18
geometric_case_auto local_geometry06_19 from batch06Witnesses 19 axes [100] claims 1
theorem geometry06_19 : PositiveResidual batch06Witnesses[19]! := local_geometry06_19
geometric_case_auto local_geometry06_20 from batch06Witnesses 20 axes [107] claims 1
theorem geometry06_20 : PositiveResidual batch06Witnesses[20]! := local_geometry06_20
geometric_case_auto local_geometry06_21 from batch06Witnesses 21 axes [100] claims 1
theorem geometry06_21 : PositiveResidual batch06Witnesses[21]! := local_geometry06_21
geometric_case_auto local_geometry06_22 from batch06Witnesses 22 axes [110] claims 1
theorem geometry06_22 : PositiveResidual batch06Witnesses[22]! := local_geometry06_22
geometric_case_auto local_geometry06_23 from batch06Witnesses 23 axes [90] claims 1
theorem geometry06_23 : PositiveResidual batch06Witnesses[23]! := local_geometry06_23
geometric_case_auto local_geometry06_24 from batch06Witnesses 24 axes [100] claims 1
theorem geometry06_24 : PositiveResidual batch06Witnesses[24]! := local_geometry06_24

end FivePointMonotone.Solutions.Orders.B02.Complete
