import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry11_75 from batch11Witnesses 75 bits 65 axes [23] claims 1 cuts [48, 96, 144, 149]
theorem geometry11_75 : PositiveResidual batch11Witnesses[75]! := local_geometry11_75
geometric_case local_geometry11_76 from batch11Witnesses 76 bits 82 axes [70] claims 1 cuts [48, 96, 144, 178]
theorem geometry11_76 : PositiveResidual batch11Witnesses[76]! := local_geometry11_76
geometric_case local_geometry11_77 from batch11Witnesses 77 bits 82 axes [47] claims 1 cuts [48, 96, 144, 177]
theorem geometry11_77 : PositiveResidual batch11Witnesses[77]! := local_geometry11_77
geometric_case local_geometry11_78 from batch11Witnesses 78 bits 95 axes [50] claims 1 cuts [48, 96, 144, 173]
theorem geometry11_78 : PositiveResidual batch11Witnesses[78]! := local_geometry11_78
geometric_case local_geometry11_79 from batch11Witnesses 79 bits 63 axes [64] claims 1 cuts [48, 96, 138]
theorem geometry11_79 : PositiveResidual batch11Witnesses[79]! := local_geometry11_79
geometric_case local_geometry11_81 from batch11Witnesses 81 bits 56 axes [81] claims 1 cuts [48, 96, 135]
theorem geometry11_81 : PositiveResidual batch11Witnesses[81]! := local_geometry11_81
geometric_case local_geometry11_85 from batch11Witnesses 85 bits 56 axes [19] claims 1 cuts [48, 96, 118]
theorem geometry11_85 : PositiveResidual batch11Witnesses[85]! := local_geometry11_85
geometric_case local_geometry11_86 from batch11Witnesses 86 bits 93 axes [35] claims 1 cuts [48, 96, 144, 181]
theorem geometry11_86 : PositiveResidual batch11Witnesses[86]! := local_geometry11_86
geometric_case local_geometry11_88 from batch11Witnesses 88 bits 60 axes [60] claims 1 cuts [48, 96, 136]
theorem geometry11_88 : PositiveResidual batch11Witnesses[88]! := local_geometry11_88
geometric_case local_geometry11_89 from batch11Witnesses 89 bits 68 axes [26] claims 1 cuts [48, 96, 129]
theorem geometry11_89 : PositiveResidual batch11Witnesses[89]! := local_geometry11_89

end FivePointMonotone.Solutions.Orders.B02.Complete
