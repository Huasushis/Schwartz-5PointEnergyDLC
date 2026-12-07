import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry04_25 from batch04Witnesses 25 bits 93 axes [108] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 342]
theorem geometry04_25 : PositiveResidual batch04Witnesses[25]! := local_geometry04_25
geometric_case local_geometry04_26 from batch04Witnesses 26 bits 127 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336]
theorem geometry04_26 : PositiveResidual batch04Witnesses[26]! := local_geometry04_26
geometric_case local_geometry04_27 from batch04Witnesses 27 bits 107 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 329]
theorem geometry04_27 : PositiveResidual batch04Witnesses[27]! := local_geometry04_27
geometric_case local_geometry04_28 from batch04Witnesses 28 bits 56 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 322]
theorem geometry04_28 : PositiveResidual batch04Witnesses[28]! := local_geometry04_28
geometric_case local_geometry04_29 from batch04Witnesses 29 bits 124 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 391]
theorem geometry04_29 : PositiveResidual batch04Witnesses[29]! := local_geometry04_29
geometric_case local_geometry04_30 from batch04Witnesses 30 bits 92 axes [102] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 258]
theorem geometry04_30 : PositiveResidual batch04Witnesses[30]! := local_geometry04_30
geometric_case local_geometry04_31 from batch04Witnesses 31 bits 93 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 252]
theorem geometry04_31 : PositiveResidual batch04Witnesses[31]! := local_geometry04_31
geometric_case local_geometry04_32 from batch04Witnesses 32 bits 97 axes [107] claims 1 cuts [48, 96, 144, 192, 240, 288, 300]
theorem geometry04_32 : PositiveResidual batch04Witnesses[32]! := local_geometry04_32
geometric_case local_geometry04_33 from batch04Witnesses 33 bits 94 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 362]
theorem geometry04_33 : PositiveResidual batch04Witnesses[33]! := local_geometry04_33
geometric_case local_geometry04_34 from batch04Witnesses 34 bits 123 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 289]
theorem geometry04_34 : PositiveResidual batch04Witnesses[34]! := local_geometry04_34
geometric_case local_geometry04_35 from batch04Witnesses 35 bits 100 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 349]
theorem geometry04_35 : PositiveResidual batch04Witnesses[35]! := local_geometry04_35
geometric_case local_geometry04_36 from batch04Witnesses 36 bits 103 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 341]
theorem geometry04_36 : PositiveResidual batch04Witnesses[36]! := local_geometry04_36

end FivePointMonotone.Solutions.Orders.B02.Complete
