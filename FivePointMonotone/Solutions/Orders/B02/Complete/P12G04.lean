import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry12_36 from batch12Witnesses 36 bits 100 axes [80] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 230]
theorem geometry12_36 : PositiveResidual batch12Witnesses[36]! := local_geometry12_36
geometric_case local_geometry12_37 from batch12Witnesses 37 bits 103 axes [91] claims 1 cuts [48, 96, 144, 192, 240, 276]
theorem geometry12_37 : PositiveResidual batch12Witnesses[37]! := local_geometry12_37
geometric_case local_geometry12_38 from batch12Witnesses 38 bits 61 axes [107] claims 1 cuts [48, 96, 144, 192, 240, 271]
theorem geometry12_38 : PositiveResidual batch12Witnesses[38]! := local_geometry12_38
geometric_case local_geometry12_39 from batch12Witnesses 39 bits 82 axes [67] claims 1 cuts [32, 64, 96, 128, 160, 192, 221]
theorem geometry12_39 : PositiveResidual batch12Witnesses[39]! := local_geometry12_39
geometric_case local_geometry12_40 from batch12Witnesses 40 bits 103 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 260]
theorem geometry12_40 : PositiveResidual batch12Witnesses[40]! := local_geometry12_40
geometric_case local_geometry12_41 from batch12Witnesses 41 bits 97 axes [99] claims 1 cuts [48, 96, 144, 192, 240, 288, 319]
theorem geometry12_41 : PositiveResidual batch12Witnesses[41]! := local_geometry12_41
geometric_case local_geometry12_42 from batch12Witnesses 42 bits 97 axes [88] claims 1 cuts [48, 96, 144, 192, 240, 249]
theorem geometry12_42 : PositiveResidual batch12Witnesses[42]! := local_geometry12_42
geometric_case local_geometry12_43 from batch12Witnesses 43 bits 109 axes [54] claims 1 cuts [48, 96, 144, 192, 240, 246]
theorem geometry12_43 : PositiveResidual batch12Witnesses[43]! := local_geometry12_43
geometric_case local_geometry12_44 from batch12Witnesses 44 bits 79 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 243]
theorem geometry12_44 : PositiveResidual batch12Witnesses[44]! := local_geometry12_44
geometric_case local_geometry12_45 from batch12Witnesses 45 bits 92 axes [100] claims 1 cuts [48, 96, 144, 192, 238]
theorem geometry12_45 : PositiveResidual batch12Witnesses[45]! := local_geometry12_45
geometric_case local_geometry12_46 from batch12Witnesses 46 bits 105 axes [90] claims 1 cuts [48, 96, 144, 192, 235]
theorem geometry12_46 : PositiveResidual batch12Witnesses[46]! := local_geometry12_46
geometric_case local_geometry12_47 from batch12Witnesses 47 bits 102 axes [79] claims 1 cuts [48, 96, 144, 192, 228]
theorem geometry12_47 : PositiveResidual batch12Witnesses[47]! := local_geometry12_47

end FivePointMonotone.Solutions.Orders.B02.Complete
