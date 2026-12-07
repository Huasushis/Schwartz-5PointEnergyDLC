import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry11_12 from batch11Witnesses 12 bits 132 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 467]
theorem geometry11_12 : PositiveResidual batch11Witnesses[12]! := local_geometry11_12
geometric_case local_geometry11_13 from batch11Witnesses 13 bits 129 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 375]
theorem geometry11_13 : PositiveResidual batch11Witnesses[13]! := local_geometry11_13
geometric_case local_geometry11_14 from batch11Witnesses 14 bits 107 axes [118] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 367]
theorem geometry11_14 : PositiveResidual batch11Witnesses[14]! := local_geometry11_14
geometric_case local_geometry11_15 from batch11Witnesses 15 bits 118 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 442]
theorem geometry11_15 : PositiveResidual batch11Witnesses[15]! := local_geometry11_15
geometric_case local_geometry11_16 from batch11Witnesses 16 bits 111 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 433]
theorem geometry11_16 : PositiveResidual batch11Witnesses[16]! := local_geometry11_16
geometric_case local_geometry11_17 from batch11Witnesses 17 bits 99 axes [110] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 423]
theorem geometry11_17 : PositiveResidual batch11Witnesses[17]! := local_geometry11_17
geometric_case local_geometry11_18 from batch11Witnesses 18 bits 124 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 344]
theorem geometry11_18 : PositiveResidual batch11Witnesses[18]! := local_geometry11_18
geometric_case local_geometry11_19 from batch11Witnesses 19 bits 116 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 412]
theorem geometry11_19 : PositiveResidual batch11Witnesses[19]! := local_geometry11_19
geometric_case local_geometry11_20 from batch11Witnesses 20 bits 134 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 396]
theorem geometry11_20 : PositiveResidual batch11Witnesses[20]! := local_geometry11_20
geometric_case local_geometry11_21 from batch11Witnesses 21 bits 71 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 390]
theorem geometry11_21 : PositiveResidual batch11Witnesses[21]! := local_geometry11_21
geometric_case local_geometry11_22 from batch11Witnesses 22 bits 105 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 381]
theorem geometry11_22 : PositiveResidual batch11Witnesses[22]! := local_geometry11_22
geometric_case local_geometry11_23 from batch11Witnesses 23 bits 95 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 301]
theorem geometry11_23 : PositiveResidual batch11Witnesses[23]! := local_geometry11_23

end FivePointMonotone.Solutions.Orders.B02.Complete
