import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry08_12 from batch08Witnesses 12 bits 124 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 462]
theorem geometry08_12 : PositiveResidual batch08Witnesses[12]! := local_geometry08_12
geometric_case local_geometry08_13 from batch08Witnesses 13 bits 142 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 448]
theorem geometry08_13 : PositiveResidual batch08Witnesses[13]! := local_geometry08_13
geometric_case local_geometry08_14 from batch08Witnesses 14 bits 107 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 444]
theorem geometry08_14 : PositiveResidual batch08Witnesses[14]! := local_geometry08_14
geometric_case local_geometry08_15 from batch08Witnesses 15 bits 128 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 438]
theorem geometry08_15 : PositiveResidual batch08Witnesses[15]! := local_geometry08_15
geometric_case local_geometry08_16 from batch08Witnesses 16 bits 120 axes [107] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 431]
theorem geometry08_16 : PositiveResidual batch08Witnesses[16]! := local_geometry08_16
geometric_case local_geometry08_17 from batch08Witnesses 17 bits 145 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 349]
theorem geometry08_17 : PositiveResidual batch08Witnesses[17]! := local_geometry08_17
geometric_case local_geometry08_18 from batch08Witnesses 18 bits 124 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 413]
theorem geometry08_18 : PositiveResidual batch08Witnesses[18]! := local_geometry08_18
geometric_case local_geometry08_19 from batch08Witnesses 19 bits 73 axes [107] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 405]
theorem geometry08_19 : PositiveResidual batch08Witnesses[19]! := local_geometry08_19
geometric_case local_geometry08_20 from batch08Witnesses 20 bits 117 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 399]
theorem geometry08_20 : PositiveResidual batch08Witnesses[20]! := local_geometry08_20
geometric_case local_geometry08_21 from batch08Witnesses 21 bits 110 axes [110] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 393]
theorem geometry08_21 : PositiveResidual batch08Witnesses[21]! := local_geometry08_21
geometric_case local_geometry08_22 from batch08Witnesses 22 bits 81 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 377]
theorem geometry08_22 : PositiveResidual batch08Witnesses[22]! := local_geometry08_22
geometric_case local_geometry08_23 from batch08Witnesses 23 bits 120 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 371]
theorem geometry08_23 : PositiveResidual batch08Witnesses[23]! := local_geometry08_23

end FivePointMonotone.Solutions.Orders.B02.Complete
