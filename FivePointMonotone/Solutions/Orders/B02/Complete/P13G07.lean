import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry13_79 from batch13Witnesses 79 bits 58 axes [17] claims 1 cuts [48, 96, 137]
theorem geometry13_79 : PositiveResidual batch13Witnesses[79]! := local_geometry13_79
geometric_case local_geometry13_83 from batch13Witnesses 83 bits 77 axes [53] claims 1 cuts [48, 96, 144, 159]
theorem geometry13_83 : PositiveResidual batch13Witnesses[83]! := local_geometry13_83
geometric_case local_geometry13_84 from batch13Witnesses 84 bits 91 axes [70] claims 1 cuts [48, 96, 144, 189]
theorem geometry13_84 : PositiveResidual batch13Witnesses[84]! := local_geometry13_84
geometric_case local_geometry13_86 from batch13Witnesses 86 bits 65 axes [32] claims 1 cuts [48, 96, 142]
theorem geometry13_86 : PositiveResidual batch13Witnesses[86]! := local_geometry13_86
geometric_case local_geometry13_87 from batch13Witnesses 87 bits 81 axes [61] claims 1 cuts [48, 96, 144, 177]
theorem geometry13_87 : PositiveResidual batch13Witnesses[87]! := local_geometry13_87
geometric_case local_geometry13_88 from batch13Witnesses 88 bits 60 axes [28] claims 1 cuts [48, 96, 110]
theorem geometry13_88 : PositiveResidual batch13Witnesses[88]! := local_geometry13_88
geometric_case local_geometry13_89 from batch13Witnesses 89 bits 64 axes [24] claims 1 cuts [48, 96, 129]
theorem geometry13_89 : PositiveResidual batch13Witnesses[89]! := local_geometry13_89
geometric_case local_geometry13_90 from batch13Witnesses 90 bits 70 axes [60] claims 1 cuts [48, 96, 144, 162]
theorem geometry13_90 : PositiveResidual batch13Witnesses[90]! := local_geometry13_90

end FivePointMonotone.Solutions.Orders.B02.Complete
