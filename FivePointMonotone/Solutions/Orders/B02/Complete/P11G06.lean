import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry11_62 from batch11Witnesses 62 bits 76 axes [37] claims 1 cuts [48, 96, 144, 180]
theorem geometry11_62 : PositiveResidual batch11Witnesses[62]! := local_geometry11_62
geometric_case local_geometry11_63 from batch11Witnesses 63 bits 71 axes [90] claims 1 cuts [48, 96, 144, 179]
theorem geometry11_63 : PositiveResidual batch11Witnesses[63]! := local_geometry11_63
geometric_case local_geometry11_64 from batch11Witnesses 64 bits 67 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 274]
theorem geometry11_64 : PositiveResidual batch11Witnesses[64]! := local_geometry11_64
geometric_case local_geometry11_65 from batch11Witnesses 65 bits 97 axes [80] claims 1 cuts [48, 96, 144, 192, 216]
theorem geometry11_65 : PositiveResidual batch11Witnesses[65]! := local_geometry11_65
geometric_case local_geometry11_66 from batch11Witnesses 66 bits 93 axes [60] claims 1 cuts [48, 96, 144, 192, 209]
theorem geometry11_66 : PositiveResidual batch11Witnesses[66]! := local_geometry11_66
geometric_case local_geometry11_67 from batch11Witnesses 67 bits 56 axes [110] claims 1 cuts [48, 96, 144, 169]
theorem geometry11_67 : PositiveResidual batch11Witnesses[67]! := local_geometry11_67
geometric_case local_geometry11_68 from batch11Witnesses 68 bits 63 axes [27] claims 1 cuts [48, 96, 144, 166]
theorem geometry11_68 : PositiveResidual batch11Witnesses[68]! := local_geometry11_68
geometric_case local_geometry11_69 from batch11Witnesses 69 bits 56 axes [100] claims 1 cuts [48, 96, 144, 163]
theorem geometry11_69 : PositiveResidual batch11Witnesses[69]! := local_geometry11_69
geometric_case local_geometry11_70 from batch11Witnesses 70 bits 100 axes [47] claims 1 cuts [48, 96, 144, 192, 199]
theorem geometry11_70 : PositiveResidual batch11Witnesses[70]! := local_geometry11_70
geometric_case local_geometry11_71 from batch11Witnesses 71 bits 57 axes [90] claims 1 cuts [48, 96, 144, 159]
theorem geometry11_71 : PositiveResidual batch11Witnesses[71]! := local_geometry11_71
geometric_case local_geometry11_73 from batch11Witnesses 73 bits 76 axes [60] claims 1 cuts [48, 96, 144, 153]
theorem geometry11_73 : PositiveResidual batch11Witnesses[73]! := local_geometry11_73
geometric_case local_geometry11_74 from batch11Witnesses 74 bits 75 axes [80] claims 1 cuts [48, 96, 144, 187]
theorem geometry11_74 : PositiveResidual batch11Witnesses[74]! := local_geometry11_74

end FivePointMonotone.Solutions.Orders.B02.Complete
