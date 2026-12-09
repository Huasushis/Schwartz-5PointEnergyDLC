import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry11_24 from batch11Witnesses 24 axes [90] claims 1
theorem geometry11_24 : PositiveResidual batch11Witnesses[24]! := local_geometry11_24
geometric_case_auto local_geometry11_25 from batch11Witnesses 25 axes [107] claims 1
theorem geometry11_25 : PositiveResidual batch11Witnesses[25]! := local_geometry11_25
geometric_case_auto local_geometry11_26 from batch11Witnesses 26 axes [100] claims 1
theorem geometry11_26 : PositiveResidual batch11Witnesses[26]! := local_geometry11_26
geometric_case_auto local_geometry11_27 from batch11Witnesses 27 axes [90] claims 1
theorem geometry11_27 : PositiveResidual batch11Witnesses[27]! := local_geometry11_27
geometric_case_auto local_geometry11_28 from batch11Witnesses 28 axes [90] claims 1
theorem geometry11_28 : PositiveResidual batch11Witnesses[28]! := local_geometry11_28
geometric_case_auto local_geometry11_29 from batch11Witnesses 29 axes [100] claims 1
theorem geometry11_29 : PositiveResidual batch11Witnesses[29]! := local_geometry11_29
geometric_case_auto local_geometry11_30 from batch11Witnesses 30 axes [90] claims 1
theorem geometry11_30 : PositiveResidual batch11Witnesses[30]! := local_geometry11_30
geometric_case_auto local_geometry11_31 from batch11Witnesses 31 axes [99] claims 1
theorem geometry11_31 : PositiveResidual batch11Witnesses[31]! := local_geometry11_31
geometric_case_auto local_geometry11_32 from batch11Witnesses 32 axes [90] claims 1
theorem geometry11_32 : PositiveResidual batch11Witnesses[32]! := local_geometry11_32
geometric_case_auto local_geometry11_33 from batch11Witnesses 33 axes [80] claims 1
theorem geometry11_33 : PositiveResidual batch11Witnesses[33]! := local_geometry11_33
geometric_case_auto local_geometry11_34 from batch11Witnesses 34 axes [17] claims 1
theorem geometry11_34 : PositiveResidual batch11Witnesses[34]! := local_geometry11_34
geometric_case_auto local_geometry11_35 from batch11Witnesses 35 axes [80] claims 1
theorem geometry11_35 : PositiveResidual batch11Witnesses[35]! := local_geometry11_35

end FivePointMonotone.Solutions.Orders.B02.Complete
