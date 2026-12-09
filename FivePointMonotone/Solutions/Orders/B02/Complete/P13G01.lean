import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry13_0 from batch13Witnesses 0 axes [3600] claims 84
theorem geometry13_0 : PositiveResidual batch13Witnesses[0]! := local_geometry13_0
geometric_case_auto local_geometry13_1 from batch13Witnesses 1 axes [37] claims 12
theorem geometry13_1 : PositiveResidual batch13Witnesses[1]! := local_geometry13_1
geometric_case_auto local_geometry13_2 from batch13Witnesses 2 axes [24] claims 8
theorem geometry13_2 : PositiveResidual batch13Witnesses[2]! := local_geometry13_2
geometric_case_auto local_geometry13_3 from batch13Witnesses 3 axes [110] claims 1
theorem geometry13_3 : PositiveResidual batch13Witnesses[3]! := local_geometry13_3
geometric_case_auto local_geometry13_4 from batch13Witnesses 4 axes [110] claims 1
theorem geometry13_4 : PositiveResidual batch13Witnesses[4]! := local_geometry13_4
geometric_case_auto local_geometry13_5 from batch13Witnesses 5 axes [110] claims 1
theorem geometry13_5 : PositiveResidual batch13Witnesses[5]! := local_geometry13_5
geometric_case_auto local_geometry13_6 from batch13Witnesses 6 axes [110] claims 1
theorem geometry13_6 : PositiveResidual batch13Witnesses[6]! := local_geometry13_6
geometric_case_auto local_geometry13_7 from batch13Witnesses 7 axes [110] claims 1
theorem geometry13_7 : PositiveResidual batch13Witnesses[7]! := local_geometry13_7
geometric_case_auto local_geometry13_8 from batch13Witnesses 8 axes [101] claims 1
theorem geometry13_8 : PositiveResidual batch13Witnesses[8]! := local_geometry13_8
geometric_case_auto local_geometry13_9 from batch13Witnesses 9 axes [100] claims 1
theorem geometry13_9 : PositiveResidual batch13Witnesses[9]! := local_geometry13_9
geometric_case_auto local_geometry13_10 from batch13Witnesses 10 axes [100] claims 1
theorem geometry13_10 : PositiveResidual batch13Witnesses[10]! := local_geometry13_10
geometric_case_auto local_geometry13_11 from batch13Witnesses 11 axes [100] claims 1
theorem geometry13_11 : PositiveResidual batch13Witnesses[11]! := local_geometry13_11

end FivePointMonotone.Solutions.Orders.B02.Complete
