import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry06_0 from batch06Witnesses 0 axes [900] claims 131
theorem geometry06_0 : PositiveResidual batch06Witnesses[0]! := local_geometry06_0
geometric_case_auto local_geometry06_1 from batch06Witnesses 1 axes [130] claims 1
theorem geometry06_1 : PositiveResidual batch06Witnesses[1]! := local_geometry06_1
geometric_case_auto local_geometry06_2 from batch06Witnesses 2 axes [20] claims 32
theorem geometry06_2 : PositiveResidual batch06Witnesses[2]! := local_geometry06_2
geometric_case_auto local_geometry06_3 from batch06Witnesses 3 axes [110] claims 1
theorem geometry06_3 : PositiveResidual batch06Witnesses[3]! := local_geometry06_3
geometric_case_auto local_geometry06_4 from batch06Witnesses 4 axes [110] claims 1
theorem geometry06_4 : PositiveResidual batch06Witnesses[4]! := local_geometry06_4
geometric_case_auto local_geometry06_5 from batch06Witnesses 5 axes [117] claims 1
theorem geometry06_5 : PositiveResidual batch06Witnesses[5]! := local_geometry06_5
geometric_case_auto local_geometry06_7 from batch06Witnesses 7 axes [100] claims 1
theorem geometry06_7 : PositiveResidual batch06Witnesses[7]! := local_geometry06_7
geometric_case_auto local_geometry06_8 from batch06Witnesses 8 axes [100] claims 1
theorem geometry06_8 : PositiveResidual batch06Witnesses[8]! := local_geometry06_8
geometric_case_auto local_geometry06_9 from batch06Witnesses 9 axes [110] claims 1
theorem geometry06_9 : PositiveResidual batch06Witnesses[9]! := local_geometry06_9
geometric_case_auto local_geometry06_10 from batch06Witnesses 10 axes [100] claims 1
theorem geometry06_10 : PositiveResidual batch06Witnesses[10]! := local_geometry06_10
geometric_case_auto local_geometry06_11 from batch06Witnesses 11 axes [100] claims 1
theorem geometry06_11 : PositiveResidual batch06Witnesses[11]! := local_geometry06_11
geometric_case_auto local_geometry06_12 from batch06Witnesses 12 axes [110] claims 1
theorem geometry06_12 : PositiveResidual batch06Witnesses[12]! := local_geometry06_12

end FivePointMonotone.Solutions.Orders.B02.Complete
