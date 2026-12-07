import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry04_49 from batch04Witnesses 49 bits 87 axes [56] claims 1 cuts [48, 96, 144, 192, 220]
theorem geometry04_49 : PositiveResidual batch04Witnesses[49]! := local_geometry04_49
geometric_case local_geometry04_52 from batch04Witnesses 52 bits 62 axes [80] claims 1 cuts [32, 64, 96, 128, 160, 175]
theorem geometry04_52 : PositiveResidual batch04Witnesses[52]! := local_geometry04_52
geometric_case local_geometry04_53 from batch04Witnesses 53 bits 66 axes [97] claims 1 cuts [48, 96, 144, 192, 240, 255]
theorem geometry04_53 : PositiveResidual batch04Witnesses[53]! := local_geometry04_53
geometric_case local_geometry04_54 from batch04Witnesses 54 bits 94 axes [37] claims 1 cuts [48, 96, 144, 192, 203]
theorem geometry04_54 : PositiveResidual batch04Witnesses[54]! := local_geometry04_54
geometric_case local_geometry04_55 from batch04Witnesses 55 bits 101 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 249]
theorem geometry04_55 : PositiveResidual batch04Witnesses[55]! := local_geometry04_55
geometric_case local_geometry04_56 from batch04Witnesses 56 bits 92 axes [81] claims 1 cuts [48, 96, 144, 192, 240, 244]
theorem geometry04_56 : PositiveResidual batch04Witnesses[56]! := local_geometry04_56
geometric_case local_geometry04_57 from batch04Witnesses 57 bits 94 axes [50] claims 1 cuts [48, 96, 144, 192, 195]
theorem geometry04_57 : PositiveResidual batch04Witnesses[57]! := local_geometry04_57
geometric_case local_geometry04_58 from batch04Witnesses 58 bits 81 axes [47] claims 1 cuts [48, 96, 144, 192, 193]
theorem geometry04_58 : PositiveResidual batch04Witnesses[58]! := local_geometry04_58
geometric_case local_geometry04_60 from batch04Witnesses 60 bits 81 axes [25] claims 1 cuts [48, 96, 144, 186]
theorem geometry04_60 : PositiveResidual batch04Witnesses[60]! := local_geometry04_60
geometric_case local_geometry04_61 from batch04Witnesses 61 bits 102 axes [80] claims 1 cuts [48, 96, 144, 192, 225]
theorem geometry04_61 : PositiveResidual batch04Witnesses[61]! := local_geometry04_61
geometric_case local_geometry04_62 from batch04Witnesses 62 bits 98 axes [83] claims 1 cuts [48, 96, 144, 192, 222]
theorem geometry04_62 : PositiveResidual batch04Witnesses[62]! := local_geometry04_62
geometric_case local_geometry04_63 from batch04Witnesses 63 bits 82 axes [51] claims 1 cuts [48, 96, 144, 178]
theorem geometry04_63 : PositiveResidual batch04Witnesses[63]! := local_geometry04_63

end FivePointMonotone.Solutions.Orders.B02.Complete
