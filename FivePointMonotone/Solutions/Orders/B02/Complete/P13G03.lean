import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry13_24 from batch13Witnesses 24 bits 65 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 358]
theorem geometry13_24 : PositiveResidual batch13Witnesses[24]! := local_geometry13_24
geometric_case local_geometry13_25 from batch13Witnesses 25 bits 141 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 343]
theorem geometry13_25 : PositiveResidual batch13Witnesses[25]! := local_geometry13_25
geometric_case local_geometry13_26 from batch13Witnesses 26 bits 125 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 341]
theorem geometry13_26 : PositiveResidual batch13Witnesses[26]! := local_geometry13_26
geometric_case local_geometry13_27 from batch13Witnesses 27 bits 106 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 412]
theorem geometry13_27 : PositiveResidual batch13Witnesses[27]! := local_geometry13_27
geometric_case local_geometry13_28 from batch13Witnesses 28 bits 102 axes [17] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 268]
theorem geometry13_28 : PositiveResidual batch13Witnesses[28]! := local_geometry13_28
geometric_case local_geometry13_29 from batch13Witnesses 29 bits 56 axes [110] claims 1 cuts [48, 96, 144, 192, 240, 288, 319]
theorem geometry13_29 : PositiveResidual batch13Witnesses[29]! := local_geometry13_29
geometric_case local_geometry13_30 from batch13Witnesses 30 bits 129 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 387]
theorem geometry13_30 : PositiveResidual batch13Witnesses[30]! := local_geometry13_30
geometric_case local_geometry13_32 from batch13Witnesses 32 bits 88 axes [70] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 248]
theorem geometry13_32 : PositiveResidual batch13Witnesses[32]! := local_geometry13_32
geometric_case local_geometry13_33 from batch13Witnesses 33 bits 122 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 297]
theorem geometry13_33 : PositiveResidual batch13Witnesses[33]! := local_geometry13_33
geometric_case local_geometry13_34 from batch13Witnesses 34 bits 93 axes [17] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 240]
theorem geometry13_34 : PositiveResidual batch13Witnesses[34]! := local_geometry13_34
geometric_case local_geometry13_35 from batch13Witnesses 35 bits 89 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 350]
theorem geometry13_35 : PositiveResidual batch13Witnesses[35]! := local_geometry13_35
geometric_case local_geometry13_36 from batch13Witnesses 36 bits 93 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 348]
theorem geometry13_36 : PositiveResidual batch13Witnesses[36]! := local_geometry13_36

end FivePointMonotone.Solutions.Orders.B02.Complete
