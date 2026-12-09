import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry09_26 from batch09Witnesses 26 axes [27] claims 1
theorem geometry09_26 : PositiveResidual batch09Witnesses[26]! := local_geometry09_26
geometric_case_auto local_geometry09_27 from batch09Witnesses 27 axes [100] claims 1
theorem geometry09_27 : PositiveResidual batch09Witnesses[27]! := local_geometry09_27
geometric_case_auto local_geometry09_28 from batch09Witnesses 28 axes [90] claims 1
theorem geometry09_28 : PositiveResidual batch09Witnesses[28]! := local_geometry09_28
geometric_case_auto local_geometry09_29 from batch09Witnesses 29 axes [90] claims 1
theorem geometry09_29 : PositiveResidual batch09Witnesses[29]! := local_geometry09_29
geometric_case_auto local_geometry09_30 from batch09Witnesses 30 axes [90] claims 1
theorem geometry09_30 : PositiveResidual batch09Witnesses[30]! := local_geometry09_30
geometric_case_auto local_geometry09_31 from batch09Witnesses 31 axes [107] claims 1
theorem geometry09_31 : PositiveResidual batch09Witnesses[31]! := local_geometry09_31
geometric_case_auto local_geometry09_32 from batch09Witnesses 32 axes [90] claims 1
theorem geometry09_32 : PositiveResidual batch09Witnesses[32]! := local_geometry09_32
geometric_case_auto local_geometry09_33 from batch09Witnesses 33 axes [14] claims 1
theorem geometry09_33 : PositiveResidual batch09Witnesses[33]! := local_geometry09_33
geometric_case_auto local_geometry09_34 from batch09Witnesses 34 axes [90] claims 1
theorem geometry09_34 : PositiveResidual batch09Witnesses[34]! := local_geometry09_34
geometric_case_auto local_geometry09_35 from batch09Witnesses 35 axes [90] claims 1
theorem geometry09_35 : PositiveResidual batch09Witnesses[35]! := local_geometry09_35
geometric_case_auto local_geometry09_36 from batch09Witnesses 36 axes [90] claims 1
theorem geometry09_36 : PositiveResidual batch09Witnesses[36]! := local_geometry09_36
geometric_case_auto local_geometry09_37 from batch09Witnesses 37 axes [90] claims 1
theorem geometry09_37 : PositiveResidual batch09Witnesses[37]! := local_geometry09_37

end FivePointMonotone.Solutions.Orders.B02.Complete
