import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry02_53 from batch02Witnesses 53 bits 92 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 254]
theorem geometry02_53 : PositiveResidual batch02Witnesses[53]! := local_geometry02_53
geometric_case local_geometry02_54 from batch02Witnesses 54 bits 98 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 247]
theorem geometry02_54 : PositiveResidual batch02Witnesses[54]! := local_geometry02_54
geometric_case local_geometry02_55 from batch02Witnesses 55 bits 93 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 243]
theorem geometry02_55 : PositiveResidual batch02Witnesses[55]! := local_geometry02_55
geometric_case local_geometry02_56 from batch02Witnesses 56 bits 81 axes [27] claims 1 cuts [48, 96, 144, 192, 195]
theorem geometry02_56 : PositiveResidual batch02Witnesses[56]! := local_geometry02_56
geometric_case local_geometry02_57 from batch02Witnesses 57 bits 97 axes [80] claims 1 cuts [48, 96, 144, 192, 238]
theorem geometry02_57 : PositiveResidual batch02Witnesses[57]! := local_geometry02_57
geometric_case local_geometry02_58 from batch02Witnesses 58 bits 72 axes [24] claims 1 cuts [48, 96, 144, 189]
theorem geometry02_58 : PositiveResidual batch02Witnesses[58]! := local_geometry02_58
geometric_case local_geometry02_59 from batch02Witnesses 59 bits 82 axes [37] claims 1 cuts [48, 96, 144, 186]
theorem geometry02_59 : PositiveResidual batch02Witnesses[59]! := local_geometry02_59
geometric_case local_geometry02_60 from batch02Witnesses 60 bits 74 axes [37] claims 1 cuts [48, 96, 144, 182]
theorem geometry02_60 : PositiveResidual batch02Witnesses[60]! := local_geometry02_60
geometric_case local_geometry02_61 from batch02Witnesses 61 bits 66 axes [67] claims 1 cuts [48, 96, 144, 180]
theorem geometry02_61 : PositiveResidual batch02Witnesses[61]! := local_geometry02_61
geometric_case local_geometry02_62 from batch02Witnesses 62 bits 100 axes [80] claims 1 cuts [48, 96, 144, 192, 220]
theorem geometry02_62 : PositiveResidual batch02Witnesses[62]! := local_geometry02_62
geometric_case local_geometry02_63 from batch02Witnesses 63 bits 61 axes [80] claims 1 cuts [48, 96, 144, 177]
theorem geometry02_63 : PositiveResidual batch02Witnesses[63]! := local_geometry02_63
geometric_case local_geometry02_64 from batch02Witnesses 64 bits 63 axes [80] claims 1 cuts [48, 96, 144, 173]
theorem geometry02_64 : PositiveResidual batch02Witnesses[64]! := local_geometry02_64

end FivePointMonotone.Solutions.Orders.B02.Complete
