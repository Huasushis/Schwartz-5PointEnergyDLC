import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry07_12 from batch07Witnesses 12 bits 137 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 460]
theorem geometry07_12 : PositiveResidual batch07Witnesses[12]! := local_geometry07_12
geometric_case local_geometry07_13 from batch07Witnesses 13 bits 125 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 451]
theorem geometry07_13 : PositiveResidual batch07Witnesses[13]! := local_geometry07_13
geometric_case local_geometry07_14 from batch07Witnesses 14 bits 159 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 443]
theorem geometry07_14 : PositiveResidual batch07Witnesses[14]! := local_geometry07_14
geometric_case local_geometry07_15 from batch07Witnesses 15 bits 94 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 361]
theorem geometry07_15 : PositiveResidual batch07Witnesses[15]! := local_geometry07_15
geometric_case local_geometry07_16 from batch07Witnesses 16 bits 127 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 357]
theorem geometry07_16 : PositiveResidual batch07Witnesses[16]! := local_geometry07_16
geometric_case local_geometry07_17 from batch07Witnesses 17 bits 149 axes [98] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 420]
theorem geometry07_17 : PositiveResidual batch07Witnesses[17]! := local_geometry07_17
geometric_case local_geometry07_18 from batch07Witnesses 18 bits 96 axes [107] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 414]
theorem geometry07_18 : PositiveResidual batch07Witnesses[18]! := local_geometry07_18
geometric_case local_geometry07_19 from batch07Witnesses 19 bits 129 axes [99] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 405]
theorem geometry07_19 : PositiveResidual batch07Witnesses[19]! := local_geometry07_19
geometric_case local_geometry07_20 from batch07Witnesses 20 bits 89 axes [107] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 402]
theorem geometry07_20 : PositiveResidual batch07Witnesses[20]! := local_geometry07_20
geometric_case local_geometry07_21 from batch07Witnesses 21 bits 96 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 385]
theorem geometry07_21 : PositiveResidual batch07Witnesses[21]! := local_geometry07_21
geometric_case local_geometry07_22 from batch07Witnesses 22 bits 68 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 316]
theorem geometry07_22 : PositiveResidual batch07Witnesses[22]! := local_geometry07_22
geometric_case local_geometry07_23 from batch07Witnesses 23 bits 114 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 459]
theorem geometry07_23 : PositiveResidual batch07Witnesses[23]! := local_geometry07_23

end FivePointMonotone.Solutions.Orders.B02.Complete
