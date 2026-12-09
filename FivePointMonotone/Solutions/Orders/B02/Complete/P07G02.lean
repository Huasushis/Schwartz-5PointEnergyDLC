import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry07_12 from batch07Witnesses 12 axes [100] claims 1
theorem geometry07_12 : PositiveResidual batch07Witnesses[12]! := local_geometry07_12
geometric_case_auto local_geometry07_13 from batch07Witnesses 13 axes [100] claims 1
theorem geometry07_13 : PositiveResidual batch07Witnesses[13]! := local_geometry07_13
geometric_case_auto local_geometry07_14 from batch07Witnesses 14 axes [90] claims 1
theorem geometry07_14 : PositiveResidual batch07Witnesses[14]! := local_geometry07_14
geometric_case_auto local_geometry07_15 from batch07Witnesses 15 axes [110] claims 1
theorem geometry07_15 : PositiveResidual batch07Witnesses[15]! := local_geometry07_15
geometric_case_auto local_geometry07_16 from batch07Witnesses 16 axes [100] claims 1
theorem geometry07_16 : PositiveResidual batch07Witnesses[16]! := local_geometry07_16
geometric_case_auto local_geometry07_17 from batch07Witnesses 17 axes [98] claims 1
theorem geometry07_17 : PositiveResidual batch07Witnesses[17]! := local_geometry07_17
geometric_case_auto local_geometry07_18 from batch07Witnesses 18 axes [107] claims 1
theorem geometry07_18 : PositiveResidual batch07Witnesses[18]! := local_geometry07_18
geometric_case_auto local_geometry07_19 from batch07Witnesses 19 axes [99] claims 1
theorem geometry07_19 : PositiveResidual batch07Witnesses[19]! := local_geometry07_19
geometric_case_auto local_geometry07_20 from batch07Witnesses 20 axes [107] claims 1
theorem geometry07_20 : PositiveResidual batch07Witnesses[20]! := local_geometry07_20
geometric_case_auto local_geometry07_21 from batch07Witnesses 21 axes [100] claims 1
theorem geometry07_21 : PositiveResidual batch07Witnesses[21]! := local_geometry07_21
geometric_case_auto local_geometry07_22 from batch07Witnesses 22 axes [110] claims 1
theorem geometry07_22 : PositiveResidual batch07Witnesses[22]! := local_geometry07_22
geometric_case_auto local_geometry07_23 from batch07Witnesses 23 axes [90] claims 1
theorem geometry07_23 : PositiveResidual batch07Witnesses[23]! := local_geometry07_23

end FivePointMonotone.Solutions.Orders.B02.Complete
