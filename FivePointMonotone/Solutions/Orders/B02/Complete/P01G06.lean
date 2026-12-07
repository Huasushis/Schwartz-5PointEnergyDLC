import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry01_62 from batch01Witnesses 62 bits 66 axes [9] claims 1 cuts [32, 64, 96, 128, 148]
theorem geometry01_62 : PositiveResidual batch01Witnesses[62]! := local_geometry01_62
geometric_case local_geometry01_64 from batch01Witnesses 64 bits 76 axes [27] claims 1 cuts [48, 96, 144, 192, 215]
theorem geometry01_64 : PositiveResidual batch01Witnesses[64]! := local_geometry01_64
geometric_case local_geometry01_65 from batch01Witnesses 65 bits 56 axes [119] claims 1 cuts [48, 96, 144, 170]
theorem geometry01_65 : PositiveResidual batch01Witnesses[65]! := local_geometry01_65
geometric_case local_geometry01_67 from batch01Witnesses 67 bits 76 axes [80] claims 1 cuts [48, 96, 144, 192, 205]
theorem geometry01_67 : PositiveResidual batch01Witnesses[67]! := local_geometry01_67
geometric_case local_geometry01_68 from batch01Witnesses 68 bits 88 axes [80] claims 1 cuts [48, 96, 144, 192, 203]
theorem geometry01_68 : PositiveResidual batch01Witnesses[68]! := local_geometry01_68
geometric_case local_geometry01_69 from batch01Witnesses 69 bits 81 axes [17] claims 1 cuts [48, 96, 144, 160]
theorem geometry01_69 : PositiveResidual batch01Witnesses[69]! := local_geometry01_69
geometric_case local_geometry01_72 from batch01Witnesses 72 bits 93 axes [60] claims 1 cuts [48, 96, 144, 190]
theorem geometry01_72 : PositiveResidual batch01Witnesses[72]! := local_geometry01_72
geometric_case local_geometry01_73 from batch01Witnesses 73 bits 74 axes [19] claims 1 cuts [48, 96, 144, 151]
theorem geometry01_73 : PositiveResidual batch01Witnesses[73]! := local_geometry01_73
geometric_case local_geometry01_74 from batch01Witnesses 74 bits 95 axes [50] claims 1 cuts [48, 96, 144, 182]
theorem geometry01_74 : PositiveResidual batch01Witnesses[74]! := local_geometry01_74
geometric_case local_geometry01_75 from batch01Witnesses 75 bits 88 axes [45] claims 1 cuts [48, 96, 144, 180]
theorem geometry01_75 : PositiveResidual batch01Witnesses[75]! := local_geometry01_75
geometric_case local_geometry01_79 from batch01Witnesses 79 bits 115 axes [61] claims 1 cuts [48, 96, 144, 192, 213]
theorem geometry01_79 : PositiveResidual batch01Witnesses[79]! := local_geometry01_79
geometric_case local_geometry01_80 from batch01Witnesses 80 bits 64 axes [74] claims 1 cuts [48, 96, 144, 166]
theorem geometry01_80 : PositiveResidual batch01Witnesses[80]! := local_geometry01_80

end FivePointMonotone.Solutions.Orders.B02.Complete
