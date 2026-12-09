import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry06_50 from batch06Witnesses 50 axes [100] claims 1
theorem geometry06_50 : PositiveResidual batch06Witnesses[50]! := local_geometry06_50
geometric_case_auto local_geometry06_51 from batch06Witnesses 51 axes [80] claims 1
theorem geometry06_51 : PositiveResidual batch06Witnesses[51]! := local_geometry06_51
geometric_case_auto local_geometry06_52 from batch06Witnesses 52 axes [80] claims 1
theorem geometry06_52 : PositiveResidual batch06Witnesses[52]! := local_geometry06_52
geometric_case_auto local_geometry06_53 from batch06Witnesses 53 axes [17] claims 1
theorem geometry06_53 : PositiveResidual batch06Witnesses[53]! := local_geometry06_53
geometric_case_auto local_geometry06_55 from batch06Witnesses 55 axes [54] claims 1
theorem geometry06_55 : PositiveResidual batch06Witnesses[55]! := local_geometry06_55
geometric_case_auto local_geometry06_56 from batch06Witnesses 56 axes [49] claims 1
theorem geometry06_56 : PositiveResidual batch06Witnesses[56]! := local_geometry06_56
geometric_case_auto local_geometry06_57 from batch06Witnesses 57 axes [98] claims 1
theorem geometry06_57 : PositiveResidual batch06Witnesses[57]! := local_geometry06_57
geometric_case_auto local_geometry06_58 from batch06Witnesses 58 axes [80] claims 1
theorem geometry06_58 : PositiveResidual batch06Witnesses[58]! := local_geometry06_58
geometric_case_auto local_geometry06_59 from batch06Witnesses 59 axes [80] claims 1
theorem geometry06_59 : PositiveResidual batch06Witnesses[59]! := local_geometry06_59
geometric_case_auto local_geometry06_60 from batch06Witnesses 60 axes [85] claims 1
theorem geometry06_60 : PositiveResidual batch06Witnesses[60]! := local_geometry06_60
geometric_case_auto local_geometry06_61 from batch06Witnesses 61 axes [70] claims 1
theorem geometry06_61 : PositiveResidual batch06Witnesses[61]! := local_geometry06_61
geometric_case_auto local_geometry06_62 from batch06Witnesses 62 axes [90] claims 1
theorem geometry06_62 : PositiveResidual batch06Witnesses[62]! := local_geometry06_62

end FivePointMonotone.Solutions.Orders.B02.Complete
