import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry06_50 from batch06Witnesses 50 bits 56 axes [100] claims 1 cuts [48, 96, 144, 192, 218]
theorem geometry06_50 : PositiveResidual batch06Witnesses[50]! := local_geometry06_50
geometric_case local_geometry06_51 from batch06Witnesses 51 bits 103 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 262]
theorem geometry06_51 : PositiveResidual batch06Witnesses[51]! := local_geometry06_51
geometric_case local_geometry06_52 from batch06Witnesses 52 bits 120 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 331]
theorem geometry06_52 : PositiveResidual batch06Witnesses[52]! := local_geometry06_52
geometric_case local_geometry06_53 from batch06Witnesses 53 bits 84 axes [17] claims 1 cuts [48, 96, 144, 192, 207]
theorem geometry06_53 : PositiveResidual batch06Witnesses[53]! := local_geometry06_53
geometric_case local_geometry06_55 from batch06Witnesses 55 bits 66 axes [54] claims 1 cuts [32, 64, 96, 128, 160, 167]
theorem geometry06_55 : PositiveResidual batch06Witnesses[55]! := local_geometry06_55
geometric_case local_geometry06_56 from batch06Witnesses 56 bits 81 axes [49] claims 1 cuts [48, 96, 144, 192, 197]
theorem geometry06_56 : PositiveResidual batch06Witnesses[56]! := local_geometry06_56
geometric_case local_geometry06_57 from batch06Witnesses 57 bits 81 axes [98] claims 1 cuts [48, 96, 144, 192, 240, 241]
theorem geometry06_57 : PositiveResidual batch06Witnesses[57]! := local_geometry06_57
geometric_case local_geometry06_58 from batch06Witnesses 58 bits 80 axes [80] claims 1 cuts [48, 96, 144, 192, 240]
theorem geometry06_58 : PositiveResidual batch06Witnesses[58]! := local_geometry06_58
geometric_case local_geometry06_59 from batch06Witnesses 59 bits 78 axes [80] claims 1 cuts [48, 96, 144, 192, 232]
theorem geometry06_59 : PositiveResidual batch06Witnesses[59]! := local_geometry06_59
geometric_case local_geometry06_60 from batch06Witnesses 60 bits 62 axes [85] claims 1 cuts [48, 96, 144, 184]
theorem geometry06_60 : PositiveResidual batch06Witnesses[60]! := local_geometry06_60
geometric_case local_geometry06_61 from batch06Witnesses 61 bits 110 axes [70] claims 1 cuts [48, 96, 144, 192, 227]
theorem geometry06_61 : PositiveResidual batch06Witnesses[61]! := local_geometry06_61
geometric_case local_geometry06_62 from batch06Witnesses 62 bits 83 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 281]
theorem geometry06_62 : PositiveResidual batch06Witnesses[62]! := local_geometry06_62

end FivePointMonotone.Solutions.Orders.B02.Complete
