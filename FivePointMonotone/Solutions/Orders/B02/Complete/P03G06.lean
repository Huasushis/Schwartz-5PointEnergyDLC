import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry03_69 from batch03Witnesses 69 bits 65 axes [130] claims 1 cuts [48, 96, 144, 162]
theorem geometry03_69 : PositiveResidual batch03Witnesses[69]! := local_geometry03_69
geometric_case local_geometry03_70 from batch03Witnesses 70 bits 106 axes [60] claims 1 cuts [48, 96, 144, 192, 197]
theorem geometry03_70 : PositiveResidual batch03Witnesses[70]! := local_geometry03_70
geometric_case local_geometry03_72 from batch03Witnesses 72 bits 81 axes [47] claims 1 cuts [48, 96, 144, 192]
theorem geometry03_72 : PositiveResidual batch03Witnesses[72]! := local_geometry03_72
geometric_case local_geometry03_73 from batch03Witnesses 73 bits 62 axes [40] claims 1 cuts [48, 96, 144, 152]
theorem geometry03_73 : PositiveResidual batch03Witnesses[73]! := local_geometry03_73
geometric_case local_geometry03_75 from batch03Witnesses 75 bits 77 axes [24] claims 1 cuts [48, 96, 144, 146]
theorem geometry03_75 : PositiveResidual batch03Witnesses[75]! := local_geometry03_75
geometric_case local_geometry03_76 from batch03Witnesses 76 bits 59 axes [18] claims 1 cuts [32, 64, 96, 120]
theorem geometry03_76 : PositiveResidual batch03Witnesses[76]! := local_geometry03_76
geometric_case local_geometry03_78 from batch03Witnesses 78 bits 73 axes [70] claims 1 cuts [48, 96, 144, 173]
theorem geometry03_78 : PositiveResidual batch03Witnesses[78]! := local_geometry03_78
geometric_case local_geometry03_80 from batch03Witnesses 80 bits 56 axes [90] claims 1 cuts [48, 96, 144, 167]
theorem geometry03_80 : PositiveResidual batch03Witnesses[80]! := local_geometry03_80
geometric_case local_geometry03_81 from batch03Witnesses 81 bits 77 axes [60] claims 1 cuts [48, 96, 144, 167]
theorem geometry03_81 : PositiveResidual batch03Witnesses[81]! := local_geometry03_81
geometric_case local_geometry03_82 from batch03Witnesses 82 bits 59 axes [23] claims 1 cuts [48, 96, 129]
theorem geometry03_82 : PositiveResidual batch03Witnesses[82]! := local_geometry03_82
geometric_case local_geometry03_85 from batch03Witnesses 85 bits 56 axes [79] claims 1 cuts [48, 96, 144]
theorem geometry03_85 : PositiveResidual batch03Witnesses[85]! := local_geometry03_85
geometric_case local_geometry03_87 from batch03Witnesses 87 bits 61 axes [14] claims 1 cuts [48, 96, 139]
theorem geometry03_87 : PositiveResidual batch03Witnesses[87]! := local_geometry03_87

end FivePointMonotone.Solutions.Orders.B02.Complete
