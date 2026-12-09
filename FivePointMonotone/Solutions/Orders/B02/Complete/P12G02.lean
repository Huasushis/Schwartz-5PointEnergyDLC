import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry12_12 from batch12Witnesses 12 axes [110] claims 1
theorem geometry12_12 : PositiveResidual batch12Witnesses[12]! := local_geometry12_12
geometric_case_auto local_geometry12_13 from batch12Witnesses 13 axes [90] claims 1
theorem geometry12_13 : PositiveResidual batch12Witnesses[13]! := local_geometry12_13
geometric_case_auto local_geometry12_14 from batch12Witnesses 14 axes [17] claims 32
theorem geometry12_14 : PositiveResidual batch12Witnesses[14]! := local_geometry12_14
geometric_case_auto local_geometry12_15 from batch12Witnesses 15 axes [100] claims 1
theorem geometry12_15 : PositiveResidual batch12Witnesses[15]! := local_geometry12_15
geometric_case_auto local_geometry12_16 from batch12Witnesses 16 axes [100] claims 1
theorem geometry12_16 : PositiveResidual batch12Witnesses[16]! := local_geometry12_16
geometric_case_auto local_geometry12_17 from batch12Witnesses 17 axes [100] claims 1
theorem geometry12_17 : PositiveResidual batch12Witnesses[17]! := local_geometry12_17
geometric_case_auto local_geometry12_18 from batch12Witnesses 18 axes [100] claims 1
theorem geometry12_18 : PositiveResidual batch12Witnesses[18]! := local_geometry12_18
geometric_case_auto local_geometry12_19 from batch12Witnesses 19 axes [100] claims 1
theorem geometry12_19 : PositiveResidual batch12Witnesses[19]! := local_geometry12_19
geometric_case_auto local_geometry12_20 from batch12Witnesses 20 axes [100] claims 1
theorem geometry12_20 : PositiveResidual batch12Witnesses[20]! := local_geometry12_20
geometric_case_auto local_geometry12_21 from batch12Witnesses 21 axes [117] claims 1
theorem geometry12_21 : PositiveResidual batch12Witnesses[21]! := local_geometry12_21
geometric_case_auto local_geometry12_22 from batch12Witnesses 22 axes [100] claims 1
theorem geometry12_22 : PositiveResidual batch12Witnesses[22]! := local_geometry12_22
geometric_case_auto local_geometry12_23 from batch12Witnesses 23 axes [112] claims 1
theorem geometry12_23 : PositiveResidual batch12Witnesses[23]! := local_geometry12_23

end FivePointMonotone.Solutions.Orders.B02.Complete
