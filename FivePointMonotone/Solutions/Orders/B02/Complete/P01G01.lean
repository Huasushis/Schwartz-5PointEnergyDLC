import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry01_0 from batch01Witnesses 0 axes [150] claims 90
theorem geometry01_0 : PositiveResidual batch01Witnesses[0]! := local_geometry01_0
geometric_case_auto local_geometry01_1 from batch01Witnesses 1 axes [330] claims 120
theorem geometry01_1 : PositiveResidual batch01Witnesses[1]! := local_geometry01_1
geometric_case_auto local_geometry01_2 from batch01Witnesses 2 axes [160] claims 64
theorem geometry01_2 : PositiveResidual batch01Witnesses[2]! := local_geometry01_2
geometric_case_auto local_geometry01_3 from batch01Witnesses 3 axes [110] claims 1
theorem geometry01_3 : PositiveResidual batch01Witnesses[3]! := local_geometry01_3
geometric_case_auto local_geometry01_4 from batch01Witnesses 4 axes [110] claims 1
theorem geometry01_4 : PositiveResidual batch01Witnesses[4]! := local_geometry01_4
geometric_case_auto local_geometry01_5 from batch01Witnesses 5 axes [101] claims 1
theorem geometry01_5 : PositiveResidual batch01Witnesses[5]! := local_geometry01_5
geometric_case_auto local_geometry01_7 from batch01Witnesses 7 axes [117] claims 1
theorem geometry01_7 : PositiveResidual batch01Witnesses[7]! := local_geometry01_7
geometric_case_auto local_geometry01_8 from batch01Witnesses 8 axes [110] claims 1
theorem geometry01_8 : PositiveResidual batch01Witnesses[8]! := local_geometry01_8
geometric_case_auto local_geometry01_9 from batch01Witnesses 9 axes [100] claims 1
theorem geometry01_9 : PositiveResidual batch01Witnesses[9]! := local_geometry01_9
geometric_case_auto local_geometry01_10 from batch01Witnesses 10 axes [100] claims 1
theorem geometry01_10 : PositiveResidual batch01Witnesses[10]! := local_geometry01_10
geometric_case_auto local_geometry01_11 from batch01Witnesses 11 axes [100] claims 1
theorem geometry01_11 : PositiveResidual batch01Witnesses[11]! := local_geometry01_11
geometric_case_auto local_geometry01_12 from batch01Witnesses 12 axes [109] claims 1
theorem geometry01_12 : PositiveResidual batch01Witnesses[12]! := local_geometry01_12

end FivePointMonotone.Solutions.Orders.B02.Complete
