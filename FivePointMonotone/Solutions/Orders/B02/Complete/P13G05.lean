import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry13_49 from batch13Witnesses 49 axes [80] claims 1
theorem geometry13_49 : PositiveResidual batch13Witnesses[49]! := local_geometry13_49
geometric_case_auto local_geometry13_50 from batch13Witnesses 50 axes [24] claims 1
theorem geometry13_50 : PositiveResidual batch13Witnesses[50]! := local_geometry13_50
geometric_case_auto local_geometry13_52 from batch13Witnesses 52 axes [27] claims 1
theorem geometry13_52 : PositiveResidual batch13Witnesses[52]! := local_geometry13_52
geometric_case_auto local_geometry13_53 from batch13Witnesses 53 axes [17] claims 1
theorem geometry13_53 : PositiveResidual batch13Witnesses[53]! := local_geometry13_53
geometric_case_auto local_geometry13_54 from batch13Witnesses 54 axes [24] claims 1
theorem geometry13_54 : PositiveResidual batch13Witnesses[54]! := local_geometry13_54
geometric_case_auto local_geometry13_55 from batch13Witnesses 55 axes [24] claims 1
theorem geometry13_55 : PositiveResidual batch13Witnesses[55]! := local_geometry13_55
geometric_case_auto local_geometry13_56 from batch13Witnesses 56 axes [21] claims 1
theorem geometry13_56 : PositiveResidual batch13Witnesses[56]! := local_geometry13_56
geometric_case_auto local_geometry13_57 from batch13Witnesses 57 axes [57] claims 1
theorem geometry13_57 : PositiveResidual batch13Witnesses[57]! := local_geometry13_57
geometric_case_auto local_geometry13_58 from batch13Witnesses 58 axes [79] claims 1
theorem geometry13_58 : PositiveResidual batch13Witnesses[58]! := local_geometry13_58
geometric_case_auto local_geometry13_59 from batch13Witnesses 59 axes [57] claims 1
theorem geometry13_59 : PositiveResidual batch13Witnesses[59]! := local_geometry13_59
geometric_case_auto local_geometry13_60 from batch13Witnesses 60 axes [90] claims 1
theorem geometry13_60 : PositiveResidual batch13Witnesses[60]! := local_geometry13_60
geometric_case_auto local_geometry13_61 from batch13Witnesses 61 axes [70] claims 1
theorem geometry13_61 : PositiveResidual batch13Witnesses[61]! := local_geometry13_61

end FivePointMonotone.Solutions.Orders.B02.Complete
