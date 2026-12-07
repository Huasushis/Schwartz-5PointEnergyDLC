import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry12_48 from batch12Witnesses 48 bits 65 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 278]
theorem geometry12_48 : PositiveResidual batch12Witnesses[48]! := local_geometry12_48
geometric_case local_geometry12_49 from batch12Witnesses 49 bits 75 axes [27] claims 1 cuts [32, 64, 96, 128, 160, 181]
theorem geometry12_49 : PositiveResidual batch12Witnesses[49]! := local_geometry12_49
geometric_case local_geometry12_50 from batch12Witnesses 50 bits 57 axes [54] claims 1 cuts [32, 64, 96, 128, 160, 180]
theorem geometry12_50 : PositiveResidual batch12Witnesses[50]! := local_geometry12_50
geometric_case local_geometry12_52 from batch12Witnesses 52 bits 99 axes [90] claims 1 cuts [48, 96, 144, 192, 211]
theorem geometry12_52 : PositiveResidual batch12Witnesses[52]! := local_geometry12_52
geometric_case local_geometry12_53 from batch12Witnesses 53 bits 103 axes [58] claims 1 cuts [48, 96, 144, 192, 207]
theorem geometry12_53 : PositiveResidual batch12Witnesses[53]! := local_geometry12_53
geometric_case local_geometry12_54 from batch12Witnesses 54 bits 93 axes [27] claims 1 cuts [48, 96, 144, 192, 205]
theorem geometry12_54 : PositiveResidual batch12Witnesses[54]! := local_geometry12_54
geometric_case local_geometry12_55 from batch12Witnesses 55 bits 86 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 248]
theorem geometry12_55 : PositiveResidual batch12Witnesses[55]! := local_geometry12_55
geometric_case local_geometry12_56 from batch12Witnesses 56 bits 90 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 243]
theorem geometry12_56 : PositiveResidual batch12Witnesses[56]! := local_geometry12_56
geometric_case local_geometry12_58 from batch12Witnesses 58 bits 85 axes [80] claims 1 cuts [48, 96, 144, 192, 237]
theorem geometry12_58 : PositiveResidual batch12Witnesses[58]! := local_geometry12_58
geometric_case local_geometry12_60 from batch12Witnesses 60 bits 78 axes [89] claims 1 cuts [48, 96, 144, 192, 240, 288, 289]
theorem geometry12_60 : PositiveResidual batch12Witnesses[60]! := local_geometry12_60
geometric_case local_geometry12_61 from batch12Witnesses 61 bits 91 axes [80] claims 1 cuts [48, 96, 144, 192, 225]
theorem geometry12_61 : PositiveResidual batch12Witnesses[61]! := local_geometry12_61
geometric_case local_geometry12_62 from batch12Witnesses 62 bits 62 axes [70] claims 1 cuts [48, 96, 144, 181]
theorem geometry12_62 : PositiveResidual batch12Witnesses[62]! := local_geometry12_62

end FivePointMonotone.Solutions.Orders.B02.Complete
