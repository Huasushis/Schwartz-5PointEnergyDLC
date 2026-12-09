import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry12_36 from batch12Witnesses 36 axes [80] claims 1
theorem geometry12_36 : PositiveResidual batch12Witnesses[36]! := local_geometry12_36
geometric_case_auto local_geometry12_37 from batch12Witnesses 37 axes [91] claims 1
theorem geometry12_37 : PositiveResidual batch12Witnesses[37]! := local_geometry12_37
geometric_case_auto local_geometry12_38 from batch12Witnesses 38 axes [107] claims 1
theorem geometry12_38 : PositiveResidual batch12Witnesses[38]! := local_geometry12_38
geometric_case_auto local_geometry12_39 from batch12Witnesses 39 axes [67] claims 1
theorem geometry12_39 : PositiveResidual batch12Witnesses[39]! := local_geometry12_39
geometric_case_auto local_geometry12_40 from batch12Witnesses 40 axes [90] claims 1
theorem geometry12_40 : PositiveResidual batch12Witnesses[40]! := local_geometry12_40
geometric_case_auto local_geometry12_41 from batch12Witnesses 41 axes [99] claims 1
theorem geometry12_41 : PositiveResidual batch12Witnesses[41]! := local_geometry12_41
geometric_case_auto local_geometry12_42 from batch12Witnesses 42 axes [88] claims 1
theorem geometry12_42 : PositiveResidual batch12Witnesses[42]! := local_geometry12_42
geometric_case_auto local_geometry12_43 from batch12Witnesses 43 axes [54] claims 1
theorem geometry12_43 : PositiveResidual batch12Witnesses[43]! := local_geometry12_43
geometric_case_auto local_geometry12_44 from batch12Witnesses 44 axes [90] claims 1
theorem geometry12_44 : PositiveResidual batch12Witnesses[44]! := local_geometry12_44
geometric_case_auto local_geometry12_45 from batch12Witnesses 45 axes [100] claims 1
theorem geometry12_45 : PositiveResidual batch12Witnesses[45]! := local_geometry12_45
geometric_case_auto local_geometry12_46 from batch12Witnesses 46 axes [90] claims 1
theorem geometry12_46 : PositiveResidual batch12Witnesses[46]! := local_geometry12_46
geometric_case_auto local_geometry12_47 from batch12Witnesses 47 axes [79] claims 1
theorem geometry12_47 : PositiveResidual batch12Witnesses[47]! := local_geometry12_47

end FivePointMonotone.Solutions.Orders.B02.Complete
