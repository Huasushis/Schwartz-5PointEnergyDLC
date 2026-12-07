import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry08_24 from batch08Witnesses 24 bits 106 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 439]
theorem geometry08_24 : PositiveResidual batch08Witnesses[24]! := local_geometry08_24
geometric_case local_geometry08_25 from batch08Witnesses 25 bits 135 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 429]
theorem geometry08_25 : PositiveResidual batch08Witnesses[25]! := local_geometry08_25
geometric_case local_geometry08_26 from batch08Witnesses 26 bits 130 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 339]
theorem geometry08_26 : PositiveResidual batch08Witnesses[26]! := local_geometry08_26
geometric_case local_geometry08_27 from batch08Witnesses 27 bits 127 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 407]
theorem geometry08_27 : PositiveResidual batch08Witnesses[27]! := local_geometry08_27
geometric_case local_geometry08_28 from batch08Witnesses 28 bits 111 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 406]
theorem geometry08_28 : PositiveResidual batch08Witnesses[28]! := local_geometry08_28
geometric_case local_geometry08_29 from batch08Witnesses 29 bits 106 axes [80] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 262]
theorem geometry08_29 : PositiveResidual batch08Witnesses[29]! := local_geometry08_29
geometric_case local_geometry08_30 from batch08Witnesses 30 bits 89 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 260]
theorem geometry08_30 : PositiveResidual batch08Witnesses[30]! := local_geometry08_30
geometric_case local_geometry08_31 from batch08Witnesses 31 bits 71 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 308]
theorem geometry08_31 : PositiveResidual batch08Witnesses[31]! := local_geometry08_31
geometric_case local_geometry08_32 from batch08Witnesses 32 bits 115 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 374]
theorem geometry08_32 : PositiveResidual batch08Witnesses[32]! := local_geometry08_32
geometric_case local_geometry08_33 from batch08Witnesses 33 bits 93 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 365]
theorem geometry08_33 : PositiveResidual batch08Witnesses[33]! := local_geometry08_33
geometric_case local_geometry08_34 from batch08Witnesses 34 bits 101 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 359]
theorem geometry08_34 : PositiveResidual batch08Witnesses[34]! := local_geometry08_34
geometric_case local_geometry08_35 from batch08Witnesses 35 bits 101 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 353]
theorem geometry08_35 : PositiveResidual batch08Witnesses[35]! := local_geometry08_35

end FivePointMonotone.Solutions.Orders.B02.Complete
