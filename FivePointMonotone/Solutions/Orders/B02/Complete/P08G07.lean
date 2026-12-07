import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry08_80 from batch08Witnesses 80 bits 100 axes [45] claims 1 cuts [48, 96, 144, 192, 212]
theorem geometry08_80 : PositiveResidual batch08Witnesses[80]! := local_geometry08_80
geometric_case local_geometry08_81 from batch08Witnesses 81 bits 66 axes [24] claims 1 cuts [48, 96, 133]
theorem geometry08_81 : PositiveResidual batch08Witnesses[81]! := local_geometry08_81
geometric_case local_geometry08_82 from batch08Witnesses 82 bits 74 axes [54] claims 1 cuts [48, 96, 144, 161]
theorem geometry08_82 : PositiveResidual batch08Witnesses[82]! := local_geometry08_82
geometric_case local_geometry08_83 from batch08Witnesses 83 bits 86 axes [37] claims 1 cuts [48, 96, 144, 159]
theorem geometry08_83 : PositiveResidual batch08Witnesses[83]! := local_geometry08_83
geometric_case local_geometry08_84 from batch08Witnesses 84 bits 65 axes [20] claims 1 cuts [48, 96, 144, 151]
theorem geometry08_84 : PositiveResidual batch08Witnesses[84]! := local_geometry08_84
geometric_case local_geometry08_88 from batch08Witnesses 88 bits 56 axes [71] claims 1 cuts [48, 96, 136]
theorem geometry08_88 : PositiveResidual batch08Witnesses[88]! := local_geometry08_88

end FivePointMonotone.Solutions.Orders.B02.Complete
