import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry11_24 from batch11Witnesses 24 bits 148 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 360]
theorem geometry11_24 : PositiveResidual batch11Witnesses[24]! := local_geometry11_24
geometric_case local_geometry11_25 from batch11Witnesses 25 bits 94 axes [107] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 349]
theorem geometry11_25 : PositiveResidual batch11Witnesses[25]! := local_geometry11_25
geometric_case local_geometry11_26 from batch11Witnesses 26 bits 93 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 279]
theorem geometry11_26 : PositiveResidual batch11Witnesses[26]! := local_geometry11_26
geometric_case local_geometry11_27 from batch11Witnesses 27 bits 127 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 409]
theorem geometry11_27 : PositiveResidual batch11Witnesses[27]! := local_geometry11_27
geometric_case local_geometry11_28 from batch11Witnesses 28 bits 118 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 404]
theorem geometry11_28 : PositiveResidual batch11Witnesses[28]! := local_geometry11_28
geometric_case local_geometry11_29 from batch11Witnesses 29 bits 98 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 262]
theorem geometry11_29 : PositiveResidual batch11Witnesses[29]! := local_geometry11_29
geometric_case local_geometry11_30 from batch11Witnesses 30 bits 109 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 389]
theorem geometry11_30 : PositiveResidual batch11Witnesses[30]! := local_geometry11_30
geometric_case local_geometry11_31 from batch11Witnesses 31 bits 92 axes [99] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 253]
theorem geometry11_31 : PositiveResidual batch11Witnesses[31]! := local_geometry11_31
geometric_case local_geometry11_32 from batch11Witnesses 32 bits 87 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 375]
theorem geometry11_32 : PositiveResidual batch11Witnesses[32]! := local_geometry11_32
geometric_case local_geometry11_33 from batch11Witnesses 33 bits 110 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 368]
theorem geometry11_33 : PositiveResidual batch11Witnesses[33]! := local_geometry11_33
geometric_case local_geometry11_34 from batch11Witnesses 34 bits 96 axes [17] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 239]
theorem geometry11_34 : PositiveResidual batch11Witnesses[34]! := local_geometry11_34
geometric_case local_geometry11_35 from batch11Witnesses 35 bits 109 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 352]
theorem geometry11_35 : PositiveResidual batch11Witnesses[35]! := local_geometry11_35

end FivePointMonotone.Solutions.Orders.B02.Complete
