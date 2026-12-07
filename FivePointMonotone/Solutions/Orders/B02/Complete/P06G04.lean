import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry06_37 from batch06Witnesses 37 bits 102 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 340]
theorem geometry06_37 : PositiveResidual batch06Witnesses[37]! := local_geometry06_37
geometric_case local_geometry06_38 from batch06Witnesses 38 bits 109 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 271]
theorem geometry06_38 : PositiveResidual batch06Witnesses[38]! := local_geometry06_38
geometric_case local_geometry06_39 from batch06Witnesses 39 bits 108 axes [27] claims 1 cuts [48, 96, 144, 192, 240, 266]
theorem geometry06_39 : PositiveResidual batch06Witnesses[39]! := local_geometry06_39
geometric_case local_geometry06_41 from batch06Witnesses 41 bits 107 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 253]
theorem geometry06_41 : PositiveResidual batch06Witnesses[41]! := local_geometry06_41
geometric_case local_geometry06_42 from batch06Witnesses 42 bits 99 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 251]
theorem geometry06_42 : PositiveResidual batch06Witnesses[42]! := local_geometry06_42
geometric_case local_geometry06_43 from batch06Witnesses 43 bits 111 axes [27] claims 1 cuts [48, 96, 144, 192, 240, 246]
theorem geometry06_43 : PositiveResidual batch06Witnesses[43]! := local_geometry06_43
geometric_case local_geometry06_44 from batch06Witnesses 44 bits 103 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 243]
theorem geometry06_44 : PositiveResidual batch06Witnesses[44]! := local_geometry06_44
geometric_case local_geometry06_45 from batch06Witnesses 45 bits 89 axes [90] claims 1 cuts [48, 96, 144, 192, 238]
theorem geometry06_45 : PositiveResidual batch06Witnesses[45]! := local_geometry06_45
geometric_case local_geometry06_46 from batch06Witnesses 46 bits 57 axes [24] claims 1 cuts [32, 64, 96, 128, 160, 192, 196]
theorem geometry06_46 : PositiveResidual batch06Witnesses[46]! := local_geometry06_46
geometric_case local_geometry06_47 from batch06Witnesses 47 bits 75 axes [37] claims 1 cuts [32, 64, 96, 128, 160, 188]
theorem geometry06_47 : PositiveResidual batch06Witnesses[47]! := local_geometry06_47
geometric_case local_geometry06_48 from batch06Witnesses 48 bits 75 axes [20] claims 1 cuts [32, 64, 96, 128, 160, 184]
theorem geometry06_48 : PositiveResidual batch06Witnesses[48]! := local_geometry06_48
geometric_case local_geometry06_49 from batch06Witnesses 49 bits 95 axes [34] claims 1 cuts [48, 96, 144, 192, 220]
theorem geometry06_49 : PositiveResidual batch06Witnesses[49]! := local_geometry06_49

end FivePointMonotone.Solutions.Orders.B02.Complete
