import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry06_25 from batch06Witnesses 25 axes [100] claims 1
theorem geometry06_25 : PositiveResidual batch06Witnesses[25]! := local_geometry06_25
geometric_case_auto local_geometry06_26 from batch06Witnesses 26 axes [100] claims 1
theorem geometry06_26 : PositiveResidual batch06Witnesses[26]! := local_geometry06_26
geometric_case_auto local_geometry06_27 from batch06Witnesses 27 axes [100] claims 1
theorem geometry06_27 : PositiveResidual batch06Witnesses[27]! := local_geometry06_27
geometric_case_auto local_geometry06_28 from batch06Witnesses 28 axes [102] claims 1
theorem geometry06_28 : PositiveResidual batch06Witnesses[28]! := local_geometry06_28
geometric_case_auto local_geometry06_29 from batch06Witnesses 29 axes [100] claims 1
theorem geometry06_29 : PositiveResidual batch06Witnesses[29]! := local_geometry06_29
geometric_case_auto local_geometry06_30 from batch06Witnesses 30 axes [90] claims 1
theorem geometry06_30 : PositiveResidual batch06Witnesses[30]! := local_geometry06_30
geometric_case_auto local_geometry06_31 from batch06Witnesses 31 axes [88] claims 1
theorem geometry06_31 : PositiveResidual batch06Witnesses[31]! := local_geometry06_31
geometric_case_auto local_geometry06_32 from batch06Witnesses 32 axes [90] claims 1
theorem geometry06_32 : PositiveResidual batch06Witnesses[32]! := local_geometry06_32
geometric_case_auto local_geometry06_33 from batch06Witnesses 33 axes [61] claims 1
theorem geometry06_33 : PositiveResidual batch06Witnesses[33]! := local_geometry06_33
geometric_case_auto local_geometry06_34 from batch06Witnesses 34 axes [90] claims 1
theorem geometry06_34 : PositiveResidual batch06Witnesses[34]! := local_geometry06_34
geometric_case_auto local_geometry06_35 from batch06Witnesses 35 axes [80] claims 1
theorem geometry06_35 : PositiveResidual batch06Witnesses[35]! := local_geometry06_35
geometric_case_auto local_geometry06_36 from batch06Witnesses 36 axes [103] claims 1
theorem geometry06_36 : PositiveResidual batch06Witnesses[36]! := local_geometry06_36

end FivePointMonotone.Solutions.Orders.B02.Complete
