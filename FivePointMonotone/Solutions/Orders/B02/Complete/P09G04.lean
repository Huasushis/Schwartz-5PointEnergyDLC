import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry09_38 from batch09Witnesses 38 bits 87 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 335]
theorem geometry09_38 : PositiveResidual batch09Witnesses[38]! := local_geometry09_38
geometric_case local_geometry09_39 from batch09Witnesses 39 bits 109 axes [91] claims 1 cuts [48, 96, 144, 192, 240, 266]
theorem geometry09_39 : PositiveResidual batch09Witnesses[39]! := local_geometry09_39
geometric_case local_geometry09_40 from batch09Witnesses 40 bits 105 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 263]
theorem geometry09_40 : PositiveResidual batch09Witnesses[40]! := local_geometry09_40
geometric_case local_geometry09_41 from batch09Witnesses 41 bits 95 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 253]
theorem geometry09_41 : PositiveResidual batch09Witnesses[41]! := local_geometry09_41
geometric_case local_geometry09_42 from batch09Witnesses 42 bits 95 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 252]
theorem geometry09_42 : PositiveResidual batch09Witnesses[42]! := local_geometry09_42
geometric_case local_geometry09_43 from batch09Witnesses 43 bits 104 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 306]
theorem geometry09_43 : PositiveResidual batch09Witnesses[43]! := local_geometry09_43
geometric_case local_geometry09_44 from batch09Witnesses 44 bits 88 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 241]
theorem geometry09_44 : PositiveResidual batch09Witnesses[44]! := local_geometry09_44
geometric_case local_geometry09_45 from batch09Witnesses 45 bits 86 axes [92] claims 1 cuts [48, 96, 144, 192, 240]
theorem geometry09_45 : PositiveResidual batch09Witnesses[45]! := local_geometry09_45
geometric_case local_geometry09_46 from batch09Witnesses 46 bits 89 axes [90] claims 1 cuts [48, 96, 144, 192, 232]
theorem geometry09_46 : PositiveResidual batch09Witnesses[46]! := local_geometry09_46
geometric_case local_geometry09_47 from batch09Witnesses 47 bits 86 axes [90] claims 1 cuts [48, 96, 144, 192, 231]
theorem geometry09_47 : PositiveResidual batch09Witnesses[47]! := local_geometry09_47
geometric_case local_geometry09_48 from batch09Witnesses 48 bits 127 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 275]
theorem geometry09_48 : PositiveResidual batch09Witnesses[48]! := local_geometry09_48
geometric_case local_geometry09_49 from batch09Witnesses 49 bits 68 axes [24] claims 1 cuts [32, 64, 96, 128, 160, 183]
theorem geometry09_49 : PositiveResidual batch09Witnesses[49]! := local_geometry09_49

end FivePointMonotone.Solutions.Orders.B02.Complete
