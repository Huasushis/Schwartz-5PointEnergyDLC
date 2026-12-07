import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry14_24 from batch14Witnesses 24 bits 125 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 357]
theorem geometry14_24 : PositiveResidual batch14Witnesses[24]! := local_geometry14_24
geometric_case local_geometry14_25 from batch14Witnesses 25 bits 147 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 424]
theorem geometry14_25 : PositiveResidual batch14Witnesses[25]! := local_geometry14_25
geometric_case local_geometry14_26 from batch14Witnesses 26 bits 56 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 341]
theorem geometry14_26 : PositiveResidual batch14Witnesses[26]! := local_geometry14_26
geometric_case local_geometry14_27 from batch14Witnesses 27 bits 89 axes [27] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 275]
theorem geometry14_27 : PositiveResidual batch14Witnesses[27]! := local_geometry14_27
geometric_case local_geometry14_28 from batch14Witnesses 28 bits 119 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 401]
theorem geometry14_28 : PositiveResidual batch14Witnesses[28]! := local_geometry14_28
geometric_case local_geometry14_29 from batch14Witnesses 29 bits 114 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 395]
theorem geometry14_29 : PositiveResidual batch14Witnesses[29]! := local_geometry14_29
geometric_case local_geometry14_30 from batch14Witnesses 30 bits 123 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 387]
theorem geometry14_30 : PositiveResidual batch14Witnesses[30]! := local_geometry14_30
geometric_case local_geometry14_31 from batch14Witnesses 31 bits 112 axes [99] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 380]
theorem geometry14_31 : PositiveResidual batch14Witnesses[31]! := local_geometry14_31
geometric_case local_geometry14_32 from batch14Witnesses 32 bits 84 axes [97] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 251]
theorem geometry14_32 : PositiveResidual batch14Witnesses[32]! := local_geometry14_32
geometric_case local_geometry14_33 from batch14Witnesses 33 bits 109 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 362]
theorem geometry14_33 : PositiveResidual batch14Witnesses[33]! := local_geometry14_33
geometric_case local_geometry14_34 from batch14Witnesses 34 bits 100 axes [34] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 242]
theorem geometry14_34 : PositiveResidual batch14Witnesses[34]! := local_geometry14_34
geometric_case local_geometry14_35 from batch14Witnesses 35 bits 113 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 349]
theorem geometry14_35 : PositiveResidual batch14Witnesses[35]! := local_geometry14_35

end FivePointMonotone.Solutions.Orders.B02.Complete
