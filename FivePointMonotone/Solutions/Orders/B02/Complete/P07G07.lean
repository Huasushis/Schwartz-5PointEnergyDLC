import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry07_74 from batch07Witnesses 74 bits 60 axes [60] claims 1 cuts [48, 96, 144, 151]
theorem geometry07_74 : PositiveResidual batch07Witnesses[74]! := local_geometry07_74
geometric_case local_geometry07_76 from batch07Witnesses 76 bits 63 axes [37] claims 1 cuts [48, 96, 144, 146]
theorem geometry07_76 : PositiveResidual batch07Witnesses[76]! := local_geometry07_76
geometric_case local_geometry07_77 from batch07Witnesses 77 bits 63 axes [51] claims 1 cuts [48, 96, 144]
theorem geometry07_77 : PositiveResidual batch07Witnesses[77]! := local_geometry07_77
geometric_case local_geometry07_78 from batch07Witnesses 78 bits 71 axes [80] claims 1 cuts [48, 96, 144, 192, 218]
theorem geometry07_78 : PositiveResidual batch07Witnesses[78]! := local_geometry07_78
geometric_case local_geometry07_79 from batch07Witnesses 79 bits 60 axes [80] claims 1 cuts [48, 96, 144, 192, 217]
theorem geometry07_79 : PositiveResidual batch07Witnesses[79]! := local_geometry07_79
geometric_case local_geometry07_80 from batch07Witnesses 80 bits 56 axes [19] claims 1 cuts [48, 96, 136]
theorem geometry07_80 : PositiveResidual batch07Witnesses[80]! := local_geometry07_80
geometric_case local_geometry07_82 from batch07Witnesses 82 bits 78 axes [84] claims 1 cuts [48, 96, 144, 161]
theorem geometry07_82 : PositiveResidual batch07Witnesses[82]! := local_geometry07_82
geometric_case local_geometry07_83 from batch07Witnesses 83 bits 60 axes [47] claims 1 cuts [48, 96, 144, 159]
theorem geometry07_83 : PositiveResidual batch07Witnesses[83]! := local_geometry07_83
geometric_case local_geometry07_91 from batch07Witnesses 91 bits 57 axes [21] claims 1 cuts [48, 96, 123]
theorem geometry07_91 : PositiveResidual batch07Witnesses[91]! := local_geometry07_91
geometric_case local_geometry07_94 from batch07Witnesses 94 bits 56 axes [28] claims 1 cuts [48, 96, 105]
theorem geometry07_94 : PositiveResidual batch07Witnesses[94]! := local_geometry07_94
geometric_case local_geometry07_95 from batch07Witnesses 95 bits 61 axes [31] claims 1 cuts [48, 96, 105]
theorem geometry07_95 : PositiveResidual batch07Witnesses[95]! := local_geometry07_95

end FivePointMonotone.Solutions.Orders.B02.Complete
