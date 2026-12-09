import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry12_81 from batch12Witnesses 81 axes [60] claims 1
theorem geometry12_81 : PositiveResidual batch12Witnesses[81]! := local_geometry12_81
geometric_case_auto local_geometry12_83 from batch12Witnesses 83 axes [51] claims 1
theorem geometry12_83 : PositiveResidual batch12Witnesses[83]! := local_geometry12_83
geometric_case_auto local_geometry12_84 from batch12Witnesses 84 axes [62] claims 1
theorem geometry12_84 : PositiveResidual batch12Witnesses[84]! := local_geometry12_84
geometric_case_auto local_geometry12_89 from batch12Witnesses 89 axes [7] claims 1
theorem geometry12_89 : PositiveResidual batch12Witnesses[89]! := local_geometry12_89
geometric_case_auto local_geometry12_90 from batch12Witnesses 90 axes [70] claims 1
theorem geometry12_90 : PositiveResidual batch12Witnesses[90]! := local_geometry12_90
geometric_case_auto local_geometry12_92 from batch12Witnesses 92 axes [60] claims 1
theorem geometry12_92 : PositiveResidual batch12Witnesses[92]! := local_geometry12_92

end FivePointMonotone.Solutions.Orders.B02.Complete
