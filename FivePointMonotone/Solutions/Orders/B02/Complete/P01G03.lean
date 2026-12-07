import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry01_25 from batch01Witnesses 25 bits 121 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 418]
theorem geometry01_25 : PositiveResidual batch01Witnesses[25]! := local_geometry01_25
geometric_case local_geometry01_26 from batch01Witnesses 26 bits 122 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 410]
theorem geometry01_26 : PositiveResidual batch01Witnesses[26]! := local_geometry01_26
geometric_case local_geometry01_27 from batch01Witnesses 27 bits 83 axes [107] claims 1 cuts [48, 96, 144, 192, 240, 288, 327]
theorem geometry01_27 : PositiveResidual batch01Witnesses[27]! := local_geometry01_27
geometric_case local_geometry01_28 from batch01Witnesses 28 bits 95 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 391]
theorem geometry01_28 : PositiveResidual batch01Witnesses[28]! := local_geometry01_28
geometric_case local_geometry01_29 from batch01Witnesses 29 bits 90 axes [17] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 260]
theorem geometry01_29 : PositiveResidual batch01Witnesses[29]! := local_geometry01_29
geometric_case local_geometry01_30 from batch01Witnesses 30 bits 118 axes [99] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 381]
theorem geometry01_30 : PositiveResidual batch01Witnesses[30]! := local_geometry01_30
geometric_case local_geometry01_31 from batch01Witnesses 31 bits 101 axes [99] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 374]
theorem geometry01_31 : PositiveResidual batch01Witnesses[31]! := local_geometry01_31
geometric_case local_geometry01_32 from batch01Witnesses 32 bits 96 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 363]
theorem geometry01_32 : PositiveResidual batch01Witnesses[32]! := local_geometry01_32
geometric_case local_geometry01_33 from batch01Witnesses 33 bits 103 axes [74] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 241]
theorem geometry01_33 : PositiveResidual batch01Witnesses[33]! := local_geometry01_33
geometric_case local_geometry01_34 from batch01Witnesses 34 bits 82 axes [24] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 237]
theorem geometry01_34 : PositiveResidual batch01Witnesses[34]! := local_geometry01_34
geometric_case local_geometry01_35 from batch01Witnesses 35 bits 117 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 278]
theorem geometry01_35 : PositiveResidual batch01Witnesses[35]! := local_geometry01_35
geometric_case local_geometry01_36 from batch01Witnesses 36 bits 56 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 276]
theorem geometry01_36 : PositiveResidual batch01Witnesses[36]! := local_geometry01_36

end FivePointMonotone.Solutions.Orders.B02.Complete
