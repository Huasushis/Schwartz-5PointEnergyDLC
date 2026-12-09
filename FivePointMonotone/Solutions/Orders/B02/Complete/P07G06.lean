import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry07_61 from batch07Witnesses 61 axes [80] claims 1
theorem geometry07_61 : PositiveResidual batch07Witnesses[61]! := local_geometry07_61
geometric_case_auto local_geometry07_62 from batch07Witnesses 62 axes [51] claims 1
theorem geometry07_62 : PositiveResidual batch07Witnesses[62]! := local_geometry07_62
geometric_case_auto local_geometry07_64 from batch07Witnesses 64 axes [90] claims 1
theorem geometry07_64 : PositiveResidual batch07Witnesses[64]! := local_geometry07_64
geometric_case_auto local_geometry07_65 from batch07Witnesses 65 axes [82] claims 1
theorem geometry07_65 : PositiveResidual batch07Witnesses[65]! := local_geometry07_65
geometric_case_auto local_geometry07_66 from batch07Witnesses 66 axes [64] claims 1
theorem geometry07_66 : PositiveResidual batch07Witnesses[66]! := local_geometry07_66
geometric_case_auto local_geometry07_67 from batch07Witnesses 67 axes [24] claims 1
theorem geometry07_67 : PositiveResidual batch07Witnesses[67]! := local_geometry07_67
geometric_case_auto local_geometry07_68 from batch07Witnesses 68 axes [60] claims 1
theorem geometry07_68 : PositiveResidual batch07Witnesses[68]! := local_geometry07_68
geometric_case_auto local_geometry07_69 from batch07Witnesses 69 axes [14] claims 1
theorem geometry07_69 : PositiveResidual batch07Witnesses[69]! := local_geometry07_69
geometric_case_auto local_geometry07_70 from batch07Witnesses 70 axes [24] claims 1
theorem geometry07_70 : PositiveResidual batch07Witnesses[70]! := local_geometry07_70
geometric_case_auto local_geometry07_71 from batch07Witnesses 71 axes [31] claims 1
theorem geometry07_71 : PositiveResidual batch07Witnesses[71]! := local_geometry07_71
geometric_case_auto local_geometry07_72 from batch07Witnesses 72 axes [67] claims 1
theorem geometry07_72 : PositiveResidual batch07Witnesses[72]! := local_geometry07_72
geometric_case_auto local_geometry07_73 from batch07Witnesses 73 axes [31] claims 1
theorem geometry07_73 : PositiveResidual batch07Witnesses[73]! := local_geometry07_73

end FivePointMonotone.Solutions.Orders.B02.Complete
