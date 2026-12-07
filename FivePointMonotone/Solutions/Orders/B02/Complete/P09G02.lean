import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry09_13 from batch09Witnesses 13 bits 123 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 452]
theorem geometry09_13 : PositiveResidual batch09Witnesses[13]! := local_geometry09_13
geometric_case local_geometry09_14 from batch09Witnesses 14 bits 127 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 446]
theorem geometry09_14 : PositiveResidual batch09Witnesses[14]! := local_geometry09_14
geometric_case local_geometry09_15 from batch09Witnesses 15 bits 92 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 441]
theorem geometry09_15 : PositiveResidual batch09Witnesses[15]! := local_geometry09_15
geometric_case local_geometry09_16 from batch09Witnesses 16 bits 118 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 433]
theorem geometry09_16 : PositiveResidual batch09Witnesses[16]! := local_geometry09_16
geometric_case local_geometry09_17 from batch09Witnesses 17 bits 107 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 425]
theorem geometry09_17 : PositiveResidual batch09Witnesses[17]! := local_geometry09_17
geometric_case local_geometry09_18 from batch09Witnesses 18 bits 125 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 416]
theorem geometry09_18 : PositiveResidual batch09Witnesses[18]! := local_geometry09_18
geometric_case local_geometry09_19 from batch09Witnesses 19 bits 116 axes [91] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 410]
theorem geometry09_19 : PositiveResidual batch09Witnesses[19]! := local_geometry09_19
geometric_case local_geometry09_20 from batch09Witnesses 20 bits 114 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 396]
theorem geometry09_20 : PositiveResidual batch09Witnesses[20]! := local_geometry09_20
geometric_case local_geometry09_21 from batch09Witnesses 21 bits 73 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 393]
theorem geometry09_21 : PositiveResidual batch09Witnesses[21]! := local_geometry09_21
geometric_case local_geometry09_22 from batch09Witnesses 22 bits 101 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 376]
theorem geometry09_22 : PositiveResidual batch09Witnesses[22]! := local_geometry09_22
geometric_case local_geometry09_24 from batch09Witnesses 24 bits 92 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 351]
theorem geometry09_24 : PositiveResidual batch09Witnesses[24]! := local_geometry09_24
geometric_case local_geometry09_25 from batch09Witnesses 25 bits 102 axes [27] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 289]
theorem geometry09_25 : PositiveResidual batch09Witnesses[25]! := local_geometry09_25

end FivePointMonotone.Solutions.Orders.B02.Complete
