import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry02_66 from batch02Witnesses 66 bits 84 axes [19] claims 1 cuts [48, 96, 144, 168]
theorem geometry02_66 : PositiveResidual batch02Witnesses[66]! := local_geometry02_66
geometric_case local_geometry02_67 from batch02Witnesses 67 bits 77 axes [14] claims 1 cuts [48, 96, 144, 192, 206]
theorem geometry02_67 : PositiveResidual batch02Witnesses[67]! := local_geometry02_67
geometric_case local_geometry02_69 from batch02Witnesses 69 bits 56 axes [100] claims 1 cuts [48, 96, 144, 162]
theorem geometry02_69 : PositiveResidual batch02Witnesses[69]! := local_geometry02_69
geometric_case local_geometry02_70 from batch02Witnesses 70 bits 80 axes [80] claims 1 cuts [48, 96, 144, 192, 195]
theorem geometry02_70 : PositiveResidual batch02Witnesses[70]! := local_geometry02_70
geometric_case local_geometry02_71 from batch02Witnesses 71 bits 76 axes [80] claims 1 cuts [48, 96, 144, 192, 193]
theorem geometry02_71 : PositiveResidual batch02Witnesses[71]! := local_geometry02_71
geometric_case local_geometry02_75 from batch02Witnesses 75 bits 74 axes [21] claims 1 cuts [48, 96, 144, 146]
theorem geometry02_75 : PositiveResidual batch02Witnesses[75]! := local_geometry02_75
geometric_case local_geometry02_76 from batch02Witnesses 76 bits 56 axes [27] claims 1 cuts [48, 96, 144]
theorem geometry02_76 : PositiveResidual batch02Witnesses[76]! := local_geometry02_76
geometric_case local_geometry02_77 from batch02Witnesses 77 bits 56 axes [43] claims 1 cuts [48, 96, 140]
theorem geometry02_77 : PositiveResidual batch02Witnesses[77]! := local_geometry02_77
geometric_case local_geometry02_78 from batch02Witnesses 78 bits 66 axes [24] claims 1 cuts [48, 96, 137]
theorem geometry02_78 : PositiveResidual batch02Witnesses[78]! := local_geometry02_78
geometric_case local_geometry02_79 from batch02Witnesses 79 bits 58 axes [24] claims 1 cuts [48, 96, 137]
theorem geometry02_79 : PositiveResidual batch02Witnesses[79]! := local_geometry02_79
geometric_case local_geometry02_80 from batch02Witnesses 80 bits 71 axes [37] claims 1 cuts [48, 96, 144, 166]
theorem geometry02_80 : PositiveResidual batch02Witnesses[80]! := local_geometry02_80
geometric_case local_geometry02_81 from batch02Witnesses 81 bits 65 axes [70] claims 1 cuts [48, 96, 144, 160]
theorem geometry02_81 : PositiveResidual batch02Witnesses[81]! := local_geometry02_81

end FivePointMonotone.Solutions.Orders.B02.Complete
