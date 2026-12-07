import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry11_49 from batch11Witnesses 49 bits 96 axes [54] claims 1 cuts [48, 96, 144, 192, 220]
theorem geometry11_49 : PositiveResidual batch11Witnesses[49]! := local_geometry11_49
geometric_case local_geometry11_50 from batch11Witnesses 50 bits 94 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 268]
theorem geometry11_50 : PositiveResidual batch11Witnesses[50]! := local_geometry11_50
geometric_case local_geometry11_51 from batch11Witnesses 51 bits 101 axes [47] claims 1 cuts [48, 96, 144, 192, 214]
theorem geometry11_51 : PositiveResidual batch11Witnesses[51]! := local_geometry11_51
geometric_case local_geometry11_52 from batch11Witnesses 52 bits 62 axes [24] claims 1 cuts [48, 96, 144, 192, 211]
theorem geometry11_52 : PositiveResidual batch11Witnesses[52]! := local_geometry11_52
geometric_case local_geometry11_53 from batch11Witnesses 53 bits 70 axes [50] claims 1 cuts [32, 64, 96, 128, 160, 171]
theorem geometry11_53 : PositiveResidual batch11Witnesses[53]! := local_geometry11_53
geometric_case local_geometry11_54 from batch11Witnesses 54 bits 110 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 317]
theorem geometry11_54 : PositiveResidual batch11Witnesses[54]! := local_geometry11_54
geometric_case local_geometry11_55 from batch11Witnesses 55 bits 79 axes [90] claims 1 cuts [48, 96, 144, 192, 202]
theorem geometry11_55 : PositiveResidual batch11Witnesses[55]! := local_geometry11_55
geometric_case local_geometry11_57 from batch11Witnesses 57 bits 105 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 241]
theorem geometry11_57 : PositiveResidual batch11Witnesses[57]! := local_geometry11_57
geometric_case local_geometry11_58 from batch11Witnesses 58 bits 100 axes [80] claims 1 cuts [48, 96, 144, 192, 240]
theorem geometry11_58 : PositiveResidual batch11Witnesses[58]! := local_geometry11_58
geometric_case local_geometry11_59 from batch11Witnesses 59 bits 56 axes [100] claims 1 cuts [48, 96, 144, 192, 232]
theorem geometry11_59 : PositiveResidual batch11Witnesses[59]! := local_geometry11_59
geometric_case local_geometry11_60 from batch11Witnesses 60 bits 107 axes [27] claims 1 cuts [48, 96, 144, 192, 228]
theorem geometry11_60 : PositiveResidual batch11Witnesses[60]! := local_geometry11_60
geometric_case local_geometry11_61 from batch11Witnesses 61 bits 84 axes [79] claims 1 cuts [48, 96, 144, 183]
theorem geometry11_61 : PositiveResidual batch11Witnesses[61]! := local_geometry11_61

end FivePointMonotone.Solutions.Orders.B02.Complete
