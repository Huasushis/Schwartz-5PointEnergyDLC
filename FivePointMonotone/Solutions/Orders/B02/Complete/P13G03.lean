import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry13_24 from batch13Witnesses 24 axes [100] claims 1
theorem geometry13_24 : PositiveResidual batch13Witnesses[24]! := local_geometry13_24
geometric_case_auto local_geometry13_25 from batch13Witnesses 25 axes [90] claims 1
theorem geometry13_25 : PositiveResidual batch13Witnesses[25]! := local_geometry13_25
geometric_case_auto local_geometry13_26 from batch13Witnesses 26 axes [90] claims 1
theorem geometry13_26 : PositiveResidual batch13Witnesses[26]! := local_geometry13_26
geometric_case_auto local_geometry13_27 from batch13Witnesses 27 axes [90] claims 1
theorem geometry13_27 : PositiveResidual batch13Witnesses[27]! := local_geometry13_27
geometric_case_auto local_geometry13_28 from batch13Witnesses 28 axes [17] claims 1
theorem geometry13_28 : PositiveResidual batch13Witnesses[28]! := local_geometry13_28
geometric_case_auto local_geometry13_29 from batch13Witnesses 29 axes [110] claims 1
theorem geometry13_29 : PositiveResidual batch13Witnesses[29]! := local_geometry13_29
geometric_case_auto local_geometry13_30 from batch13Witnesses 30 axes [90] claims 1
theorem geometry13_30 : PositiveResidual batch13Witnesses[30]! := local_geometry13_30
geometric_case_auto local_geometry13_32 from batch13Witnesses 32 axes [70] claims 1
theorem geometry13_32 : PositiveResidual batch13Witnesses[32]! := local_geometry13_32
geometric_case_auto local_geometry13_33 from batch13Witnesses 33 axes [90] claims 1
theorem geometry13_33 : PositiveResidual batch13Witnesses[33]! := local_geometry13_33
geometric_case_auto local_geometry13_34 from batch13Witnesses 34 axes [17] claims 1
theorem geometry13_34 : PositiveResidual batch13Witnesses[34]! := local_geometry13_34
geometric_case_auto local_geometry13_35 from batch13Witnesses 35 axes [90] claims 1
theorem geometry13_35 : PositiveResidual batch13Witnesses[35]! := local_geometry13_35
geometric_case_auto local_geometry13_36 from batch13Witnesses 36 axes [90] claims 1
theorem geometry13_36 : PositiveResidual batch13Witnesses[36]! := local_geometry13_36

end FivePointMonotone.Solutions.Orders.B02.Complete
