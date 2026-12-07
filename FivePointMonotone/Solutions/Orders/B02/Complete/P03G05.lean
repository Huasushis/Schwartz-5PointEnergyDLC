import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry03_55 from batch03Witnesses 55 bits 103 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 312]
theorem geometry03_55 : PositiveResidual batch03Witnesses[55]! := local_geometry03_55
geometric_case local_geometry03_56 from batch03Witnesses 56 bits 76 axes [60] claims 1 cuts [48, 96, 144, 192, 196]
theorem geometry03_56 : PositiveResidual batch03Witnesses[56]! := local_geometry03_56
geometric_case local_geometry03_57 from batch03Witnesses 57 bits 103 axes [80] claims 1 cuts [48, 96, 144, 192, 240]
theorem geometry03_57 : PositiveResidual batch03Witnesses[57]! := local_geometry03_57
geometric_case local_geometry03_58 from batch03Witnesses 58 bits 65 axes [40] claims 1 cuts [48, 96, 144, 191]
theorem geometry03_58 : PositiveResidual batch03Witnesses[58]! := local_geometry03_58
geometric_case local_geometry03_59 from batch03Witnesses 59 bits 75 axes [100] claims 1 cuts [48, 96, 144, 192, 231]
theorem geometry03_59 : PositiveResidual batch03Witnesses[59]! := local_geometry03_59
geometric_case local_geometry03_60 from batch03Witnesses 60 bits 67 axes [80] claims 1 cuts [48, 96, 144, 184]
theorem geometry03_60 : PositiveResidual batch03Witnesses[60]! := local_geometry03_60
geometric_case local_geometry03_61 from batch03Witnesses 61 bits 101 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 283]
theorem geometry03_61 : PositiveResidual batch03Witnesses[61]! := local_geometry03_61
geometric_case local_geometry03_62 from batch03Witnesses 62 bits 105 axes [24] claims 1 cuts [48, 96, 144, 192, 222]
theorem geometry03_62 : PositiveResidual batch03Witnesses[62]! := local_geometry03_62
geometric_case local_geometry03_63 from batch03Witnesses 63 bits 98 axes [80] claims 1 cuts [48, 96, 144, 192, 219]
theorem geometry03_63 : PositiveResidual batch03Witnesses[63]! := local_geometry03_63
geometric_case local_geometry03_64 from batch03Witnesses 64 bits 80 axes [25] claims 1 cuts [48, 96, 144, 175]
theorem geometry03_64 : PositiveResidual batch03Witnesses[64]! := local_geometry03_64
geometric_case local_geometry03_66 from batch03Witnesses 66 bits 75 axes [70] claims 1 cuts [48, 96, 144, 169]
theorem geometry03_66 : PositiveResidual batch03Witnesses[66]! := local_geometry03_66
geometric_case local_geometry03_68 from batch03Witnesses 68 bits 66 axes [81] claims 1 cuts [48, 96, 144, 165]
theorem geometry03_68 : PositiveResidual batch03Witnesses[68]! := local_geometry03_68

end FivePointMonotone.Solutions.Orders.B02.Complete
