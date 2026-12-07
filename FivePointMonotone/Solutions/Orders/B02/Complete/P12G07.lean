import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry12_81 from batch12Witnesses 81 bits 66 axes [60] claims 1 cuts [48, 96, 144, 163]
theorem geometry12_81 : PositiveResidual batch12Witnesses[81]! := local_geometry12_81
geometric_case local_geometry12_83 from batch12Witnesses 83 bits 78 axes [51] claims 1 cuts [48, 96, 144, 155]
theorem geometry12_83 : PositiveResidual batch12Witnesses[83]! := local_geometry12_83
geometric_case local_geometry12_84 from batch12Witnesses 84 bits 110 axes [62] claims 1 cuts [48, 96, 144, 192, 196]
theorem geometry12_84 : PositiveResidual batch12Witnesses[84]! := local_geometry12_84
geometric_case local_geometry12_89 from batch12Witnesses 89 bits 67 axes [7] claims 1 cuts [48, 96, 130]
theorem geometry12_89 : PositiveResidual batch12Witnesses[89]! := local_geometry12_89
geometric_case local_geometry12_90 from batch12Witnesses 90 bits 58 axes [70] claims 1 cuts [48, 96, 125]
theorem geometry12_90 : PositiveResidual batch12Witnesses[90]! := local_geometry12_90
geometric_case local_geometry12_92 from batch12Witnesses 92 bits 106 axes [60] claims 1 cuts [48, 96, 144, 192, 193]
theorem geometry12_92 : PositiveResidual batch12Witnesses[92]! := local_geometry12_92

end FivePointMonotone.Solutions.Orders.B02.Complete
