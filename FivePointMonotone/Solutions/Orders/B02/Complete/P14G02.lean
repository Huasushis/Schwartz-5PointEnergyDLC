import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry14_12 from batch14Witnesses 12 bits 147 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 465]
theorem geometry14_12 : PositiveResidual batch14Witnesses[12]! := local_geometry14_12
geometric_case local_geometry14_13 from batch14Witnesses 13 bits 115 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 455]
theorem geometry14_13 : PositiveResidual batch14Witnesses[13]! := local_geometry14_13
geometric_case local_geometry14_14 from batch14Witnesses 14 bits 138 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 445]
theorem geometry14_14 : PositiveResidual batch14Witnesses[14]! := local_geometry14_14
geometric_case local_geometry14_15 from batch14Witnesses 15 bits 109 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 438]
theorem geometry14_15 : PositiveResidual batch14Witnesses[15]! := local_geometry14_15
geometric_case local_geometry14_16 from batch14Witnesses 16 bits 133 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 435]
theorem geometry14_16 : PositiveResidual batch14Witnesses[16]! := local_geometry14_16
geometric_case local_geometry14_17 from batch14Witnesses 17 bits 119 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 426]
theorem geometry14_17 : PositiveResidual batch14Witnesses[17]! := local_geometry14_17
geometric_case local_geometry14_18 from batch14Witnesses 18 bits 103 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 416]
theorem geometry14_18 : PositiveResidual batch14Witnesses[18]! := local_geometry14_18
geometric_case local_geometry14_19 from batch14Witnesses 19 bits 78 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 406]
theorem geometry14_19 : PositiveResidual batch14Witnesses[19]! := local_geometry14_19
geometric_case local_geometry14_20 from batch14Witnesses 20 bits 60 axes [120] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 330]
theorem geometry14_20 : PositiveResidual batch14Witnesses[20]! := local_geometry14_20
geometric_case local_geometry14_21 from batch14Witnesses 21 bits 146 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 393]
theorem geometry14_21 : PositiveResidual batch14Witnesses[21]! := local_geometry14_21
geometric_case local_geometry14_22 from batch14Witnesses 22 bits 148 axes [97] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 378]
theorem geometry14_22 : PositiveResidual batch14Witnesses[22]! := local_geometry14_22
geometric_case local_geometry14_23 from batch14Witnesses 23 bits 142 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 370]
theorem geometry14_23 : PositiveResidual batch14Witnesses[23]! := local_geometry14_23

end FivePointMonotone.Solutions.Orders.B02.Complete
