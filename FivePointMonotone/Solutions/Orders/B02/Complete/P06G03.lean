import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry06_25 from batch06Witnesses 25 bits 69 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 348]
theorem geometry06_25 : PositiveResidual batch06Witnesses[25]! := local_geometry06_25
geometric_case local_geometry06_26 from batch06Witnesses 26 bits 88 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 338]
theorem geometry06_26 : PositiveResidual batch06Witnesses[26]! := local_geometry06_26
geometric_case local_geometry06_27 from batch06Witnesses 27 bits 81 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 275]
theorem geometry06_27 : PositiveResidual batch06Witnesses[27]! := local_geometry06_27
geometric_case local_geometry06_28 from batch06Witnesses 28 bits 97 axes [102] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 268]
theorem geometry06_28 : PositiveResidual batch06Witnesses[28]! := local_geometry06_28
geometric_case local_geometry06_29 from batch06Witnesses 29 bits 108 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 265]
theorem geometry06_29 : PositiveResidual batch06Witnesses[29]! := local_geometry06_29
geometric_case local_geometry06_30 from batch06Witnesses 30 bits 111 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 386]
theorem geometry06_30 : PositiveResidual batch06Witnesses[30]! := local_geometry06_30
geometric_case local_geometry06_31 from batch06Witnesses 31 bits 151 axes [88] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 383]
theorem geometry06_31 : PositiveResidual batch06Witnesses[31]! := local_geometry06_31
geometric_case local_geometry06_32 from batch06Witnesses 32 bits 93 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 372]
theorem geometry06_32 : PositiveResidual batch06Witnesses[32]! := local_geometry06_32
geometric_case local_geometry06_33 from batch06Witnesses 33 bits 107 axes [61] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 243]
theorem geometry06_33 : PositiveResidual batch06Witnesses[33]! := local_geometry06_33
geometric_case local_geometry06_34 from batch06Witnesses 34 bits 98 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 361]
theorem geometry06_34 : PositiveResidual batch06Witnesses[34]! := local_geometry06_34
geometric_case local_geometry06_35 from batch06Witnesses 35 bits 91 axes [80] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 235]
theorem geometry06_35 : PositiveResidual batch06Witnesses[35]! := local_geometry06_35
geometric_case local_geometry06_36 from batch06Witnesses 36 bits 97 axes [103] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 346]
theorem geometry06_36 : PositiveResidual batch06Witnesses[36]! := local_geometry06_36

end FivePointMonotone.Solutions.Orders.B02.Complete
