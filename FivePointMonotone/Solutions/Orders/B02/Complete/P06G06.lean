import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry06_63 from batch06Witnesses 63 bits 79 axes [80] claims 1 cuts [48, 96, 144, 192, 220]
theorem geometry06_63 : PositiveResidual batch06Witnesses[63]! := local_geometry06_63
geometric_case local_geometry06_64 from batch06Witnesses 64 bits 82 axes [67] claims 1 cuts [48, 96, 144, 177]
theorem geometry06_64 : PositiveResidual batch06Witnesses[64]! := local_geometry06_64
geometric_case local_geometry06_65 from batch06Witnesses 65 bits 63 axes [100] claims 1 cuts [48, 96, 144, 173]
theorem geometry06_65 : PositiveResidual batch06Witnesses[65]! := local_geometry06_65
geometric_case local_geometry06_66 from batch06Witnesses 66 bits 65 axes [27] claims 1 cuts [48, 96, 144, 171]
theorem geometry06_66 : PositiveResidual batch06Witnesses[66]! := local_geometry06_66
geometric_case local_geometry06_67 from batch06Witnesses 67 bits 86 axes [25] claims 1 cuts [48, 96, 144, 168]
theorem geometry06_67 : PositiveResidual batch06Witnesses[67]! := local_geometry06_67
geometric_case local_geometry06_68 from batch06Witnesses 68 bits 82 axes [60] claims 1 cuts [48, 96, 144, 192, 205]
theorem geometry06_68 : PositiveResidual batch06Witnesses[68]! := local_geometry06_68
geometric_case local_geometry06_69 from batch06Witnesses 69 bits 56 axes [110] claims 1 cuts [48, 96, 144, 164]
theorem geometry06_69 : PositiveResidual batch06Witnesses[69]! := local_geometry06_69
geometric_case local_geometry06_70 from batch06Witnesses 70 bits 101 axes [70] claims 1 cuts [48, 96, 144, 192, 198]
theorem geometry06_70 : PositiveResidual batch06Witnesses[70]! := local_geometry06_70
geometric_case local_geometry06_71 from batch06Witnesses 71 bits 58 axes [17] claims 1 cuts [48, 96, 144, 159]
theorem geometry06_71 : PositiveResidual batch06Witnesses[71]! := local_geometry06_71
geometric_case local_geometry06_72 from batch06Witnesses 72 bits 56 axes [110] claims 1 cuts [48, 96, 144, 192, 193]
theorem geometry06_72 : PositiveResidual batch06Witnesses[72]! := local_geometry06_72
geometric_case local_geometry06_73 from batch06Witnesses 73 bits 93 axes [27] claims 1 cuts [48, 96, 144, 188]
theorem geometry06_73 : PositiveResidual batch06Witnesses[73]! := local_geometry06_73
geometric_case local_geometry06_74 from batch06Witnesses 74 bits 85 axes [34] claims 1 cuts [48, 96, 144, 187]
theorem geometry06_74 : PositiveResidual batch06Witnesses[74]! := local_geometry06_74

end FivePointMonotone.Solutions.Orders.B02.Complete
