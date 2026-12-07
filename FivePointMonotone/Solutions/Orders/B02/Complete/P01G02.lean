import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry01_13 from batch01Witnesses 13 bits 106 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 445]
theorem geometry01_13 : PositiveResidual batch01Witnesses[13]! := local_geometry01_13
geometric_case local_geometry01_14 from batch01Witnesses 14 bits 124 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 440]
theorem geometry01_14 : PositiveResidual batch01Witnesses[14]! := local_geometry01_14
geometric_case local_geometry01_15 from batch01Witnesses 15 bits 146 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 434]
theorem geometry01_15 : PositiveResidual batch01Witnesses[15]! := local_geometry01_15
geometric_case local_geometry01_16 from batch01Witnesses 16 bits 97 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 423]
theorem geometry01_16 : PositiveResidual batch01Witnesses[16]! := local_geometry01_16
geometric_case local_geometry01_17 from batch01Witnesses 17 bits 116 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 418]
theorem geometry01_17 : PositiveResidual batch01Witnesses[17]! := local_geometry01_17
geometric_case local_geometry01_18 from batch01Witnesses 18 bits 113 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 409]
theorem geometry01_18 : PositiveResidual batch01Witnesses[18]! := local_geometry01_18
geometric_case local_geometry01_19 from batch01Witnesses 19 bits 110 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 398]
theorem geometry01_19 : PositiveResidual batch01Witnesses[19]! := local_geometry01_19
geometric_case local_geometry01_20 from batch01Witnesses 20 bits 102 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 322]
theorem geometry01_20 : PositiveResidual batch01Witnesses[20]! := local_geometry01_20
geometric_case local_geometry01_21 from batch01Witnesses 21 bits 78 axes [107] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 380]
theorem geometry01_21 : PositiveResidual batch01Witnesses[21]! := local_geometry01_21
geometric_case local_geometry01_22 from batch01Witnesses 22 bits 86 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 366]
theorem geometry01_22 : PositiveResidual batch01Witnesses[22]! := local_geometry01_22
geometric_case local_geometry01_23 from batch01Witnesses 23 bits 112 axes [109] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 360]
theorem geometry01_23 : PositiveResidual batch01Witnesses[23]! := local_geometry01_23
geometric_case local_geometry01_24 from batch01Witnesses 24 bits 144 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 347]
theorem geometry01_24 : PositiveResidual batch01Witnesses[24]! := local_geometry01_24

end FivePointMonotone.Solutions.Orders.B02.Complete
