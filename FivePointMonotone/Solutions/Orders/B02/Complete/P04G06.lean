import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry04_64 from batch04Witnesses 64 bits 72 axes [44] claims 1 cuts [48, 96, 144, 177]
theorem geometry04_64 : PositiveResidual batch04Witnesses[64]! := local_geometry04_64
geometric_case local_geometry04_65 from batch04Witnesses 65 bits 56 axes [24] claims 1 cuts [32, 64, 96, 128, 143]
theorem geometry04_65 : PositiveResidual batch04Witnesses[65]! := local_geometry04_65
geometric_case local_geometry04_66 from batch04Witnesses 66 bits 99 axes [35] claims 1 cuts [48, 96, 144, 192, 213]
theorem geometry04_66 : PositiveResidual batch04Witnesses[66]! := local_geometry04_66
geometric_case local_geometry04_67 from batch04Witnesses 67 bits 64 axes [11] claims 1 cuts [32, 64, 96, 128, 138]
theorem geometry04_67 : PositiveResidual batch04Witnesses[67]! := local_geometry04_67
geometric_case local_geometry04_68 from batch04Witnesses 68 bits 106 axes [70] claims 1 cuts [48, 96, 144, 192, 240, 259]
theorem geometry04_68 : PositiveResidual batch04Witnesses[68]! := local_geometry04_68
geometric_case local_geometry04_69 from batch04Witnesses 69 bits 72 axes [20] claims 1 cuts [48, 96, 144, 163]
theorem geometry04_69 : PositiveResidual batch04Witnesses[69]! := local_geometry04_69
geometric_case local_geometry04_70 from batch04Witnesses 70 bits 93 axes [37] claims 1 cuts [48, 96, 144, 192, 199]
theorem geometry04_70 : PositiveResidual batch04Witnesses[70]! := local_geometry04_70
geometric_case local_geometry04_71 from batch04Witnesses 71 bits 89 axes [80] claims 1 cuts [48, 96, 144, 192, 197]
theorem geometry04_71 : PositiveResidual batch04Witnesses[71]! := local_geometry04_71
geometric_case local_geometry04_73 from batch04Witnesses 73 bits 84 axes [70] claims 1 cuts [48, 96, 144, 191]
theorem geometry04_73 : PositiveResidual batch04Witnesses[73]! := local_geometry04_73
geometric_case local_geometry04_74 from batch04Witnesses 74 bits 85 axes [70] claims 1 cuts [48, 96, 144, 186]
theorem geometry04_74 : PositiveResidual batch04Witnesses[74]! := local_geometry04_74
geometric_case local_geometry04_75 from batch04Witnesses 75 bits 68 axes [20] claims 1 cuts [48, 96, 144, 147]
theorem geometry04_75 : PositiveResidual batch04Witnesses[75]! := local_geometry04_75
geometric_case local_geometry04_76 from batch04Witnesses 76 bits 75 axes [70] claims 1 cuts [48, 96, 144, 192, 228]
theorem geometry04_76 : PositiveResidual batch04Witnesses[76]! := local_geometry04_76

end FivePointMonotone.Solutions.Orders.B02.Complete
