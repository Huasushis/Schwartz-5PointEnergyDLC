import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry08_0 from batch08Witnesses 0 axes [24] claims 106
theorem geometry08_0 : PositiveResidual batch08Witnesses[0]! := local_geometry08_0
geometric_case_auto local_geometry08_1 from batch08Witnesses 1 axes [180] claims 56
theorem geometry08_1 : PositiveResidual batch08Witnesses[1]! := local_geometry08_1
geometric_case_auto local_geometry08_2 from batch08Witnesses 2 axes [150] claims 50
theorem geometry08_2 : PositiveResidual batch08Witnesses[2]! := local_geometry08_2
geometric_case_auto local_geometry08_3 from batch08Witnesses 3 axes [110] claims 1
theorem geometry08_3 : PositiveResidual batch08Witnesses[3]! := local_geometry08_3
geometric_case_auto local_geometry08_4 from batch08Witnesses 4 axes [110] claims 1
theorem geometry08_4 : PositiveResidual batch08Witnesses[4]! := local_geometry08_4
geometric_case_auto local_geometry08_5 from batch08Witnesses 5 axes [110] claims 1
theorem geometry08_5 : PositiveResidual batch08Witnesses[5]! := local_geometry08_5
geometric_case_auto local_geometry08_6 from batch08Witnesses 6 axes [100] claims 1
theorem geometry08_6 : PositiveResidual batch08Witnesses[6]! := local_geometry08_6
geometric_case_auto local_geometry08_7 from batch08Witnesses 7 axes [110] claims 1
theorem geometry08_7 : PositiveResidual batch08Witnesses[7]! := local_geometry08_7
geometric_case_auto local_geometry08_8 from batch08Witnesses 8 axes [109] claims 1
theorem geometry08_8 : PositiveResidual batch08Witnesses[8]! := local_geometry08_8
geometric_case_auto local_geometry08_9 from batch08Witnesses 9 axes [100] claims 1
theorem geometry08_9 : PositiveResidual batch08Witnesses[9]! := local_geometry08_9
geometric_case_auto local_geometry08_10 from batch08Witnesses 10 axes [100] claims 1
theorem geometry08_10 : PositiveResidual batch08Witnesses[10]! := local_geometry08_10
geometric_case_auto local_geometry08_11 from batch08Witnesses 11 axes [100] claims 1
theorem geometry08_11 : PositiveResidual batch08Witnesses[11]! := local_geometry08_11

end FivePointMonotone.Solutions.Orders.B02.Complete
