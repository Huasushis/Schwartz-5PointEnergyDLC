import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry14_0 from batch14Witnesses 0 axes [110] claims 8
theorem geometry14_0 : PositiveResidual batch14Witnesses[0]! := local_geometry14_0
geometric_case_auto local_geometry14_1 from batch14Witnesses 1 axes [92] claims 220
theorem geometry14_1 : PositiveResidual batch14Witnesses[1]! := local_geometry14_1
geometric_case_auto local_geometry14_2 from batch14Witnesses 2 axes [24] claims 16
theorem geometry14_2 : PositiveResidual batch14Witnesses[2]! := local_geometry14_2
geometric_case_auto local_geometry14_3 from batch14Witnesses 3 axes [260] claims 20
theorem geometry14_3 : PositiveResidual batch14Witnesses[3]! := local_geometry14_3
geometric_case_auto local_geometry14_4 from batch14Witnesses 4 axes [11] claims 32
theorem geometry14_4 : PositiveResidual batch14Witnesses[4]! := local_geometry14_4
geometric_case_auto local_geometry14_5 from batch14Witnesses 5 axes [110] claims 1
theorem geometry14_5 : PositiveResidual batch14Witnesses[5]! := local_geometry14_5
geometric_case_auto local_geometry14_6 from batch14Witnesses 6 axes [110] claims 1
theorem geometry14_6 : PositiveResidual batch14Witnesses[6]! := local_geometry14_6
geometric_case_auto local_geometry14_7 from batch14Witnesses 7 axes [117] claims 1
theorem geometry14_7 : PositiveResidual batch14Witnesses[7]! := local_geometry14_7
geometric_case_auto local_geometry14_8 from batch14Witnesses 8 axes [110] claims 1
theorem geometry14_8 : PositiveResidual batch14Witnesses[8]! := local_geometry14_8
geometric_case_auto local_geometry14_9 from batch14Witnesses 9 axes [117] claims 1
theorem geometry14_9 : PositiveResidual batch14Witnesses[9]! := local_geometry14_9
geometric_case_auto local_geometry14_10 from batch14Witnesses 10 axes [100] claims 1
theorem geometry14_10 : PositiveResidual batch14Witnesses[10]! := local_geometry14_10
geometric_case_auto local_geometry14_11 from batch14Witnesses 11 axes [107] claims 1
theorem geometry14_11 : PositiveResidual batch14Witnesses[11]! := local_geometry14_11

end FivePointMonotone.Solutions.Orders.B02.Complete
