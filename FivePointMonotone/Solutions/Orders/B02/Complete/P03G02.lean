import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry03_16 from batch03Witnesses 16 bits 124 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 428]
theorem geometry03_16 : PositiveResidual batch03Witnesses[16]! := local_geometry03_16
geometric_case local_geometry03_17 from batch03Witnesses 17 bits 111 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 346]
theorem geometry03_17 : PositiveResidual batch03Witnesses[17]! := local_geometry03_17
geometric_case local_geometry03_18 from batch03Witnesses 18 bits 161 axes [98] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 412]
theorem geometry03_18 : PositiveResidual batch03Witnesses[18]! := local_geometry03_18
geometric_case local_geometry03_19 from batch03Witnesses 19 bits 121 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 403]
theorem geometry03_19 : PositiveResidual batch03Witnesses[19]! := local_geometry03_19
geometric_case local_geometry03_20 from batch03Witnesses 20 bits 76 axes [107] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 394]
theorem geometry03_20 : PositiveResidual batch03Witnesses[20]! := local_geometry03_20
geometric_case local_geometry03_21 from batch03Witnesses 21 bits 117 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384]
theorem geometry03_21 : PositiveResidual batch03Witnesses[21]! := local_geometry03_21
geometric_case local_geometry03_22 from batch03Witnesses 22 bits 99 axes [119] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 375]
theorem geometry03_22 : PositiveResidual batch03Witnesses[22]! := local_geometry03_22
geometric_case local_geometry03_23 from batch03Witnesses 23 bits 123 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 447]
theorem geometry03_23 : PositiveResidual batch03Witnesses[23]! := local_geometry03_23
geometric_case local_geometry03_24 from batch03Witnesses 24 bits 96 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 289]
theorem geometry03_24 : PositiveResidual batch03Witnesses[24]! := local_geometry03_24
geometric_case local_geometry03_25 from batch03Witnesses 25 bits 130 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 422]
theorem geometry03_25 : PositiveResidual batch03Witnesses[25]! := local_geometry03_25
geometric_case local_geometry03_26 from batch03Witnesses 26 bits 122 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 335]
theorem geometry03_26 : PositiveResidual batch03Witnesses[26]! := local_geometry03_26
geometric_case local_geometry03_27 from batch03Witnesses 27 bits 122 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 329]
theorem geometry03_27 : PositiveResidual batch03Witnesses[27]! := local_geometry03_27

end FivePointMonotone.Solutions.Orders.B02.Complete
