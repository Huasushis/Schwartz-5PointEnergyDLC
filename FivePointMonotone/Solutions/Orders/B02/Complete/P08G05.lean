import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry08_50 from batch08Witnesses 50 bits 91 axes [60] claims 1 cuts [48, 96, 144, 192, 216]
theorem geometry08_50 : PositiveResidual batch08Witnesses[50]! := local_geometry08_50
geometric_case local_geometry08_51 from batch08Witnesses 51 bits 110 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 265]
theorem geometry08_51 : PositiveResidual batch08Witnesses[51]! := local_geometry08_51
geometric_case local_geometry08_52 from batch08Witnesses 52 bits 84 axes [24] claims 1 cuts [48, 96, 144, 192, 209]
theorem geometry08_52 : PositiveResidual batch08Witnesses[52]! := local_geometry08_52
geometric_case local_geometry08_53 from batch08Witnesses 53 bits 98 axes [94] claims 1 cuts [48, 96, 144, 192, 208]
theorem geometry08_53 : PositiveResidual batch08Witnesses[53]! := local_geometry08_53
geometric_case local_geometry08_54 from batch08Witnesses 54 bits 68 axes [14] claims 1 cuts [48, 96, 144, 192, 206]
theorem geometry08_54 : PositiveResidual batch08Witnesses[54]! := local_geometry08_54
geometric_case local_geometry08_57 from batch08Witnesses 57 bits 82 axes [90] claims 1 cuts [48, 96, 144, 192, 195]
theorem geometry08_57 : PositiveResidual batch08Witnesses[57]! := local_geometry08_57
geometric_case local_geometry08_58 from batch08Witnesses 58 bits 67 axes [34] claims 1 cuts [32, 64, 96, 128, 160]
theorem geometry08_58 : PositiveResidual batch08Witnesses[58]! := local_geometry08_58
geometric_case local_geometry08_59 from batch08Witnesses 59 bits 110 axes [80] claims 1 cuts [48, 96, 144, 192, 233]
theorem geometry08_59 : PositiveResidual batch08Witnesses[59]! := local_geometry08_59
geometric_case local_geometry08_60 from batch08Witnesses 60 bits 91 axes [27] claims 1 cuts [48, 96, 144, 184]
theorem geometry08_60 : PositiveResidual batch08Witnesses[60]! := local_geometry08_60
geometric_case local_geometry08_62 from batch08Witnesses 62 bits 67 axes [25] claims 1 cuts [32, 64, 96, 128, 149]
theorem geometry08_62 : PositiveResidual batch08Witnesses[62]! := local_geometry08_62
geometric_case local_geometry08_64 from batch08Witnesses 64 bits 65 axes [24] claims 1 cuts [32, 64, 96, 128, 145]
theorem geometry08_64 : PositiveResidual batch08Witnesses[64]! := local_geometry08_64
geometric_case local_geometry08_65 from batch08Witnesses 65 bits 56 axes [24] claims 1 cuts [48, 96, 144, 175]
theorem geometry08_65 : PositiveResidual batch08Witnesses[65]! := local_geometry08_65

end FivePointMonotone.Solutions.Orders.B02.Complete
