import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry10_12 from batch10Witnesses 12 bits 122 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 387]
theorem geometry10_12 : PositiveResidual batch10Witnesses[12]! := local_geometry10_12
geometric_case local_geometry10_13 from batch10Witnesses 13 bits 124 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 373]
theorem geometry10_13 : PositiveResidual batch10Witnesses[13]! := local_geometry10_13
geometric_case local_geometry10_14 from batch10Witnesses 14 bits 131 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 446]
theorem geometry10_14 : PositiveResidual batch10Witnesses[14]! := local_geometry10_14
geometric_case local_geometry10_15 from batch10Witnesses 15 bits 96 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 439]
theorem geometry10_15 : PositiveResidual batch10Witnesses[15]! := local_geometry10_15
geometric_case local_geometry10_16 from batch10Witnesses 16 bits 120 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 359]
theorem geometry10_16 : PositiveResidual batch10Witnesses[16]! := local_geometry10_16
geometric_case local_geometry10_17 from batch10Witnesses 17 bits 78 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 426]
theorem geometry10_17 : PositiveResidual batch10Witnesses[17]! := local_geometry10_17
geometric_case local_geometry10_18 from batch10Witnesses 18 bits 94 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 415]
theorem geometry10_18 : PositiveResidual batch10Witnesses[18]! := local_geometry10_18
geometric_case local_geometry10_19 from batch10Witnesses 19 bits 117 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 412]
theorem geometry10_19 : PositiveResidual batch10Witnesses[19]! := local_geometry10_19
geometric_case local_geometry10_20 from batch10Witnesses 20 bits 108 axes [99] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 396]
theorem geometry10_20 : PositiveResidual batch10Witnesses[20]! := local_geometry10_20
geometric_case local_geometry10_21 from batch10Witnesses 21 bits 105 axes [107] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 386]
theorem geometry10_21 : PositiveResidual batch10Witnesses[21]! := local_geometry10_21
geometric_case local_geometry10_22 from batch10Witnesses 22 bits 129 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 381]
theorem geometry10_22 : PositiveResidual batch10Witnesses[22]! := local_geometry10_22
geometric_case local_geometry10_23 from batch10Witnesses 23 bits 100 axes [110] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 374]
theorem geometry10_23 : PositiveResidual batch10Witnesses[23]! := local_geometry10_23

end FivePointMonotone.Solutions.Orders.B02.Complete
