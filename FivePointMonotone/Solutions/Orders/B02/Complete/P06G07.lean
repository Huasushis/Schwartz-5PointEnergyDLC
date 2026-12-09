import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry06_75 from batch06Witnesses 75 axes [51] claims 1
theorem geometry06_75 : PositiveResidual batch06Witnesses[75]! := local_geometry06_75
geometric_case_auto local_geometry06_76 from batch06Witnesses 76 axes [17] claims 1
theorem geometry06_76 : PositiveResidual batch06Witnesses[76]! := local_geometry06_76
geometric_case_auto local_geometry06_77 from batch06Witnesses 77 axes [25] claims 1
theorem geometry06_77 : PositiveResidual batch06Witnesses[77]! := local_geometry06_77
geometric_case_auto local_geometry06_81 from batch06Witnesses 81 axes [27] claims 1
theorem geometry06_81 : PositiveResidual batch06Witnesses[81]! := local_geometry06_81
geometric_case_auto local_geometry06_82 from batch06Witnesses 82 axes [24] claims 1
theorem geometry06_82 : PositiveResidual batch06Witnesses[82]! := local_geometry06_82
geometric_case_auto local_geometry06_83 from batch06Witnesses 83 axes [70] claims 1
theorem geometry06_83 : PositiveResidual batch06Witnesses[83]! := local_geometry06_83
geometric_case_auto local_geometry06_86 from batch06Witnesses 86 axes [29] claims 1
theorem geometry06_86 : PositiveResidual batch06Witnesses[86]! := local_geometry06_86
geometric_case_auto local_geometry06_90 from batch06Witnesses 90 axes [44] claims 1
theorem geometry06_90 : PositiveResidual batch06Witnesses[90]! := local_geometry06_90
geometric_case_auto local_geometry06_95 from batch06Witnesses 95 axes [64] claims 1
theorem geometry06_95 : PositiveResidual batch06Witnesses[95]! := local_geometry06_95

end FivePointMonotone.Solutions.Orders.B02.Complete
