import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry07_48 from batch07Witnesses 48 bits 106 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 349]
theorem geometry07_48 : PositiveResidual batch07Witnesses[48]! := local_geometry07_48
geometric_case local_geometry07_49 from batch07Witnesses 49 bits 64 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 273]
theorem geometry07_49 : PositiveResidual batch07Witnesses[49]! := local_geometry07_49
geometric_case local_geometry07_50 from batch07Witnesses 50 bits 88 axes [67] claims 1 cuts [48, 96, 144, 192, 216]
theorem geometry07_50 : PositiveResidual batch07Witnesses[50]! := local_geometry07_50
geometric_case local_geometry07_51 from batch07Witnesses 51 bits 92 axes [34] claims 1 cuts [48, 96, 144, 192, 215]
theorem geometry07_51 : PositiveResidual batch07Witnesses[51]! := local_geometry07_51
geometric_case local_geometry07_52 from batch07Witnesses 52 bits 96 axes [47] claims 1 cuts [48, 96, 144, 192, 209]
theorem geometry07_52 : PositiveResidual batch07Witnesses[52]! := local_geometry07_52
geometric_case local_geometry07_53 from batch07Witnesses 53 bits 85 axes [27] claims 1 cuts [48, 96, 144, 192, 208]
theorem geometry07_53 : PositiveResidual batch07Witnesses[53]! := local_geometry07_53
geometric_case local_geometry07_54 from batch07Witnesses 54 bits 101 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 318]
theorem geometry07_54 : PositiveResidual batch07Witnesses[54]! := local_geometry07_54
geometric_case local_geometry07_55 from batch07Witnesses 55 bits 78 axes [44] claims 1 cuts [48, 96, 144, 192, 201]
theorem geometry07_55 : PositiveResidual batch07Witnesses[55]! := local_geometry07_55
geometric_case local_geometry07_56 from batch07Witnesses 56 bits 66 axes [57] claims 1 cuts [48, 96, 144, 192, 199]
theorem geometry07_56 : PositiveResidual batch07Witnesses[56]! := local_geometry07_56
geometric_case local_geometry07_57 from batch07Witnesses 57 bits 92 axes [70] claims 1 cuts [48, 96, 144, 192, 240, 288, 304]
theorem geometry07_57 : PositiveResidual batch07Witnesses[57]! := local_geometry07_57
geometric_case local_geometry07_58 from batch07Witnesses 58 bits 84 axes [81] claims 1 cuts [48, 96, 144, 191]
theorem geometry07_58 : PositiveResidual batch07Witnesses[58]! := local_geometry07_58
geometric_case local_geometry07_60 from batch07Witnesses 60 bits 92 axes [70] claims 1 cuts [48, 96, 144, 192, 231]
theorem geometry07_60 : PositiveResidual batch07Witnesses[60]! := local_geometry07_60

end FivePointMonotone.Solutions.Orders.B02.Complete
