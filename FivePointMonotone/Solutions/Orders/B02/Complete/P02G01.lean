import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry02_0 from batch02Witnesses 0 axes [900, 74] claims 192
theorem geometry02_0 : PositiveResidual batch02Witnesses[0]! := local_geometry02_0
geometric_case_auto local_geometry02_1 from batch02Witnesses 1 axes [110] claims 1
theorem geometry02_1 : PositiveResidual batch02Witnesses[1]! := local_geometry02_1
geometric_case_auto local_geometry02_2 from batch02Witnesses 2 axes [20] claims 44
theorem geometry02_2 : PositiveResidual batch02Witnesses[2]! := local_geometry02_2
geometric_case_auto local_geometry02_3 from batch02Witnesses 3 axes [110] claims 1
theorem geometry02_3 : PositiveResidual batch02Witnesses[3]! := local_geometry02_3
geometric_case_auto local_geometry02_4 from batch02Witnesses 4 axes [110] claims 1
theorem geometry02_4 : PositiveResidual batch02Witnesses[4]! := local_geometry02_4
geometric_case_auto local_geometry02_5 from batch02Witnesses 5 axes [110] claims 1
theorem geometry02_5 : PositiveResidual batch02Witnesses[5]! := local_geometry02_5
geometric_case_auto local_geometry02_6 from batch02Witnesses 6 axes [117] claims 1
theorem geometry02_6 : PositiveResidual batch02Witnesses[6]! := local_geometry02_6
geometric_case_auto local_geometry02_7 from batch02Witnesses 7 axes [119] claims 1
theorem geometry02_7 : PositiveResidual batch02Witnesses[7]! := local_geometry02_7
geometric_case_auto local_geometry02_8 from batch02Witnesses 8 axes [130] claims 1
theorem geometry02_8 : PositiveResidual batch02Witnesses[8]! := local_geometry02_8
geometric_case_auto local_geometry02_9 from batch02Witnesses 9 axes [90] claims 1
theorem geometry02_9 : PositiveResidual batch02Witnesses[9]! := local_geometry02_9
geometric_case_auto local_geometry02_11 from batch02Witnesses 11 axes [100] claims 1
theorem geometry02_11 : PositiveResidual batch02Witnesses[11]! := local_geometry02_11
geometric_case_auto local_geometry02_12 from batch02Witnesses 12 axes [100] claims 1
theorem geometry02_12 : PositiveResidual batch02Witnesses[12]! := local_geometry02_12

end FivePointMonotone.Solutions.Orders.B02.Complete
