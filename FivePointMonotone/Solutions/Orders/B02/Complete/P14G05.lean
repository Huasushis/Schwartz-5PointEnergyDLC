import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry14_49 from batch14Witnesses 49 axes [9] claims 1
theorem geometry14_49 : PositiveResidual batch14Witnesses[49]! := local_geometry14_49
geometric_case_auto local_geometry14_50 from batch14Witnesses 50 axes [90] claims 1
theorem geometry14_50 : PositiveResidual batch14Witnesses[50]! := local_geometry14_50
geometric_case_auto local_geometry14_51 from batch14Witnesses 51 axes [24] claims 1
theorem geometry14_51 : PositiveResidual batch14Witnesses[51]! := local_geometry14_51
geometric_case_auto local_geometry14_52 from batch14Witnesses 52 axes [19] claims 1
theorem geometry14_52 : PositiveResidual batch14Witnesses[52]! := local_geometry14_52
geometric_case_auto local_geometry14_53 from batch14Witnesses 53 axes [27] claims 1
theorem geometry14_53 : PositiveResidual batch14Witnesses[53]! := local_geometry14_53
geometric_case_auto local_geometry14_54 from batch14Witnesses 54 axes [70] claims 1
theorem geometry14_54 : PositiveResidual batch14Witnesses[54]! := local_geometry14_54
geometric_case_auto local_geometry14_55 from batch14Witnesses 55 axes [49] claims 1
theorem geometry14_55 : PositiveResidual batch14Witnesses[55]! := local_geometry14_55
geometric_case_auto local_geometry14_56 from batch14Witnesses 56 axes [80] claims 1
theorem geometry14_56 : PositiveResidual batch14Witnesses[56]! := local_geometry14_56
geometric_case_auto local_geometry14_57 from batch14Witnesses 57 axes [40] claims 1
theorem geometry14_57 : PositiveResidual batch14Witnesses[57]! := local_geometry14_57
geometric_case_auto local_geometry14_59 from batch14Witnesses 59 axes [24] claims 1
theorem geometry14_59 : PositiveResidual batch14Witnesses[59]! := local_geometry14_59
geometric_case_auto local_geometry14_61 from batch14Witnesses 61 axes [83] claims 1
theorem geometry14_61 : PositiveResidual batch14Witnesses[61]! := local_geometry14_61
geometric_case_auto local_geometry14_62 from batch14Witnesses 62 axes [64] claims 1
theorem geometry14_62 : PositiveResidual batch14Witnesses[62]! := local_geometry14_62

end FivePointMonotone.Solutions.Orders.B02.Complete
