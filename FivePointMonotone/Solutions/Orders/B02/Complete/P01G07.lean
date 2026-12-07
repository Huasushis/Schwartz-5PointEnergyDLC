import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry01_81 from batch01Witnesses 81 bits 84 axes [70] claims 1 cuts [48, 96, 144, 192, 203]
theorem geometry01_81 : PositiveResidual batch01Witnesses[81]! := local_geometry01_81
geometric_case local_geometry01_82 from batch01Witnesses 82 bits 70 axes [70] claims 1 cuts [48, 96, 144, 156]
theorem geometry01_82 : PositiveResidual batch01Witnesses[82]! := local_geometry01_82
geometric_case local_geometry01_83 from batch01Witnesses 83 bits 69 axes [54] claims 1 cuts [48, 96, 144, 154]
theorem geometry01_83 : PositiveResidual batch01Witnesses[83]! := local_geometry01_83
geometric_case local_geometry01_85 from batch01Witnesses 85 bits 94 axes [60] claims 1 cuts [48, 96, 144, 181]
theorem geometry01_85 : PositiveResidual batch01Witnesses[85]! := local_geometry01_85
geometric_case local_geometry01_87 from batch01Witnesses 87 bits 56 axes [24] claims 1 cuts [48, 96, 138]
theorem geometry01_87 : PositiveResidual batch01Witnesses[87]! := local_geometry01_87
geometric_case local_geometry01_93 from batch01Witnesses 93 bits 62 axes [14] claims 1 cuts [48, 96, 106]
theorem geometry01_93 : PositiveResidual batch01Witnesses[93]! := local_geometry01_93
geometric_case local_geometry01_94 from batch01Witnesses 94 bits 57 axes [50] claims 1 cuts [48, 96, 130]
theorem geometry01_94 : PositiveResidual batch01Witnesses[94]! := local_geometry01_94

end FivePointMonotone.Solutions.Orders.B02.Complete
