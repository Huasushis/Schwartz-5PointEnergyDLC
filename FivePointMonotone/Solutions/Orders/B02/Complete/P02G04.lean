import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry02_38 from batch02Witnesses 38 bits 101 axes [99] claims 1 cuts [48, 96, 144, 192, 240, 288, 328]
theorem geometry02_38 : PositiveResidual batch02Witnesses[38]! := local_geometry02_38
geometric_case local_geometry02_39 from batch02Witnesses 39 bits 63 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 324]
theorem geometry02_39 : PositiveResidual batch02Witnesses[39]! := local_geometry02_39
geometric_case local_geometry02_40 from batch02Witnesses 40 bits 96 axes [98] claims 1 cuts [48, 96, 144, 192, 240, 288, 314]
theorem geometry02_40 : PositiveResidual batch02Witnesses[40]! := local_geometry02_40
geometric_case local_geometry02_41 from batch02Witnesses 41 bits 84 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 311]
theorem geometry02_41 : PositiveResidual batch02Witnesses[41]! := local_geometry02_41
geometric_case local_geometry02_42 from batch02Witnesses 42 bits 99 axes [27] claims 1 cuts [48, 96, 144, 192, 240, 246]
theorem geometry02_42 : PositiveResidual batch02Witnesses[42]! := local_geometry02_42
geometric_case local_geometry02_44 from batch02Witnesses 44 bits 116 axes [51] claims 1 cuts [48, 96, 144, 192, 240]
theorem geometry02_44 : PositiveResidual batch02Witnesses[44]! := local_geometry02_44
geometric_case local_geometry02_47 from batch02Witnesses 47 bits 90 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 350]
theorem geometry02_47 : PositiveResidual batch02Witnesses[47]! := local_geometry02_47
geometric_case local_geometry02_48 from batch02Witnesses 48 bits 100 axes [92] claims 1 cuts [48, 96, 144, 192, 220]
theorem geometry02_48 : PositiveResidual batch02Witnesses[48]! := local_geometry02_48
geometric_case local_geometry02_49 from batch02Witnesses 49 bits 80 axes [70] claims 1 cuts [48, 96, 144, 192, 217]
theorem geometry02_49 : PositiveResidual batch02Witnesses[49]! := local_geometry02_49
geometric_case local_geometry02_50 from batch02Witnesses 50 bits 89 axes [17] claims 1 cuts [48, 96, 144, 192, 214]
theorem geometry02_50 : PositiveResidual batch02Witnesses[50]! := local_geometry02_50
geometric_case local_geometry02_51 from batch02Witnesses 51 bits 76 axes [54] claims 1 cuts [32, 64, 96, 128, 160, 174]
theorem geometry02_51 : PositiveResidual batch02Witnesses[51]! := local_geometry02_51
geometric_case local_geometry02_52 from batch02Witnesses 52 bits 92 axes [27] claims 1 cuts [48, 96, 144, 192, 207]
theorem geometry02_52 : PositiveResidual batch02Witnesses[52]! := local_geometry02_52

end FivePointMonotone.Solutions.Orders.B02.Complete
