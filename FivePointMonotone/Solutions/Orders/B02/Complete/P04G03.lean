import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry04_25 from batch04Witnesses 25 axes [108] claims 1
theorem geometry04_25 : PositiveResidual batch04Witnesses[25]! := local_geometry04_25
geometric_case_auto local_geometry04_26 from batch04Witnesses 26 axes [90] claims 1
theorem geometry04_26 : PositiveResidual batch04Witnesses[26]! := local_geometry04_26
geometric_case_auto local_geometry04_27 from batch04Witnesses 27 axes [90] claims 1
theorem geometry04_27 : PositiveResidual batch04Witnesses[27]! := local_geometry04_27
geometric_case_auto local_geometry04_28 from batch04Witnesses 28 axes [100] claims 1
theorem geometry04_28 : PositiveResidual batch04Witnesses[28]! := local_geometry04_28
geometric_case_auto local_geometry04_29 from batch04Witnesses 29 axes [90] claims 1
theorem geometry04_29 : PositiveResidual batch04Witnesses[29]! := local_geometry04_29
geometric_case_auto local_geometry04_30 from batch04Witnesses 30 axes [102] claims 1
theorem geometry04_30 : PositiveResidual batch04Witnesses[30]! := local_geometry04_30
geometric_case_auto local_geometry04_31 from batch04Witnesses 31 axes [100] claims 1
theorem geometry04_31 : PositiveResidual batch04Witnesses[31]! := local_geometry04_31
geometric_case_auto local_geometry04_32 from batch04Witnesses 32 axes [107] claims 1
theorem geometry04_32 : PositiveResidual batch04Witnesses[32]! := local_geometry04_32
geometric_case_auto local_geometry04_33 from batch04Witnesses 33 axes [90] claims 1
theorem geometry04_33 : PositiveResidual batch04Witnesses[33]! := local_geometry04_33
geometric_case_auto local_geometry04_34 from batch04Witnesses 34 axes [90] claims 1
theorem geometry04_34 : PositiveResidual batch04Witnesses[34]! := local_geometry04_34
geometric_case_auto local_geometry04_35 from batch04Witnesses 35 axes [100] claims 1
theorem geometry04_35 : PositiveResidual batch04Witnesses[35]! := local_geometry04_35
geometric_case_auto local_geometry04_36 from batch04Witnesses 36 axes [80] claims 1
theorem geometry04_36 : PositiveResidual batch04Witnesses[36]! := local_geometry04_36

end FivePointMonotone.Solutions.Orders.B02.Complete
