import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry09_50 from batch09Witnesses 50 bits 77 axes [19] claims 1 cuts [32, 64, 96, 128, 160, 178]
theorem geometry09_50 : PositiveResidual batch09Witnesses[50]! := local_geometry09_50
geometric_case local_geometry09_52 from batch09Witnesses 52 bits 75 axes [24] claims 1 cuts [32, 64, 96, 128, 160, 173]
theorem geometry09_52 : PositiveResidual batch09Witnesses[52]! := local_geometry09_52
geometric_case local_geometry09_53 from batch09Witnesses 53 bits 76 axes [24] claims 1 cuts [48, 96, 144, 192, 208]
theorem geometry09_53 : PositiveResidual batch09Witnesses[53]! := local_geometry09_53
geometric_case local_geometry09_54 from batch09Witnesses 54 bits 68 axes [54] claims 1 cuts [32, 64, 96, 128, 160, 169]
theorem geometry09_54 : PositiveResidual batch09Witnesses[54]! := local_geometry09_54
geometric_case local_geometry09_55 from batch09Witnesses 55 bits 68 axes [27] claims 1 cuts [48, 96, 144, 192, 201]
theorem geometry09_55 : PositiveResidual batch09Witnesses[55]! := local_geometry09_55
geometric_case local_geometry09_56 from batch09Witnesses 56 bits 67 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 243]
theorem geometry09_56 : PositiveResidual batch09Witnesses[56]! := local_geometry09_56
geometric_case local_geometry09_57 from batch09Witnesses 57 bits 63 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 241]
theorem geometry09_57 : PositiveResidual batch09Witnesses[57]! := local_geometry09_57
geometric_case local_geometry09_58 from batch09Witnesses 58 bits 89 axes [90] claims 1 cuts [48, 96, 144, 192, 194]
theorem geometry09_58 : PositiveResidual batch09Witnesses[58]! := local_geometry09_58
geometric_case local_geometry09_59 from batch09Witnesses 59 bits 78 axes [90] claims 1 cuts [48, 96, 144, 188]
theorem geometry09_59 : PositiveResidual batch09Witnesses[59]! := local_geometry09_59
geometric_case local_geometry09_60 from batch09Witnesses 60 bits 92 axes [37] claims 1 cuts [48, 96, 144, 185]
theorem geometry09_60 : PositiveResidual batch09Witnesses[60]! := local_geometry09_60
geometric_case local_geometry09_62 from batch09Witnesses 62 bits 71 axes [85] claims 1 cuts [48, 96, 144, 180]
theorem geometry09_62 : PositiveResidual batch09Witnesses[62]! := local_geometry09_62
geometric_case local_geometry09_63 from batch09Witnesses 63 bits 95 axes [80] claims 1 cuts [48, 96, 144, 192, 221]
theorem geometry09_63 : PositiveResidual batch09Witnesses[63]! := local_geometry09_63

end FivePointMonotone.Solutions.Orders.B02.Complete
