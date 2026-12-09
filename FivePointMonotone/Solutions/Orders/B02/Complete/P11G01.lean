import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry11_0 from batch11Witnesses 0 axes [130] claims 152
theorem geometry11_0 : PositiveResidual batch11Witnesses[0]! := local_geometry11_0
geometric_case_auto local_geometry11_1 from batch11Witnesses 1 axes [180] claims 63
theorem geometry11_1 : PositiveResidual batch11Witnesses[1]! := local_geometry11_1
geometric_case_auto local_geometry11_2 from batch11Witnesses 2 axes [110] claims 1
theorem geometry11_2 : PositiveResidual batch11Witnesses[2]! := local_geometry11_2
geometric_case_auto local_geometry11_3 from batch11Witnesses 3 axes [110] claims 1
theorem geometry11_3 : PositiveResidual batch11Witnesses[3]! := local_geometry11_3
geometric_case_auto local_geometry11_4 from batch11Witnesses 4 axes [110] claims 1
theorem geometry11_4 : PositiveResidual batch11Witnesses[4]! := local_geometry11_4
geometric_case_auto local_geometry11_5 from batch11Witnesses 5 axes [110] claims 1
theorem geometry11_5 : PositiveResidual batch11Witnesses[5]! := local_geometry11_5
geometric_case_auto local_geometry11_6 from batch11Witnesses 6 axes [118] claims 1
theorem geometry11_6 : PositiveResidual batch11Witnesses[6]! := local_geometry11_6
geometric_case_auto local_geometry11_7 from batch11Witnesses 7 axes [101] claims 1
theorem geometry11_7 : PositiveResidual batch11Witnesses[7]! := local_geometry11_7
geometric_case_auto local_geometry11_8 from batch11Witnesses 8 axes [110] claims 1
theorem geometry11_8 : PositiveResidual batch11Witnesses[8]! := local_geometry11_8
geometric_case_auto local_geometry11_9 from batch11Witnesses 9 axes [117] claims 1
theorem geometry11_9 : PositiveResidual batch11Witnesses[9]! := local_geometry11_9
geometric_case_auto local_geometry11_10 from batch11Witnesses 10 axes [100] claims 1
theorem geometry11_10 : PositiveResidual batch11Witnesses[10]! := local_geometry11_10
geometric_case_auto local_geometry11_11 from batch11Witnesses 11 axes [100] claims 1
theorem geometry11_11 : PositiveResidual batch11Witnesses[11]! := local_geometry11_11

end FivePointMonotone.Solutions.Orders.B02.Complete
