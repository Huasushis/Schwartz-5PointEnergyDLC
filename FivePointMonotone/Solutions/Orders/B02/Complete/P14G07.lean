import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry14_78 from batch14Witnesses 78 axes [70] claims 1
theorem geometry14_78 : PositiveResidual batch14Witnesses[78]! := local_geometry14_78
geometric_case_auto local_geometry14_79 from batch14Witnesses 79 axes [57] claims 1
theorem geometry14_79 : PositiveResidual batch14Witnesses[79]! := local_geometry14_79
geometric_case_auto local_geometry14_81 from batch14Witnesses 81 axes [70] claims 1
theorem geometry14_81 : PositiveResidual batch14Witnesses[81]! := local_geometry14_81
geometric_case_auto local_geometry14_83 from batch14Witnesses 83 axes [59] claims 1
theorem geometry14_83 : PositiveResidual batch14Witnesses[83]! := local_geometry14_83
geometric_case_auto local_geometry14_84 from batch14Witnesses 84 axes [34] claims 1
theorem geometry14_84 : PositiveResidual batch14Witnesses[84]! := local_geometry14_84
geometric_case_auto local_geometry14_85 from batch14Witnesses 85 axes [70] claims 1
theorem geometry14_85 : PositiveResidual batch14Witnesses[85]! := local_geometry14_85
geometric_case_auto local_geometry14_86 from batch14Witnesses 86 axes [34] claims 1
theorem geometry14_86 : PositiveResidual batch14Witnesses[86]! := local_geometry14_86
geometric_case_auto local_geometry14_90 from batch14Witnesses 90 axes [90] claims 1
theorem geometry14_90 : PositiveResidual batch14Witnesses[90]! := local_geometry14_90
geometric_case_auto local_geometry14_92 from batch14Witnesses 92 axes [44] claims 1
theorem geometry14_92 : PositiveResidual batch14Witnesses[92]! := local_geometry14_92

end FivePointMonotone.Solutions.Orders.B02.Complete
