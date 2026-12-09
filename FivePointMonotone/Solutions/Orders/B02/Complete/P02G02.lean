import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry02_13 from batch02Witnesses 13 axes [100] claims 1
theorem geometry02_13 : PositiveResidual batch02Witnesses[13]! := local_geometry02_13
geometric_case_auto local_geometry02_14 from batch02Witnesses 14 axes [100] claims 1
theorem geometry02_14 : PositiveResidual batch02Witnesses[14]! := local_geometry02_14
geometric_case_auto local_geometry02_15 from batch02Witnesses 15 axes [92] claims 1
theorem geometry02_15 : PositiveResidual batch02Witnesses[15]! := local_geometry02_15
geometric_case_auto local_geometry02_16 from batch02Witnesses 16 axes [100] claims 1
theorem geometry02_16 : PositiveResidual batch02Witnesses[16]! := local_geometry02_16
geometric_case_auto local_geometry02_17 from batch02Witnesses 17 axes [90] claims 1
theorem geometry02_17 : PositiveResidual batch02Witnesses[17]! := local_geometry02_17
geometric_case_auto local_geometry02_18 from batch02Witnesses 18 axes [90] claims 1
theorem geometry02_18 : PositiveResidual batch02Witnesses[18]! := local_geometry02_18
geometric_case_auto local_geometry02_20 from batch02Witnesses 20 axes [100] claims 1
theorem geometry02_20 : PositiveResidual batch02Witnesses[20]! := local_geometry02_20
geometric_case_auto local_geometry02_21 from batch02Witnesses 21 axes [100] claims 1
theorem geometry02_21 : PositiveResidual batch02Witnesses[21]! := local_geometry02_21
geometric_case_auto local_geometry02_22 from batch02Witnesses 22 axes [109] claims 1
theorem geometry02_22 : PositiveResidual batch02Witnesses[22]! := local_geometry02_22
geometric_case_auto local_geometry02_23 from batch02Witnesses 23 axes [113] claims 1
theorem geometry02_23 : PositiveResidual batch02Witnesses[23]! := local_geometry02_23
geometric_case_auto local_geometry02_24 from batch02Witnesses 24 axes [100] claims 1
theorem geometry02_24 : PositiveResidual batch02Witnesses[24]! := local_geometry02_24
geometric_case_auto local_geometry02_25 from batch02Witnesses 25 axes [107] claims 1
theorem geometry02_25 : PositiveResidual batch02Witnesses[25]! := local_geometry02_25

end FivePointMonotone.Solutions.Orders.B02.Complete
