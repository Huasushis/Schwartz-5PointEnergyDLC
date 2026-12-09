import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry04_0 from batch04Witnesses 0 axes [54] claims 41
theorem geometry04_0 : PositiveResidual batch04Witnesses[0]! := local_geometry04_0
geometric_case_auto local_geometry04_1 from batch04Witnesses 1 axes [160] claims 102
theorem geometry04_1 : PositiveResidual batch04Witnesses[1]! := local_geometry04_1
geometric_case_auto local_geometry04_2 from batch04Witnesses 2 axes [109] claims 1
theorem geometry04_2 : PositiveResidual batch04Witnesses[2]! := local_geometry04_2
geometric_case_auto local_geometry04_3 from batch04Witnesses 3 axes [110] claims 1
theorem geometry04_3 : PositiveResidual batch04Witnesses[3]! := local_geometry04_3
geometric_case_auto local_geometry04_5 from batch04Witnesses 5 axes [119] claims 1
theorem geometry04_5 : PositiveResidual batch04Witnesses[5]! := local_geometry04_5
geometric_case_auto local_geometry04_6 from batch04Witnesses 6 axes [110] claims 1
theorem geometry04_6 : PositiveResidual batch04Witnesses[6]! := local_geometry04_6
geometric_case_auto local_geometry04_7 from batch04Witnesses 7 axes [100] claims 1
theorem geometry04_7 : PositiveResidual batch04Witnesses[7]! := local_geometry04_7
geometric_case_auto local_geometry04_8 from batch04Witnesses 8 axes [100] claims 1
theorem geometry04_8 : PositiveResidual batch04Witnesses[8]! := local_geometry04_8
geometric_case_auto local_geometry04_9 from batch04Witnesses 9 axes [100] claims 1
theorem geometry04_9 : PositiveResidual batch04Witnesses[9]! := local_geometry04_9
geometric_case_auto local_geometry04_10 from batch04Witnesses 10 axes [110] claims 1
theorem geometry04_10 : PositiveResidual batch04Witnesses[10]! := local_geometry04_10
geometric_case_auto local_geometry04_11 from batch04Witnesses 11 axes [100] claims 1
theorem geometry04_11 : PositiveResidual batch04Witnesses[11]! := local_geometry04_11
geometric_case_auto local_geometry04_12 from batch04Witnesses 12 axes [100] claims 1
theorem geometry04_12 : PositiveResidual batch04Witnesses[12]! := local_geometry04_12

end FivePointMonotone.Solutions.Orders.B02.Complete
