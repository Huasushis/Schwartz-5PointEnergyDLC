import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry06_75 from batch06Witnesses 75 bits 80 axes [51] claims 1 cuts [48, 96, 144, 184]
theorem geometry06_75 : PositiveResidual batch06Witnesses[75]! := local_geometry06_75
geometric_case local_geometry06_76 from batch06Witnesses 76 bits 67 axes [17] claims 1 cuts [48, 96, 144, 178]
theorem geometry06_76 : PositiveResidual batch06Witnesses[76]! := local_geometry06_76
geometric_case local_geometry06_77 from batch06Witnesses 77 bits 68 axes [25] claims 1 cuts [48, 96, 144]
theorem geometry06_77 : PositiveResidual batch06Witnesses[77]! := local_geometry06_77
geometric_case local_geometry06_81 from batch06Witnesses 81 bits 82 axes [27] claims 1 cuts [48, 96, 144, 167]
theorem geometry06_81 : PositiveResidual batch06Witnesses[81]! := local_geometry06_81
geometric_case local_geometry06_82 from batch06Witnesses 82 bits 59 axes [24] claims 1 cuts [48, 96, 144, 159]
theorem geometry06_82 : PositiveResidual batch06Witnesses[82]! := local_geometry06_82
geometric_case local_geometry06_83 from batch06Witnesses 83 bits 96 axes [70] claims 1 cuts [48, 96, 144, 192, 201]
theorem geometry06_83 : PositiveResidual batch06Witnesses[83]! := local_geometry06_83
geometric_case local_geometry06_86 from batch06Witnesses 86 bits 59 axes [29] claims 1 cuts [48, 96, 142]
theorem geometry06_86 : PositiveResidual batch06Witnesses[86]! := local_geometry06_86
geometric_case local_geometry06_90 from batch06Witnesses 90 bits 56 axes [44] claims 1 cuts [48, 96, 124]
theorem geometry06_90 : PositiveResidual batch06Witnesses[90]! := local_geometry06_90
geometric_case local_geometry06_95 from batch06Witnesses 95 bits 63 axes [64] claims 1 cuts [48, 96, 130]
theorem geometry06_95 : PositiveResidual batch06Witnesses[95]! := local_geometry06_95

end FivePointMonotone.Solutions.Orders.B02.Complete
