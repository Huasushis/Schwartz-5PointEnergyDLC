import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry03_88 from batch03Witnesses 88 bits 83 axes [70] claims 1 cuts [48, 96, 144, 172]
theorem geometry03_88 : PositiveResidual batch03Witnesses[88]! := local_geometry03_88
geometric_case local_geometry03_89 from batch03Witnesses 89 bits 56 axes [28] claims 1 cuts [48, 96, 105]
theorem geometry03_89 : PositiveResidual batch03Witnesses[89]! := local_geometry03_89
geometric_case local_geometry03_91 from batch03Witnesses 91 bits 72 axes [47] claims 1 cuts [48, 96, 144, 153]
theorem geometry03_91 : PositiveResidual batch03Witnesses[91]! := local_geometry03_91
geometric_case local_geometry03_97 from batch03Witnesses 97 bits 58 axes [60] claims 1 cuts [48, 96, 109]
theorem geometry03_97 : PositiveResidual batch03Witnesses[97]! := local_geometry03_97

end FivePointMonotone.Solutions.Orders.B02.Complete
