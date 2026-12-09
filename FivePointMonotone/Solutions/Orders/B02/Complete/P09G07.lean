import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry09_82 from batch09Witnesses 82 axes [27] claims 1
theorem geometry09_82 : PositiveResidual batch09Witnesses[82]! := local_geometry09_82
geometric_case_auto local_geometry09_83 from batch09Witnesses 83 axes [29] claims 1
theorem geometry09_83 : PositiveResidual batch09Witnesses[83]! := local_geometry09_83
geometric_case_auto local_geometry09_84 from batch09Witnesses 84 axes [90] claims 1
theorem geometry09_84 : PositiveResidual batch09Witnesses[84]! := local_geometry09_84
geometric_case_auto local_geometry09_85 from batch09Witnesses 85 axes [34] claims 1
theorem geometry09_85 : PositiveResidual batch09Witnesses[85]! := local_geometry09_85
geometric_case_auto local_geometry09_86 from batch09Witnesses 86 axes [60] claims 1
theorem geometry09_86 : PositiveResidual batch09Witnesses[86]! := local_geometry09_86
geometric_case_auto local_geometry09_87 from batch09Witnesses 87 axes [50] claims 1
theorem geometry09_87 : PositiveResidual batch09Witnesses[87]! := local_geometry09_87
geometric_case_auto local_geometry09_90 from batch09Witnesses 90 axes [24] claims 1
theorem geometry09_90 : PositiveResidual batch09Witnesses[90]! := local_geometry09_90
geometric_case_auto local_geometry09_92 from batch09Witnesses 92 axes [42] claims 1
theorem geometry09_92 : PositiveResidual batch09Witnesses[92]! := local_geometry09_92
geometric_case_auto local_geometry09_94 from batch09Witnesses 94 axes [60] claims 1
theorem geometry09_94 : PositiveResidual batch09Witnesses[94]! := local_geometry09_94

end FivePointMonotone.Solutions.Orders.B02.Complete
