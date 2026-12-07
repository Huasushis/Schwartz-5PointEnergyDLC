import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry01_49 from batch01Witnesses 49 bits 106 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 340]
theorem geometry01_49 : PositiveResidual batch01Witnesses[49]! := local_geometry01_49
geometric_case local_geometry01_50 from batch01Witnesses 50 bits 116 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 334]
theorem geometry01_50 : PositiveResidual batch01Witnesses[50]! := local_geometry01_50
geometric_case local_geometry01_51 from batch01Witnesses 51 bits 81 axes [17] claims 1 cuts [32, 64, 96, 128, 160, 173]
theorem geometry01_51 : PositiveResidual batch01Witnesses[51]! := local_geometry01_51
geometric_case local_geometry01_52 from batch01Witnesses 52 bits 79 axes [70] claims 1 cuts [48, 96, 144, 192, 208]
theorem geometry01_52 : PositiveResidual batch01Witnesses[52]! := local_geometry01_52
geometric_case local_geometry01_53 from batch01Witnesses 53 bits 87 axes [17] claims 1 cuts [48, 96, 144, 192, 206]
theorem geometry01_53 : PositiveResidual batch01Witnesses[53]! := local_geometry01_53
geometric_case local_geometry01_54 from batch01Witnesses 54 bits 86 axes [80] claims 1 cuts [48, 96, 144, 192, 200]
theorem geometry01_54 : PositiveResidual batch01Witnesses[54]! := local_geometry01_54
geometric_case local_geometry01_55 from batch01Witnesses 55 bits 68 axes [24] claims 1 cuts [32, 64, 96, 128, 160, 162]
theorem geometry01_55 : PositiveResidual batch01Witnesses[55]! := local_geometry01_55
geometric_case local_geometry01_56 from batch01Witnesses 56 bits 82 axes [80] claims 1 cuts [48, 96, 144, 192, 196]
theorem geometry01_56 : PositiveResidual batch01Witnesses[56]! := local_geometry01_56
geometric_case local_geometry01_57 from batch01Witnesses 57 bits 57 axes [20] claims 1 cuts [32, 64, 96, 128, 158]
theorem geometry01_57 : PositiveResidual batch01Witnesses[57]! := local_geometry01_57
geometric_case local_geometry01_58 from batch01Witnesses 58 bits 91 axes [80] claims 1 cuts [48, 96, 144, 192, 235]
theorem geometry01_58 : PositiveResidual batch01Witnesses[58]! := local_geometry01_58
geometric_case local_geometry01_59 from batch01Witnesses 59 bits 86 axes [44] claims 1 cuts [48, 96, 144, 186]
theorem geometry01_59 : PositiveResidual batch01Witnesses[59]! := local_geometry01_59
geometric_case local_geometry01_61 from batch01Witnesses 61 bits 70 axes [9] claims 1 cuts [48, 96, 144, 180]
theorem geometry01_61 : PositiveResidual batch01Witnesses[61]! := local_geometry01_61

end FivePointMonotone.Solutions.Orders.B02.Complete
