import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry12_24 from batch12Witnesses 24 axes [90] claims 1
theorem geometry12_24 : PositiveResidual batch12Witnesses[24]! := local_geometry12_24
geometric_case_auto local_geometry12_25 from batch12Witnesses 25 axes [100] claims 1
theorem geometry12_25 : PositiveResidual batch12Witnesses[25]! := local_geometry12_25
geometric_case_auto local_geometry12_26 from batch12Witnesses 26 axes [100] claims 1
theorem geometry12_26 : PositiveResidual batch12Witnesses[26]! := local_geometry12_26
geometric_case_auto local_geometry12_27 from batch12Witnesses 27 axes [89] claims 1
theorem geometry12_27 : PositiveResidual batch12Witnesses[27]! := local_geometry12_27
geometric_case_auto local_geometry12_28 from batch12Witnesses 28 axes [100] claims 1
theorem geometry12_28 : PositiveResidual batch12Witnesses[28]! := local_geometry12_28
geometric_case_auto local_geometry12_29 from batch12Witnesses 29 axes [90] claims 1
theorem geometry12_29 : PositiveResidual batch12Witnesses[29]! := local_geometry12_29
geometric_case_auto local_geometry12_30 from batch12Witnesses 30 axes [100] claims 1
theorem geometry12_30 : PositiveResidual batch12Witnesses[30]! := local_geometry12_30
geometric_case_auto local_geometry12_31 from batch12Witnesses 31 axes [90] claims 1
theorem geometry12_31 : PositiveResidual batch12Witnesses[31]! := local_geometry12_31
geometric_case_auto local_geometry12_32 from batch12Witnesses 32 axes [80] claims 1
theorem geometry12_32 : PositiveResidual batch12Witnesses[32]! := local_geometry12_32
geometric_case_auto local_geometry12_33 from batch12Witnesses 33 axes [80] claims 1
theorem geometry12_33 : PositiveResidual batch12Witnesses[33]! := local_geometry12_33
geometric_case_auto local_geometry12_34 from batch12Witnesses 34 axes [100] claims 1
theorem geometry12_34 : PositiveResidual batch12Witnesses[34]! := local_geometry12_34
geometric_case_auto local_geometry12_35 from batch12Witnesses 35 axes [110] claims 1
theorem geometry12_35 : PositiveResidual batch12Witnesses[35]! := local_geometry12_35

end FivePointMonotone.Solutions.Orders.B02.Complete
