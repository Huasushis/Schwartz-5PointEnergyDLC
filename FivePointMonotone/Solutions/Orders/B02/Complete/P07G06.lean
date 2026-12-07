import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry07_61 from batch07Witnesses 61 bits 90 axes [80] claims 1 cuts [48, 96, 144, 192, 224]
theorem geometry07_61 : PositiveResidual batch07Witnesses[61]! := local_geometry07_61
geometric_case local_geometry07_62 from batch07Witnesses 62 bits 116 axes [51] claims 1 cuts [48, 96, 144, 192, 222]
theorem geometry07_62 : PositiveResidual batch07Witnesses[62]! := local_geometry07_62
geometric_case local_geometry07_64 from batch07Witnesses 64 bits 68 axes [90] claims 1 cuts [48, 96, 144, 177]
theorem geometry07_64 : PositiveResidual batch07Witnesses[64]! := local_geometry07_64
geometric_case local_geometry07_65 from batch07Witnesses 65 bits 95 axes [82] claims 1 cuts [48, 96, 144, 192, 214]
theorem geometry07_65 : PositiveResidual batch07Witnesses[65]! := local_geometry07_65
geometric_case local_geometry07_66 from batch07Witnesses 66 bits 106 axes [64] claims 1 cuts [48, 96, 144, 192, 211]
theorem geometry07_66 : PositiveResidual batch07Witnesses[66]! := local_geometry07_66
geometric_case local_geometry07_67 from batch07Witnesses 67 bits 61 axes [24] claims 1 cuts [48, 96, 144, 168]
theorem geometry07_67 : PositiveResidual batch07Witnesses[67]! := local_geometry07_67
geometric_case local_geometry07_68 from batch07Witnesses 68 bits 103 axes [60] claims 1 cuts [48, 96, 144, 192, 205]
theorem geometry07_68 : PositiveResidual batch07Witnesses[68]! := local_geometry07_68
geometric_case local_geometry07_69 from batch07Witnesses 69 bits 76 axes [14] claims 1 cuts [48, 96, 144, 192, 202]
theorem geometry07_69 : PositiveResidual batch07Witnesses[69]! := local_geometry07_69
geometric_case local_geometry07_70 from batch07Witnesses 70 bits 65 axes [24] claims 1 cuts [48, 96, 144, 161]
theorem geometry07_70 : PositiveResidual batch07Witnesses[70]! := local_geometry07_70
geometric_case local_geometry07_71 from batch07Witnesses 71 bits 79 axes [31] claims 1 cuts [48, 96, 144, 158]
theorem geometry07_71 : PositiveResidual batch07Witnesses[71]! := local_geometry07_71
geometric_case local_geometry07_72 from batch07Witnesses 72 bits 96 axes [67] claims 1 cuts [48, 96, 144, 192, 193]
theorem geometry07_72 : PositiveResidual batch07Witnesses[72]! := local_geometry07_72
geometric_case local_geometry07_73 from batch07Witnesses 73 bits 75 axes [31] claims 1 cuts [48, 96, 144, 155]
theorem geometry07_73 : PositiveResidual batch07Witnesses[73]! := local_geometry07_73

end FivePointMonotone.Solutions.Orders.B02.Complete
