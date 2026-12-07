import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry14_36 from batch14Witnesses 36 bits 100 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 348]
theorem geometry14_36 : PositiveResidual batch14Witnesses[36]! := local_geometry14_36
geometric_case local_geometry14_37 from batch14Witnesses 37 bits 89 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 275]
theorem geometry14_37 : PositiveResidual batch14Witnesses[37]! := local_geometry14_37
geometric_case local_geometry14_38 from batch14Witnesses 38 bits 95 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 272]
theorem geometry14_38 : PositiveResidual batch14Witnesses[38]! := local_geometry14_38
geometric_case local_geometry14_39 from batch14Witnesses 39 bits 90 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 328]
theorem geometry14_39 : PositiveResidual batch14Witnesses[39]! := local_geometry14_39
geometric_case local_geometry14_40 from batch14Witnesses 40 bits 82 axes [27] claims 1 cuts [32, 64, 96, 128, 160, 192, 216]
theorem geometry14_40 : PositiveResidual batch14Witnesses[40]! := local_geometry14_40
geometric_case local_geometry14_41 from batch14Witnesses 41 bits 108 axes [87] claims 1 cuts [48, 96, 144, 192, 240, 257]
theorem geometry14_41 : PositiveResidual batch14Witnesses[41]! := local_geometry14_41
geometric_case local_geometry14_43 from batch14Witnesses 43 bits 82 axes [19] claims 1 cuts [32, 64, 96, 128, 160, 192, 202]
theorem geometry14_43 : PositiveResidual batch14Witnesses[43]! := local_geometry14_43
geometric_case local_geometry14_44 from batch14Witnesses 44 bits 98 axes [24] claims 1 cuts [48, 96, 144, 192, 240, 244]
theorem geometry14_44 : PositiveResidual batch14Witnesses[44]! := local_geometry14_44
geometric_case local_geometry14_45 from batch14Witnesses 45 bits 95 axes [17] claims 1 cuts [48, 96, 144, 192, 238]
theorem geometry14_45 : PositiveResidual batch14Witnesses[45]! := local_geometry14_45
geometric_case local_geometry14_46 from batch14Witnesses 46 bits 101 axes [90] claims 1 cuts [48, 96, 144, 192, 236]
theorem geometry14_46 : PositiveResidual batch14Witnesses[46]! := local_geometry14_46
geometric_case local_geometry14_47 from batch14Witnesses 47 bits 108 axes [68] claims 1 cuts [48, 96, 144, 192, 228]
theorem geometry14_47 : PositiveResidual batch14Witnesses[47]! := local_geometry14_47
geometric_case local_geometry14_48 from batch14Witnesses 48 bits 108 axes [47] claims 1 cuts [48, 96, 144, 192, 223]
theorem geometry14_48 : PositiveResidual batch14Witnesses[48]! := local_geometry14_48

end FivePointMonotone.Solutions.Orders.B02.Complete
