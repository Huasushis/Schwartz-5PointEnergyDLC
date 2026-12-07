import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry13_62 from batch13Witnesses 62 bits 89 axes [63] claims 1 cuts [48, 96, 144, 180]
theorem geometry13_62 : PositiveResidual batch13Witnesses[62]! := local_geometry13_62
geometric_case local_geometry13_64 from batch13Witnesses 64 bits 64 axes [57] claims 1 cuts [48, 96, 144, 177]
theorem geometry13_64 : PositiveResidual batch13Witnesses[64]! := local_geometry13_64
geometric_case local_geometry13_67 from batch13Witnesses 67 bits 56 axes [100] claims 1 cuts [48, 96, 144, 167]
theorem geometry13_67 : PositiveResidual batch13Witnesses[67]! := local_geometry13_67
geometric_case local_geometry13_68 from batch13Witnesses 68 bits 93 axes [60] claims 1 cuts [48, 96, 144, 192, 204]
theorem geometry13_68 : PositiveResidual batch13Witnesses[68]! := local_geometry13_68
geometric_case local_geometry13_70 from batch13Witnesses 70 bits 57 axes [57] claims 1 cuts [48, 96, 144, 160]
theorem geometry13_70 : PositiveResidual batch13Witnesses[70]! := local_geometry13_70
geometric_case local_geometry13_71 from batch13Witnesses 71 bits 106 axes [70] claims 1 cuts [48, 96, 144, 192, 240, 247]
theorem geometry13_71 : PositiveResidual batch13Witnesses[71]! := local_geometry13_71
geometric_case local_geometry13_72 from batch13Witnesses 72 bits 98 axes [70] claims 1 cuts [48, 96, 144, 192, 240, 245]
theorem geometry13_72 : PositiveResidual batch13Witnesses[72]! := local_geometry13_72
geometric_case local_geometry13_73 from batch13Witnesses 73 bits 79 axes [77] claims 1 cuts [48, 96, 144, 190]
theorem geometry13_73 : PositiveResidual batch13Witnesses[73]! := local_geometry13_73
geometric_case local_geometry13_75 from batch13Witnesses 75 bits 68 axes [25] claims 1 cuts [48, 96, 144, 147]
theorem geometry13_75 : PositiveResidual batch13Witnesses[75]! := local_geometry13_75
geometric_case local_geometry13_76 from batch13Witnesses 76 bits 56 axes [24] claims 1 cuts [48, 96, 144, 146]
theorem geometry13_76 : PositiveResidual batch13Witnesses[76]! := local_geometry13_76
geometric_case local_geometry13_77 from batch13Witnesses 77 bits 95 axes [84] claims 1 cuts [48, 96, 144, 176]
theorem geometry13_77 : PositiveResidual batch13Witnesses[77]! := local_geometry13_77
geometric_case local_geometry13_78 from batch13Witnesses 78 bits 56 axes [100] claims 1 cuts [48, 96, 144, 174]
theorem geometry13_78 : PositiveResidual batch13Witnesses[78]! := local_geometry13_78

end FivePointMonotone.Solutions.Orders.B02.Complete
