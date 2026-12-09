import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry10_0 from batch10Witnesses 0 axes [150] claims 56
theorem geometry10_0 : PositiveResidual batch10Witnesses[0]! := local_geometry10_0
geometric_case_auto local_geometry10_1 from batch10Witnesses 1 axes [127] claims 94
theorem geometry10_1 : PositiveResidual batch10Witnesses[1]! := local_geometry10_1
geometric_case_auto local_geometry10_2 from batch10Witnesses 2 axes [120] claims 13
theorem geometry10_2 : PositiveResidual batch10Witnesses[2]! := local_geometry10_2
geometric_case_auto local_geometry10_3 from batch10Witnesses 3 axes [110] claims 1
theorem geometry10_3 : PositiveResidual batch10Witnesses[3]! := local_geometry10_3
geometric_case_auto local_geometry10_4 from batch10Witnesses 4 axes [110] claims 1
theorem geometry10_4 : PositiveResidual batch10Witnesses[4]! := local_geometry10_4
geometric_case_auto local_geometry10_5 from batch10Witnesses 5 axes [110] claims 1
theorem geometry10_5 : PositiveResidual batch10Witnesses[5]! := local_geometry10_5
geometric_case_auto local_geometry10_6 from batch10Witnesses 6 axes [117] claims 1
theorem geometry10_6 : PositiveResidual batch10Witnesses[6]! := local_geometry10_6
geometric_case_auto local_geometry10_7 from batch10Witnesses 7 axes [110] claims 1
theorem geometry10_7 : PositiveResidual batch10Witnesses[7]! := local_geometry10_7
geometric_case_auto local_geometry10_8 from batch10Witnesses 8 axes [110] claims 1
theorem geometry10_8 : PositiveResidual batch10Witnesses[8]! := local_geometry10_8
geometric_case_auto local_geometry10_9 from batch10Witnesses 9 axes [117] claims 1
theorem geometry10_9 : PositiveResidual batch10Witnesses[9]! := local_geometry10_9
geometric_case_auto local_geometry10_10 from batch10Witnesses 10 axes [100] claims 1
theorem geometry10_10 : PositiveResidual batch10Witnesses[10]! := local_geometry10_10
geometric_case_auto local_geometry10_11 from batch10Witnesses 11 axes [100] claims 1
theorem geometry10_11 : PositiveResidual batch10Witnesses[11]! := local_geometry10_11

end FivePointMonotone.Solutions.Orders.B02.Complete
