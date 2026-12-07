import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry02_82 from batch02Witnesses 82 bits 93 axes [14] claims 1 cuts [48, 96, 144, 192, 199]
theorem geometry02_82 : PositiveResidual batch02Witnesses[82]! := local_geometry02_82
geometric_case local_geometry02_83 from batch02Witnesses 83 bits 56 axes [60] claims 1 cuts [48, 96, 144, 152]
theorem geometry02_83 : PositiveResidual batch02Witnesses[83]! := local_geometry02_83
geometric_case local_geometry02_84 from batch02Witnesses 84 bits 69 axes [80] claims 1 cuts [48, 96, 144, 147]
theorem geometry02_84 : PositiveResidual batch02Witnesses[84]! := local_geometry02_84
geometric_case local_geometry02_86 from batch02Witnesses 86 bits 102 axes [50] claims 1 cuts [48, 96, 144, 177]
theorem geometry02_86 : PositiveResidual batch02Witnesses[86]! := local_geometry02_86
geometric_case local_geometry02_87 from batch02Witnesses 87 bits 56 axes [17] claims 1 cuts [48, 96, 135]
theorem geometry02_87 : PositiveResidual batch02Witnesses[87]! := local_geometry02_87
geometric_case local_geometry02_89 from batch02Witnesses 89 bits 62 axes [54] claims 1 cuts [48, 96, 144, 157]
theorem geometry02_89 : PositiveResidual batch02Witnesses[89]! := local_geometry02_89
geometric_case local_geometry02_90 from batch02Witnesses 90 bits 74 axes [59] claims 1 cuts [48, 96, 144, 156]
theorem geometry02_90 : PositiveResidual batch02Witnesses[90]! := local_geometry02_90

end FivePointMonotone.Solutions.Orders.B02.Complete
