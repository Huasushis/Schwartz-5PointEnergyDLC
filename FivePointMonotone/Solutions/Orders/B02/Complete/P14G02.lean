import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry14_12 from batch14Witnesses 12 axes [100] claims 1
theorem geometry14_12 : PositiveResidual batch14Witnesses[12]! := local_geometry14_12
geometric_case_auto local_geometry14_13 from batch14Witnesses 13 axes [100] claims 1
theorem geometry14_13 : PositiveResidual batch14Witnesses[13]! := local_geometry14_13
geometric_case_auto local_geometry14_14 from batch14Witnesses 14 axes [100] claims 1
theorem geometry14_14 : PositiveResidual batch14Witnesses[14]! := local_geometry14_14
geometric_case_auto local_geometry14_15 from batch14Witnesses 15 axes [100] claims 1
theorem geometry14_15 : PositiveResidual batch14Witnesses[15]! := local_geometry14_15
geometric_case_auto local_geometry14_16 from batch14Witnesses 16 axes [100] claims 1
theorem geometry14_16 : PositiveResidual batch14Witnesses[16]! := local_geometry14_16
geometric_case_auto local_geometry14_17 from batch14Witnesses 17 axes [100] claims 1
theorem geometry14_17 : PositiveResidual batch14Witnesses[17]! := local_geometry14_17
geometric_case_auto local_geometry14_18 from batch14Witnesses 18 axes [100] claims 1
theorem geometry14_18 : PositiveResidual batch14Witnesses[18]! := local_geometry14_18
geometric_case_auto local_geometry14_19 from batch14Witnesses 19 axes [100] claims 1
theorem geometry14_19 : PositiveResidual batch14Witnesses[19]! := local_geometry14_19
geometric_case_auto local_geometry14_20 from batch14Witnesses 20 axes [120] claims 1
theorem geometry14_20 : PositiveResidual batch14Witnesses[20]! := local_geometry14_20
geometric_case_auto local_geometry14_21 from batch14Witnesses 21 axes [100] claims 1
theorem geometry14_21 : PositiveResidual batch14Witnesses[21]! := local_geometry14_21
geometric_case_auto local_geometry14_22 from batch14Witnesses 22 axes [97] claims 1
theorem geometry14_22 : PositiveResidual batch14Witnesses[22]! := local_geometry14_22
geometric_case_auto local_geometry14_23 from batch14Witnesses 23 axes [90] claims 1
theorem geometry14_23 : PositiveResidual batch14Witnesses[23]! := local_geometry14_23

end FivePointMonotone.Solutions.Orders.B02.Complete
