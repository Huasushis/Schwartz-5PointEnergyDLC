import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry08_36 from batch08Witnesses 36 bits 108 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 344]
theorem geometry08_36 : PositiveResidual batch08Witnesses[36]! := local_geometry08_36
geometric_case local_geometry08_39 from batch08Witnesses 39 bits 106 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 332]
theorem geometry08_39 : PositiveResidual batch08Witnesses[39]! := local_geometry08_39
geometric_case local_geometry08_40 from batch08Witnesses 40 bits 107 axes [92] claims 1 cuts [48, 96, 144, 192, 240, 259]
theorem geometry08_40 : PositiveResidual batch08Witnesses[40]! := local_geometry08_40
geometric_case local_geometry08_41 from batch08Witnesses 41 bits 80 axes [27] claims 1 cuts [32, 64, 96, 128, 160, 192, 214]
theorem geometry08_41 : PositiveResidual batch08Witnesses[41]! := local_geometry08_41
geometric_case local_geometry08_42 from batch08Witnesses 42 bits 94 axes [78] claims 1 cuts [48, 96, 144, 192, 240, 249]
theorem geometry08_42 : PositiveResidual batch08Witnesses[42]! := local_geometry08_42
geometric_case local_geometry08_43 from batch08Witnesses 43 bits 91 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 303]
theorem geometry08_43 : PositiveResidual batch08Witnesses[43]! := local_geometry08_43
geometric_case local_geometry08_44 from batch08Witnesses 44 bits 91 axes [41] claims 1 cuts [32, 64, 96, 128, 160, 192, 201]
theorem geometry08_44 : PositiveResidual batch08Witnesses[44]! := local_geometry08_44
geometric_case local_geometry08_45 from batch08Witnesses 45 bits 96 axes [70] claims 1 cuts [48, 96, 144, 192, 238]
theorem geometry08_45 : PositiveResidual batch08Witnesses[45]! := local_geometry08_45
geometric_case local_geometry08_46 from batch08Witnesses 46 bits 99 axes [90] claims 1 cuts [48, 96, 144, 192, 237]
theorem geometry08_46 : PositiveResidual batch08Witnesses[46]! := local_geometry08_46
geometric_case local_geometry08_47 from batch08Witnesses 47 bits 84 axes [97] claims 1 cuts [48, 96, 144, 192, 240, 281]
theorem geometry08_47 : PositiveResidual batch08Witnesses[47]! := local_geometry08_47
geometric_case local_geometry08_48 from batch08Witnesses 48 bits 71 axes [37] claims 1 cuts [32, 64, 96, 128, 160, 184]
theorem geometry08_48 : PositiveResidual batch08Witnesses[48]! := local_geometry08_48
geometric_case local_geometry08_49 from batch08Witnesses 49 bits 107 axes [71] claims 1 cuts [48, 96, 144, 192, 221]
theorem geometry08_49 : PositiveResidual batch08Witnesses[49]! := local_geometry08_49

end FivePointMonotone.Solutions.Orders.B02.Complete
