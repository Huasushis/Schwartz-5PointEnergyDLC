import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry14_78 from batch14Witnesses 78 bits 97 axes [70] claims 1 cuts [48, 96, 144, 192, 221]
theorem geometry14_78 : PositiveResidual batch14Witnesses[78]! := local_geometry14_78
geometric_case local_geometry14_79 from batch14Witnesses 79 bits 81 axes [57] claims 1 cuts [48, 96, 144, 170]
theorem geometry14_79 : PositiveResidual batch14Witnesses[79]! := local_geometry14_79
geometric_case local_geometry14_81 from batch14Witnesses 81 bits 100 axes [70] claims 1 cuts [48, 96, 144, 192, 207]
theorem geometry14_81 : PositiveResidual batch14Witnesses[81]! := local_geometry14_81
geometric_case local_geometry14_83 from batch14Witnesses 83 bits 56 axes [59] claims 1 cuts [48, 96, 144, 155]
theorem geometry14_83 : PositiveResidual batch14Witnesses[83]! := local_geometry14_83
geometric_case local_geometry14_84 from batch14Witnesses 84 bits 88 axes [34] claims 1 cuts [48, 96, 144, 154]
theorem geometry14_84 : PositiveResidual batch14Witnesses[84]! := local_geometry14_84
geometric_case local_geometry14_85 from batch14Witnesses 85 bits 64 axes [70] claims 1 cuts [48, 96, 144, 146]
theorem geometry14_85 : PositiveResidual batch14Witnesses[85]! := local_geometry14_85
geometric_case local_geometry14_86 from batch14Witnesses 86 bits 82 axes [34] claims 1 cuts [48, 96, 143]
theorem geometry14_86 : PositiveResidual batch14Witnesses[86]! := local_geometry14_86
geometric_case local_geometry14_90 from batch14Witnesses 90 bits 56 axes [90] claims 1 cuts [48, 96, 126]
theorem geometry14_90 : PositiveResidual batch14Witnesses[90]! := local_geometry14_90
geometric_case local_geometry14_92 from batch14Witnesses 92 bits 56 axes [44] claims 1 cuts [48, 96, 119]
theorem geometry14_92 : PositiveResidual batch14Witnesses[92]! := local_geometry14_92

end FivePointMonotone.Solutions.Orders.B02.Complete
