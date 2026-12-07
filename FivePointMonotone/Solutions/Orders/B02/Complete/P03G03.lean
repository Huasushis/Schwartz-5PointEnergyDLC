import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry03_29 from batch03Witnesses 29 bits 58 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 316]
theorem geometry03_29 : PositiveResidual batch03Witnesses[29]! := local_geometry03_29
geometric_case local_geometry03_30 from batch03Witnesses 30 bits 120 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 312]
theorem geometry03_30 : PositiveResidual batch03Witnesses[30]! := local_geometry03_30
geometric_case local_geometry03_31 from batch03Witnesses 31 bits 86 axes [27] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 252]
theorem geometry03_31 : PositiveResidual batch03Witnesses[31]! := local_geometry03_31
geometric_case local_geometry03_32 from batch03Witnesses 32 bits 117 axes [91] claims 1 cuts [48, 96, 144, 192, 240, 288, 299]
theorem geometry03_32 : PositiveResidual batch03Witnesses[32]! := local_geometry03_32
geometric_case local_geometry03_33 from batch03Witnesses 33 bits 112 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 293]
theorem geometry03_33 : PositiveResidual batch03Witnesses[33]! := local_geometry03_33
geometric_case local_geometry03_34 from batch03Witnesses 34 bits 101 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 356]
theorem geometry03_34 : PositiveResidual batch03Witnesses[34]! := local_geometry03_34
geometric_case local_geometry03_35 from batch03Witnesses 35 bits 78 axes [37] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 233]
theorem geometry03_35 : PositiveResidual batch03Witnesses[35]! := local_geometry03_35
geometric_case local_geometry03_36 from batch03Witnesses 36 bits 72 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 341]
theorem geometry03_36 : PositiveResidual batch03Witnesses[36]! := local_geometry03_36
geometric_case local_geometry03_37 from batch03Witnesses 37 bits 104 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 273]
theorem geometry03_37 : PositiveResidual batch03Witnesses[37]! := local_geometry03_37
geometric_case local_geometry03_38 from batch03Witnesses 38 bits 100 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 333]
theorem geometry03_38 : PositiveResidual batch03Witnesses[38]! := local_geometry03_38
geometric_case local_geometry03_39 from batch03Witnesses 39 bits 125 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 327]
theorem geometry03_39 : PositiveResidual batch03Witnesses[39]! := local_geometry03_39
geometric_case local_geometry03_40 from batch03Witnesses 40 bits 91 axes [69] claims 1 cuts [32, 64, 96, 128, 160, 192, 214]
theorem geometry03_40 : PositiveResidual batch03Witnesses[40]! := local_geometry03_40

end FivePointMonotone.Solutions.Orders.B02.Complete
