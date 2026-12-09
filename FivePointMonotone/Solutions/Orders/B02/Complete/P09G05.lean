import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry09_50 from batch09Witnesses 50 axes [19] claims 1
theorem geometry09_50 : PositiveResidual batch09Witnesses[50]! := local_geometry09_50
geometric_case_auto local_geometry09_52 from batch09Witnesses 52 axes [24] claims 1
theorem geometry09_52 : PositiveResidual batch09Witnesses[52]! := local_geometry09_52
geometric_case_auto local_geometry09_53 from batch09Witnesses 53 axes [24] claims 1
theorem geometry09_53 : PositiveResidual batch09Witnesses[53]! := local_geometry09_53
geometric_case_auto local_geometry09_54 from batch09Witnesses 54 axes [54] claims 1
theorem geometry09_54 : PositiveResidual batch09Witnesses[54]! := local_geometry09_54
geometric_case_auto local_geometry09_55 from batch09Witnesses 55 axes [27] claims 1
theorem geometry09_55 : PositiveResidual batch09Witnesses[55]! := local_geometry09_55
geometric_case_auto local_geometry09_56 from batch09Witnesses 56 axes [90] claims 1
theorem geometry09_56 : PositiveResidual batch09Witnesses[56]! := local_geometry09_56
geometric_case_auto local_geometry09_57 from batch09Witnesses 57 axes [90] claims 1
theorem geometry09_57 : PositiveResidual batch09Witnesses[57]! := local_geometry09_57
geometric_case_auto local_geometry09_58 from batch09Witnesses 58 axes [90] claims 1
theorem geometry09_58 : PositiveResidual batch09Witnesses[58]! := local_geometry09_58
geometric_case_auto local_geometry09_59 from batch09Witnesses 59 axes [90] claims 1
theorem geometry09_59 : PositiveResidual batch09Witnesses[59]! := local_geometry09_59
geometric_case_auto local_geometry09_60 from batch09Witnesses 60 axes [37] claims 1
theorem geometry09_60 : PositiveResidual batch09Witnesses[60]! := local_geometry09_60
geometric_case_auto local_geometry09_62 from batch09Witnesses 62 axes [85] claims 1
theorem geometry09_62 : PositiveResidual batch09Witnesses[62]! := local_geometry09_62
geometric_case_auto local_geometry09_63 from batch09Witnesses 63 axes [80] claims 1
theorem geometry09_63 : PositiveResidual batch09Witnesses[63]! := local_geometry09_63

end FivePointMonotone.Solutions.Orders.B02.Complete
