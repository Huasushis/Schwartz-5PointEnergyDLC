import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry12_0 from batch12Witnesses 0 axes [90] claims 40
theorem geometry12_0 : PositiveResidual batch12Witnesses[0]! := local_geometry12_0
geometric_case_auto local_geometry12_1 from batch12Witnesses 1 axes [100] claims 1
theorem geometry12_1 : PositiveResidual batch12Witnesses[1]! := local_geometry12_1
geometric_case_auto local_geometry12_2 from batch12Witnesses 2 axes [110] claims 16
theorem geometry12_2 : PositiveResidual batch12Witnesses[2]! := local_geometry12_2
geometric_case_auto local_geometry12_3 from batch12Witnesses 3 axes [110] claims 1
theorem geometry12_3 : PositiveResidual batch12Witnesses[3]! := local_geometry12_3
geometric_case_auto local_geometry12_4 from batch12Witnesses 4 axes [110] claims 1
theorem geometry12_4 : PositiveResidual batch12Witnesses[4]! := local_geometry12_4
geometric_case_auto local_geometry12_5 from batch12Witnesses 5 axes [100] claims 1
theorem geometry12_5 : PositiveResidual batch12Witnesses[5]! := local_geometry12_5
geometric_case_auto local_geometry12_6 from batch12Witnesses 6 axes [100] claims 1
theorem geometry12_6 : PositiveResidual batch12Witnesses[6]! := local_geometry12_6
geometric_case_auto local_geometry12_7 from batch12Witnesses 7 axes [110] claims 1
theorem geometry12_7 : PositiveResidual batch12Witnesses[7]! := local_geometry12_7
geometric_case_auto local_geometry12_8 from batch12Witnesses 8 axes [110] claims 1
theorem geometry12_8 : PositiveResidual batch12Witnesses[8]! := local_geometry12_8
geometric_case_auto local_geometry12_9 from batch12Witnesses 9 axes [120] claims 1
theorem geometry12_9 : PositiveResidual batch12Witnesses[9]! := local_geometry12_9
geometric_case_auto local_geometry12_10 from batch12Witnesses 10 axes [100] claims 1
theorem geometry12_10 : PositiveResidual batch12Witnesses[10]! := local_geometry12_10
geometric_case_auto local_geometry12_11 from batch12Witnesses 11 axes [100] claims 1
theorem geometry12_11 : PositiveResidual batch12Witnesses[11]! := local_geometry12_11

end FivePointMonotone.Solutions.Orders.B02.Complete
