import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry09_0 from batch09Witnesses 0 axes [930] claims 402
theorem geometry09_0 : PositiveResidual batch09Witnesses[0]! := local_geometry09_0
geometric_case_auto local_geometry09_1 from batch09Witnesses 1 axes [660, 500] claims 402
theorem geometry09_1 : PositiveResidual batch09Witnesses[1]! := local_geometry09_1
geometric_case_auto local_geometry09_2 from batch09Witnesses 2 axes [51] claims 24
theorem geometry09_2 : PositiveResidual batch09Witnesses[2]! := local_geometry09_2
geometric_case_auto local_geometry09_3 from batch09Witnesses 3 axes [110] claims 1
theorem geometry09_3 : PositiveResidual batch09Witnesses[3]! := local_geometry09_3
geometric_case_auto local_geometry09_4 from batch09Witnesses 4 axes [100] claims 1
theorem geometry09_4 : PositiveResidual batch09Witnesses[4]! := local_geometry09_4
geometric_case_auto local_geometry09_5 from batch09Witnesses 5 axes [119] claims 1
theorem geometry09_5 : PositiveResidual batch09Witnesses[5]! := local_geometry09_5
geometric_case_auto local_geometry09_6 from batch09Witnesses 6 axes [118] claims 1
theorem geometry09_6 : PositiveResidual batch09Witnesses[6]! := local_geometry09_6
geometric_case_auto local_geometry09_7 from batch09Witnesses 7 axes [100] claims 1
theorem geometry09_7 : PositiveResidual batch09Witnesses[7]! := local_geometry09_7
geometric_case_auto local_geometry09_9 from batch09Witnesses 9 axes [110] claims 1
theorem geometry09_9 : PositiveResidual batch09Witnesses[9]! := local_geometry09_9
geometric_case_auto local_geometry09_10 from batch09Witnesses 10 axes [100] claims 1
theorem geometry09_10 : PositiveResidual batch09Witnesses[10]! := local_geometry09_10
geometric_case_auto local_geometry09_11 from batch09Witnesses 11 axes [100] claims 1
theorem geometry09_11 : PositiveResidual batch09Witnesses[11]! := local_geometry09_11
geometric_case_auto local_geometry09_12 from batch09Witnesses 12 axes [100] claims 1
theorem geometry09_12 : PositiveResidual batch09Witnesses[12]! := local_geometry09_12

end FivePointMonotone.Solutions.Orders.B02.Complete
