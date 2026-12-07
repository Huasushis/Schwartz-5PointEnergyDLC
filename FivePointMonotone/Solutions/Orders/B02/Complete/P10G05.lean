import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry10_50 from batch10Witnesses 50 bits 91 axes [90] claims 1 cuts [48, 96, 144, 192, 218]
theorem geometry10_50 : PositiveResidual batch10Witnesses[50]! := local_geometry10_50
geometric_case local_geometry10_51 from batch10Witnesses 51 bits 112 axes [15] claims 1 cuts [48, 96, 144, 192, 213]
theorem geometry10_51 : PositiveResidual batch10Witnesses[51]! := local_geometry10_51
geometric_case local_geometry10_52 from batch10Witnesses 52 bits 63 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 261]
theorem geometry10_52 : PositiveResidual batch10Witnesses[52]! := local_geometry10_52
geometric_case local_geometry10_53 from batch10Witnesses 53 bits 71 axes [27] claims 1 cuts [32, 64, 96, 128, 160, 171]
theorem geometry10_53 : PositiveResidual batch10Witnesses[53]! := local_geometry10_53
geometric_case local_geometry10_54 from batch10Witnesses 54 bits 101 axes [80] claims 1 cuts [48, 96, 144, 192, 203]
theorem geometry10_54 : PositiveResidual batch10Witnesses[54]! := local_geometry10_54
geometric_case local_geometry10_55 from batch10Witnesses 55 bits 87 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 249]
theorem geometry10_55 : PositiveResidual batch10Witnesses[55]! := local_geometry10_55
geometric_case local_geometry10_57 from batch10Witnesses 57 bits 96 axes [82] claims 1 cuts [48, 96, 144, 192, 240, 241]
theorem geometry10_57 : PositiveResidual batch10Witnesses[57]! := local_geometry10_57
geometric_case local_geometry10_58 from batch10Witnesses 58 bits 94 axes [70] claims 1 cuts [48, 96, 144, 192, 194]
theorem geometry10_58 : PositiveResidual batch10Witnesses[58]! := local_geometry10_58
geometric_case local_geometry10_59 from batch10Witnesses 59 bits 78 axes [27] claims 1 cuts [48, 96, 144, 188]
theorem geometry10_59 : PositiveResidual batch10Witnesses[59]! := local_geometry10_59
geometric_case local_geometry10_60 from batch10Witnesses 60 bits 64 axes [25] claims 1 cuts [32, 64, 96, 128, 153]
theorem geometry10_60 : PositiveResidual batch10Witnesses[60]! := local_geometry10_60
geometric_case local_geometry10_61 from batch10Witnesses 61 bits 109 axes [57] claims 1 cuts [48, 96, 144, 192, 225]
theorem geometry10_61 : PositiveResidual batch10Witnesses[61]! := local_geometry10_61
geometric_case local_geometry10_62 from batch10Witnesses 62 bits 66 axes [80] claims 1 cuts [48, 96, 144, 181]
theorem geometry10_62 : PositiveResidual batch10Witnesses[62]! := local_geometry10_62

end FivePointMonotone.Solutions.Orders.B02.Complete
