import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry01_37 from batch01Witnesses 37 bits 83 axes [24] claims 1 cuts [32, 64, 96, 128, 160, 192, 223]
theorem geometry01_37 : PositiveResidual batch01Witnesses[37]! := local_geometry01_37
geometric_case local_geometry01_38 from batch01Witnesses 38 bits 71 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 331]
theorem geometry01_38 : PositiveResidual batch01Witnesses[38]! := local_geometry01_38
geometric_case local_geometry01_39 from batch01Witnesses 39 bits 76 axes [27] claims 1 cuts [32, 64, 96, 128, 160, 192, 216]
theorem geometry01_39 : PositiveResidual batch01Witnesses[39]! := local_geometry01_39
geometric_case local_geometry01_40 from batch01Witnesses 40 bits 108 axes [55] claims 1 cuts [48, 96, 144, 192, 240, 255]
theorem geometry01_40 : PositiveResidual batch01Witnesses[40]! := local_geometry01_40
geometric_case local_geometry01_41 from batch01Witnesses 41 bits 100 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 251]
theorem geometry01_41 : PositiveResidual batch01Witnesses[41]! := local_geometry01_41
geometric_case local_geometry01_42 from batch01Witnesses 42 bits 84 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 304]
theorem geometry01_42 : PositiveResidual batch01Witnesses[42]! := local_geometry01_42
geometric_case local_geometry01_43 from batch01Witnesses 43 bits 99 axes [89] claims 1 cuts [48, 96, 144, 192, 240, 243]
theorem geometry01_43 : PositiveResidual batch01Witnesses[43]! := local_geometry01_43
geometric_case local_geometry01_44 from batch01Witnesses 44 bits 80 axes [77] claims 1 cuts [48, 96, 144, 192, 238]
theorem geometry01_44 : PositiveResidual batch01Witnesses[44]! := local_geometry01_44
geometric_case local_geometry01_45 from batch01Witnesses 45 bits 56 axes [70] claims 1 cuts [32, 64, 96, 128, 160, 192, 194]
theorem geometry01_45 : PositiveResidual batch01Witnesses[45]! := local_geometry01_45
geometric_case local_geometry01_46 from batch01Witnesses 46 bits 104 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 282]
theorem geometry01_46 : PositiveResidual batch01Witnesses[46]! := local_geometry01_46
geometric_case local_geometry01_47 from batch01Witnesses 47 bits 87 axes [27] claims 1 cuts [48, 96, 144, 192, 225]
theorem geometry01_47 : PositiveResidual batch01Witnesses[47]! := local_geometry01_47
geometric_case local_geometry01_48 from batch01Witnesses 48 bits 59 axes [90] claims 1 cuts [32, 64, 96, 128, 160, 181]
theorem geometry01_48 : PositiveResidual batch01Witnesses[48]! := local_geometry01_48

end FivePointMonotone.Solutions.Orders.B02.Complete
