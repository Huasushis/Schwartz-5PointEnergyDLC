import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry12_24 from batch12Witnesses 24 bits 116 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 361]
theorem geometry12_24 : PositiveResidual batch12Witnesses[24]! := local_geometry12_24
geometric_case local_geometry12_25 from batch12Witnesses 25 bits 85 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 347]
theorem geometry12_25 : PositiveResidual batch12Witnesses[25]! := local_geometry12_25
geometric_case local_geometry12_26 from batch12Witnesses 26 bits 100 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 340]
theorem geometry12_26 : PositiveResidual batch12Witnesses[26]! := local_geometry12_26
geometric_case local_geometry12_27 from batch12Witnesses 27 bits 111 axes [89] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 272]
theorem geometry12_27 : PositiveResidual batch12Witnesses[27]! := local_geometry12_27
geometric_case local_geometry12_28 from batch12Witnesses 28 bits 71 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 328]
theorem geometry12_28 : PositiveResidual batch12Witnesses[28]! := local_geometry12_28
geometric_case local_geometry12_29 from batch12Witnesses 29 bits 122 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 392]
theorem geometry12_29 : PositiveResidual batch12Witnesses[29]! := local_geometry12_29
geometric_case local_geometry12_30 from batch12Witnesses 30 bits 105 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 261]
theorem geometry12_30 : PositiveResidual batch12Witnesses[30]! := local_geometry12_30
geometric_case local_geometry12_31 from batch12Witnesses 31 bits 103 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 377]
theorem geometry12_31 : PositiveResidual batch12Witnesses[31]! := local_geometry12_31
geometric_case local_geometry12_32 from batch12Witnesses 32 bits 101 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 376]
theorem geometry12_32 : PositiveResidual batch12Witnesses[32]! := local_geometry12_32
geometric_case local_geometry12_33 from batch12Witnesses 33 bits 103 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 366]
theorem geometry12_33 : PositiveResidual batch12Witnesses[33]! := local_geometry12_33
geometric_case local_geometry12_34 from batch12Witnesses 34 bits 70 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 290]
theorem geometry12_34 : PositiveResidual batch12Witnesses[34]! := local_geometry12_34
geometric_case local_geometry12_35 from batch12Witnesses 35 bits 59 axes [110] claims 1 cuts [48, 96, 144, 192, 240, 286]
theorem geometry12_35 : PositiveResidual batch12Witnesses[35]! := local_geometry12_35

end FivePointMonotone.Solutions.Orders.B02.Complete
