import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry07_24 from batch07Witnesses 24 bits 129 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 354]
theorem geometry07_24 : PositiveResidual batch07Witnesses[24]! := local_geometry07_24
geometric_case local_geometry07_25 from batch07Witnesses 25 bits 106 axes [107] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 349]
theorem geometry07_25 : PositiveResidual batch07Witnesses[25]! := local_geometry07_25
geometric_case local_geometry07_26 from batch07Witnesses 26 bits 109 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 279]
theorem geometry07_26 : PositiveResidual batch07Witnesses[26]! := local_geometry07_26
geometric_case local_geometry07_27 from batch07Witnesses 27 bits 115 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 411]
theorem geometry07_27 : PositiveResidual batch07Witnesses[27]! := local_geometry07_27
geometric_case local_geometry07_28 from batch07Witnesses 28 bits 60 axes [107] claims 1 cuts [48, 96, 144, 192, 240, 288, 325]
theorem geometry07_28 : PositiveResidual batch07Witnesses[28]! := local_geometry07_28
geometric_case local_geometry07_29 from batch07Witnesses 29 bits 82 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 393]
theorem geometry07_29 : PositiveResidual batch07Witnesses[29]! := local_geometry07_29
geometric_case local_geometry07_30 from batch07Witnesses 30 bits 110 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 389]
theorem geometry07_30 : PositiveResidual batch07Witnesses[30]! := local_geometry07_30
geometric_case local_geometry07_31 from batch07Witnesses 31 bits 115 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 378]
theorem geometry07_31 : PositiveResidual batch07Witnesses[31]! := local_geometry07_31
geometric_case local_geometry07_32 from batch07Witnesses 32 bits 111 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 376]
theorem geometry07_32 : PositiveResidual batch07Witnesses[32]! := local_geometry07_32
geometric_case local_geometry07_33 from batch07Witnesses 33 bits 105 axes [37] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 244]
theorem geometry07_33 : PositiveResidual batch07Witnesses[33]! := local_geometry07_33
geometric_case local_geometry07_34 from batch07Witnesses 34 bits 106 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 359]
theorem geometry07_34 : PositiveResidual batch07Witnesses[34]! := local_geometry07_34
geometric_case local_geometry07_35 from batch07Witnesses 35 bits 105 axes [89] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 238]
theorem geometry07_35 : PositiveResidual batch07Witnesses[35]! := local_geometry07_35

end FivePointMonotone.Solutions.Orders.B02.Complete
