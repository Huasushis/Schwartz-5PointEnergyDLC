import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry04_13 from batch04Witnesses 13 axes [100] claims 1
theorem geometry04_13 : PositiveResidual batch04Witnesses[13]! := local_geometry04_13
geometric_case_auto local_geometry04_14 from batch04Witnesses 14 axes [100] claims 1
theorem geometry04_14 : PositiveResidual batch04Witnesses[14]! := local_geometry04_14
geometric_case_auto local_geometry04_15 from batch04Witnesses 15 axes [100] claims 1
theorem geometry04_15 : PositiveResidual batch04Witnesses[15]! := local_geometry04_15
geometric_case_auto local_geometry04_16 from batch04Witnesses 16 axes [100] claims 1
theorem geometry04_16 : PositiveResidual batch04Witnesses[16]! := local_geometry04_16
geometric_case_auto local_geometry04_17 from batch04Witnesses 17 axes [90] claims 1
theorem geometry04_17 : PositiveResidual batch04Witnesses[17]! := local_geometry04_17
geometric_case_auto local_geometry04_18 from batch04Witnesses 18 axes [100] claims 1
theorem geometry04_18 : PositiveResidual batch04Witnesses[18]! := local_geometry04_18
geometric_case_auto local_geometry04_19 from batch04Witnesses 19 axes [100] claims 1
theorem geometry04_19 : PositiveResidual batch04Witnesses[19]! := local_geometry04_19
geometric_case_auto local_geometry04_20 from batch04Witnesses 20 axes [100] claims 1
theorem geometry04_20 : PositiveResidual batch04Witnesses[20]! := local_geometry04_20
geometric_case_auto local_geometry04_21 from batch04Witnesses 21 axes [107] claims 1
theorem geometry04_21 : PositiveResidual batch04Witnesses[21]! := local_geometry04_21
geometric_case_auto local_geometry04_22 from batch04Witnesses 22 axes [101] claims 1
theorem geometry04_22 : PositiveResidual batch04Witnesses[22]! := local_geometry04_22
geometric_case_auto local_geometry04_23 from batch04Witnesses 23 axes [90] claims 1
theorem geometry04_23 : PositiveResidual batch04Witnesses[23]! := local_geometry04_23
geometric_case_auto local_geometry04_24 from batch04Witnesses 24 axes [90] claims 1
theorem geometry04_24 : PositiveResidual batch04Witnesses[24]! := local_geometry04_24

end FivePointMonotone.Solutions.Orders.B02.Complete
