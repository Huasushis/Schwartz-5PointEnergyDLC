import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry01_81 from batch01Witnesses 81 axes [70] claims 1
theorem geometry01_81 : PositiveResidual batch01Witnesses[81]! := local_geometry01_81
geometric_case_auto local_geometry01_82 from batch01Witnesses 82 axes [70] claims 1
theorem geometry01_82 : PositiveResidual batch01Witnesses[82]! := local_geometry01_82
geometric_case_auto local_geometry01_83 from batch01Witnesses 83 axes [54] claims 1
theorem geometry01_83 : PositiveResidual batch01Witnesses[83]! := local_geometry01_83
geometric_case_auto local_geometry01_85 from batch01Witnesses 85 axes [60] claims 1
theorem geometry01_85 : PositiveResidual batch01Witnesses[85]! := local_geometry01_85
geometric_case_auto local_geometry01_87 from batch01Witnesses 87 axes [24] claims 1
theorem geometry01_87 : PositiveResidual batch01Witnesses[87]! := local_geometry01_87
geometric_case_auto local_geometry01_93 from batch01Witnesses 93 axes [14] claims 1
theorem geometry01_93 : PositiveResidual batch01Witnesses[93]! := local_geometry01_93
geometric_case_auto local_geometry01_94 from batch01Witnesses 94 axes [50] claims 1
theorem geometry01_94 : PositiveResidual batch01Witnesses[94]! := local_geometry01_94

end FivePointMonotone.Solutions.Orders.B02.Complete
