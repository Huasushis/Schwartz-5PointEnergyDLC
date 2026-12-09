import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry01_49 from batch01Witnesses 49 axes [80] claims 1
theorem geometry01_49 : PositiveResidual batch01Witnesses[49]! := local_geometry01_49
geometric_case_auto local_geometry01_50 from batch01Witnesses 50 axes [80] claims 1
theorem geometry01_50 : PositiveResidual batch01Witnesses[50]! := local_geometry01_50
geometric_case_auto local_geometry01_51 from batch01Witnesses 51 axes [17] claims 1
theorem geometry01_51 : PositiveResidual batch01Witnesses[51]! := local_geometry01_51
geometric_case_auto local_geometry01_52 from batch01Witnesses 52 axes [70] claims 1
theorem geometry01_52 : PositiveResidual batch01Witnesses[52]! := local_geometry01_52
geometric_case_auto local_geometry01_53 from batch01Witnesses 53 axes [17] claims 1
theorem geometry01_53 : PositiveResidual batch01Witnesses[53]! := local_geometry01_53
geometric_case_auto local_geometry01_54 from batch01Witnesses 54 axes [80] claims 1
theorem geometry01_54 : PositiveResidual batch01Witnesses[54]! := local_geometry01_54
geometric_case_auto local_geometry01_55 from batch01Witnesses 55 axes [24] claims 1
theorem geometry01_55 : PositiveResidual batch01Witnesses[55]! := local_geometry01_55
geometric_case_auto local_geometry01_56 from batch01Witnesses 56 axes [80] claims 1
theorem geometry01_56 : PositiveResidual batch01Witnesses[56]! := local_geometry01_56
geometric_case_auto local_geometry01_57 from batch01Witnesses 57 axes [20] claims 1
theorem geometry01_57 : PositiveResidual batch01Witnesses[57]! := local_geometry01_57
geometric_case_auto local_geometry01_58 from batch01Witnesses 58 axes [80] claims 1
theorem geometry01_58 : PositiveResidual batch01Witnesses[58]! := local_geometry01_58
geometric_case_auto local_geometry01_59 from batch01Witnesses 59 axes [44] claims 1
theorem geometry01_59 : PositiveResidual batch01Witnesses[59]! := local_geometry01_59
geometric_case_auto local_geometry01_61 from batch01Witnesses 61 axes [9] claims 1
theorem geometry01_61 : PositiveResidual batch01Witnesses[61]! := local_geometry01_61

end FivePointMonotone.Solutions.Orders.B02.Complete
