import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry03_1 from batch03Witnesses 1 axes [110] claims 1
theorem geometry03_1 : PositiveResidual batch03Witnesses[1]! := local_geometry03_1
geometric_case_auto local_geometry03_3 from batch03Witnesses 3 axes [118] claims 1
theorem geometry03_3 : PositiveResidual batch03Witnesses[3]! := local_geometry03_3
geometric_case_auto local_geometry03_4 from batch03Witnesses 4 axes [110] claims 1
theorem geometry03_4 : PositiveResidual batch03Witnesses[4]! := local_geometry03_4
geometric_case_auto local_geometry03_5 from batch03Witnesses 5 axes [110] claims 1
theorem geometry03_5 : PositiveResidual batch03Witnesses[5]! := local_geometry03_5
geometric_case_auto local_geometry03_6 from batch03Witnesses 6 axes [111] claims 1
theorem geometry03_6 : PositiveResidual batch03Witnesses[6]! := local_geometry03_6
geometric_case_auto local_geometry03_7 from batch03Witnesses 7 axes [117] claims 1
theorem geometry03_7 : PositiveResidual batch03Witnesses[7]! := local_geometry03_7
geometric_case_auto local_geometry03_8 from batch03Witnesses 8 axes [110] claims 1
theorem geometry03_8 : PositiveResidual batch03Witnesses[8]! := local_geometry03_8
geometric_case_auto local_geometry03_10 from batch03Witnesses 10 axes [110] claims 1
theorem geometry03_10 : PositiveResidual batch03Witnesses[10]! := local_geometry03_10
geometric_case_auto local_geometry03_12 from batch03Witnesses 12 axes [100] claims 1
theorem geometry03_12 : PositiveResidual batch03Witnesses[12]! := local_geometry03_12
geometric_case_auto local_geometry03_13 from batch03Witnesses 13 axes [100] claims 1
theorem geometry03_13 : PositiveResidual batch03Witnesses[13]! := local_geometry03_13
geometric_case_auto local_geometry03_14 from batch03Witnesses 14 axes [100] claims 1
theorem geometry03_14 : PositiveResidual batch03Witnesses[14]! := local_geometry03_14
geometric_case_auto local_geometry03_15 from batch03Witnesses 15 axes [90] claims 1
theorem geometry03_15 : PositiveResidual batch03Witnesses[15]! := local_geometry03_15

end FivePointMonotone.Solutions.Orders.B02.Complete
