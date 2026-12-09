import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry07_0 from batch07Witnesses 0 axes [24] claims 106
theorem geometry07_0 : PositiveResidual batch07Witnesses[0]! := local_geometry07_0
geometric_case_auto local_geometry07_1 from batch07Witnesses 1 axes [100] claims 1
theorem geometry07_1 : PositiveResidual batch07Witnesses[1]! := local_geometry07_1
geometric_case_auto local_geometry07_2 from batch07Witnesses 2 axes [100] claims 1
theorem geometry07_2 : PositiveResidual batch07Witnesses[2]! := local_geometry07_2
geometric_case_auto local_geometry07_3 from batch07Witnesses 3 axes [110] claims 1
theorem geometry07_3 : PositiveResidual batch07Witnesses[3]! := local_geometry07_3
geometric_case_auto local_geometry07_4 from batch07Witnesses 4 axes [110] claims 1
theorem geometry07_4 : PositiveResidual batch07Witnesses[4]! := local_geometry07_4
geometric_case_auto local_geometry07_5 from batch07Witnesses 5 axes [110] claims 1
theorem geometry07_5 : PositiveResidual batch07Witnesses[5]! := local_geometry07_5
geometric_case_auto local_geometry07_6 from batch07Witnesses 6 axes [100] claims 1
theorem geometry07_6 : PositiveResidual batch07Witnesses[6]! := local_geometry07_6
geometric_case_auto local_geometry07_7 from batch07Witnesses 7 axes [108] claims 1
theorem geometry07_7 : PositiveResidual batch07Witnesses[7]! := local_geometry07_7
geometric_case_auto local_geometry07_8 from batch07Witnesses 8 axes [100] claims 1
theorem geometry07_8 : PositiveResidual batch07Witnesses[8]! := local_geometry07_8
geometric_case_auto local_geometry07_9 from batch07Witnesses 9 axes [118] claims 1
theorem geometry07_9 : PositiveResidual batch07Witnesses[9]! := local_geometry07_9
geometric_case_auto local_geometry07_10 from batch07Witnesses 10 axes [100] claims 1
theorem geometry07_10 : PositiveResidual batch07Witnesses[10]! := local_geometry07_10
geometric_case_auto local_geometry07_11 from batch07Witnesses 11 axes [100] claims 1
theorem geometry07_11 : PositiveResidual batch07Witnesses[11]! := local_geometry07_11

end FivePointMonotone.Solutions.Orders.B02.Complete
