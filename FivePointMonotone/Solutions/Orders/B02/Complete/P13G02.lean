import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry13_12 from batch13Witnesses 12 axes [100] claims 1
theorem geometry13_12 : PositiveResidual batch13Witnesses[12]! := local_geometry13_12
geometric_case_auto local_geometry13_13 from batch13Witnesses 13 axes [110] claims 1
theorem geometry13_13 : PositiveResidual batch13Witnesses[13]! := local_geometry13_13
geometric_case_auto local_geometry13_14 from batch13Witnesses 14 axes [100] claims 1
theorem geometry13_14 : PositiveResidual batch13Witnesses[14]! := local_geometry13_14
geometric_case_auto local_geometry13_15 from batch13Witnesses 15 axes [90] claims 1
theorem geometry13_15 : PositiveResidual batch13Witnesses[15]! := local_geometry13_15
geometric_case_auto local_geometry13_16 from batch13Witnesses 16 axes [90] claims 1
theorem geometry13_16 : PositiveResidual batch13Witnesses[16]! := local_geometry13_16
geometric_case_auto local_geometry13_17 from batch13Witnesses 17 axes [90] claims 1
theorem geometry13_17 : PositiveResidual batch13Witnesses[17]! := local_geometry13_17
geometric_case_auto local_geometry13_18 from batch13Witnesses 18 axes [100] claims 1
theorem geometry13_18 : PositiveResidual batch13Witnesses[18]! := local_geometry13_18
geometric_case_auto local_geometry13_19 from batch13Witnesses 19 axes [120] claims 1
theorem geometry13_19 : PositiveResidual batch13Witnesses[19]! := local_geometry13_19
geometric_case_auto local_geometry13_20 from batch13Witnesses 20 axes [107] claims 1
theorem geometry13_20 : PositiveResidual batch13Witnesses[20]! := local_geometry13_20
geometric_case_auto local_geometry13_21 from batch13Witnesses 21 axes [100] claims 1
theorem geometry13_21 : PositiveResidual batch13Witnesses[21]! := local_geometry13_21
geometric_case_auto local_geometry13_22 from batch13Witnesses 22 axes [100] claims 1
theorem geometry13_22 : PositiveResidual batch13Witnesses[22]! := local_geometry13_22
geometric_case_auto local_geometry13_23 from batch13Witnesses 23 axes [100] claims 1
theorem geometry13_23 : PositiveResidual batch13Witnesses[23]! := local_geometry13_23

end FivePointMonotone.Solutions.Orders.B02.Complete
