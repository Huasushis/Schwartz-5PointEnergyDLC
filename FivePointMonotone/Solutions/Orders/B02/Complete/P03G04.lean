import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry03_41 from batch03Witnesses 41 bits 80 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 312]
theorem geometry03_41 : PositiveResidual batch03Witnesses[41]! := local_geometry03_41
geometric_case local_geometry03_42 from batch03Witnesses 42 bits 88 axes [24] claims 1 cuts [48, 96, 144, 192, 240, 249]
theorem geometry03_42 : PositiveResidual batch03Witnesses[42]! := local_geometry03_42
geometric_case local_geometry03_43 from batch03Witnesses 43 bits 99 axes [64] claims 1 cuts [48, 96, 144, 192, 240, 244]
theorem geometry03_43 : PositiveResidual batch03Witnesses[43]! := local_geometry03_43
geometric_case local_geometry03_44 from batch03Witnesses 44 bits 99 axes [90] claims 1 cuts [48, 96, 144, 192, 240]
theorem geometry03_44 : PositiveResidual batch03Witnesses[44]! := local_geometry03_44
geometric_case local_geometry03_45 from batch03Witnesses 45 bits 63 axes [56] claims 1 cuts [32, 64, 96, 128, 160, 192, 196]
theorem geometry03_45 : PositiveResidual batch03Witnesses[45]! := local_geometry03_45
geometric_case local_geometry03_47 from batch03Witnesses 47 bits 76 axes [14] claims 1 cuts [48, 96, 144, 192, 227]
theorem geometry03_47 : PositiveResidual batch03Witnesses[47]! := local_geometry03_47
geometric_case local_geometry03_48 from batch03Witnesses 48 bits 99 axes [90] claims 1 cuts [48, 96, 144, 192, 222]
theorem geometry03_48 : PositiveResidual batch03Witnesses[48]! := local_geometry03_48
geometric_case local_geometry03_49 from batch03Witnesses 49 bits 76 axes [14] claims 1 cuts [48, 96, 144, 192, 218]
theorem geometry03_49 : PositiveResidual batch03Witnesses[49]! := local_geometry03_49
geometric_case local_geometry03_50 from batch03Witnesses 50 bits 63 axes [18] claims 1 cuts [32, 64, 96, 128, 160, 178]
theorem geometry03_50 : PositiveResidual batch03Witnesses[50]! := local_geometry03_50
geometric_case local_geometry03_51 from batch03Witnesses 51 bits 92 axes [90] claims 1 cuts [48, 96, 144, 192, 212]
theorem geometry03_51 : PositiveResidual batch03Witnesses[51]! := local_geometry03_51
geometric_case local_geometry03_52 from batch03Witnesses 52 bits 56 axes [24] claims 1 cuts [32, 64, 96, 128, 160, 172]
theorem geometry03_52 : PositiveResidual batch03Witnesses[52]! := local_geometry03_52
geometric_case local_geometry03_53 from batch03Witnesses 53 bits 59 axes [17] claims 1 cuts [48, 96, 144, 192, 206]
theorem geometry03_53 : PositiveResidual batch03Witnesses[53]! := local_geometry03_53

end FivePointMonotone.Solutions.Orders.B02.Complete
