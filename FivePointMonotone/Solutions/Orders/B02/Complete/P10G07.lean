import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry10_81 from batch10Witnesses 81 bits 95 axes [60] claims 1 cuts [48, 96, 144, 192, 209]
theorem geometry10_81 : PositiveResidual batch10Witnesses[81]! := local_geometry10_81
geometric_case local_geometry10_82 from batch10Witnesses 82 bits 57 axes [70] claims 1 cuts [48, 96, 144, 161]
theorem geometry10_82 : PositiveResidual batch10Witnesses[82]! := local_geometry10_82
geometric_case local_geometry10_84 from batch10Witnesses 84 bits 57 axes [82] claims 1 cuts [48, 96, 144, 153]
theorem geometry10_84 : PositiveResidual batch10Witnesses[84]! := local_geometry10_84
geometric_case local_geometry10_85 from batch10Witnesses 85 bits 65 axes [27] claims 1 cuts [48, 96, 144, 146]
theorem geometry10_85 : PositiveResidual batch10Witnesses[85]! := local_geometry10_85
geometric_case local_geometry10_86 from batch10Witnesses 86 bits 73 axes [72] claims 1 cuts [48, 96, 144, 180]
theorem geometry10_86 : PositiveResidual batch10Witnesses[86]! := local_geometry10_86
geometric_case local_geometry10_88 from batch10Witnesses 88 bits 90 axes [70] claims 1 cuts [48, 96, 144, 173]
theorem geometry10_88 : PositiveResidual batch10Witnesses[88]! := local_geometry10_88
geometric_case local_geometry10_89 from batch10Witnesses 89 bits 84 axes [70] claims 1 cuts [48, 96, 144, 163]
theorem geometry10_89 : PositiveResidual batch10Witnesses[89]! := local_geometry10_89

end FivePointMonotone.Solutions.Orders.B02.Complete
