import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry04_49 from batch04Witnesses 49 axes [56] claims 1
theorem geometry04_49 : PositiveResidual batch04Witnesses[49]! := local_geometry04_49
geometric_case_auto local_geometry04_52 from batch04Witnesses 52 axes [80] claims 1
theorem geometry04_52 : PositiveResidual batch04Witnesses[52]! := local_geometry04_52
geometric_case_auto local_geometry04_53 from batch04Witnesses 53 axes [97] claims 1
theorem geometry04_53 : PositiveResidual batch04Witnesses[53]! := local_geometry04_53
geometric_case_auto local_geometry04_54 from batch04Witnesses 54 axes [37] claims 1
theorem geometry04_54 : PositiveResidual batch04Witnesses[54]! := local_geometry04_54
geometric_case_auto local_geometry04_55 from batch04Witnesses 55 axes [80] claims 1
theorem geometry04_55 : PositiveResidual batch04Witnesses[55]! := local_geometry04_55
geometric_case_auto local_geometry04_56 from batch04Witnesses 56 axes [81] claims 1
theorem geometry04_56 : PositiveResidual batch04Witnesses[56]! := local_geometry04_56
geometric_case_auto local_geometry04_57 from batch04Witnesses 57 axes [50] claims 1
theorem geometry04_57 : PositiveResidual batch04Witnesses[57]! := local_geometry04_57
geometric_case_auto local_geometry04_58 from batch04Witnesses 58 axes [47] claims 1
theorem geometry04_58 : PositiveResidual batch04Witnesses[58]! := local_geometry04_58
geometric_case_auto local_geometry04_60 from batch04Witnesses 60 axes [25] claims 1
theorem geometry04_60 : PositiveResidual batch04Witnesses[60]! := local_geometry04_60
geometric_case_auto local_geometry04_61 from batch04Witnesses 61 axes [80] claims 1
theorem geometry04_61 : PositiveResidual batch04Witnesses[61]! := local_geometry04_61
geometric_case_auto local_geometry04_62 from batch04Witnesses 62 axes [83] claims 1
theorem geometry04_62 : PositiveResidual batch04Witnesses[62]! := local_geometry04_62
geometric_case_auto local_geometry04_63 from batch04Witnesses 63 axes [51] claims 1
theorem geometry04_63 : PositiveResidual batch04Witnesses[63]! := local_geometry04_63

end FivePointMonotone.Solutions.Orders.B02.Complete
