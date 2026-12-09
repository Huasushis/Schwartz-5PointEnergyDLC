import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry10_50 from batch10Witnesses 50 axes [90] claims 1
theorem geometry10_50 : PositiveResidual batch10Witnesses[50]! := local_geometry10_50
geometric_case_auto local_geometry10_51 from batch10Witnesses 51 axes [15] claims 1
theorem geometry10_51 : PositiveResidual batch10Witnesses[51]! := local_geometry10_51
geometric_case_auto local_geometry10_52 from batch10Witnesses 52 axes [90] claims 1
theorem geometry10_52 : PositiveResidual batch10Witnesses[52]! := local_geometry10_52
geometric_case_auto local_geometry10_53 from batch10Witnesses 53 axes [27] claims 1
theorem geometry10_53 : PositiveResidual batch10Witnesses[53]! := local_geometry10_53
geometric_case_auto local_geometry10_54 from batch10Witnesses 54 axes [80] claims 1
theorem geometry10_54 : PositiveResidual batch10Witnesses[54]! := local_geometry10_54
geometric_case_auto local_geometry10_55 from batch10Witnesses 55 axes [80] claims 1
theorem geometry10_55 : PositiveResidual batch10Witnesses[55]! := local_geometry10_55
geometric_case_auto local_geometry10_57 from batch10Witnesses 57 axes [82] claims 1
theorem geometry10_57 : PositiveResidual batch10Witnesses[57]! := local_geometry10_57
geometric_case_auto local_geometry10_58 from batch10Witnesses 58 axes [70] claims 1
theorem geometry10_58 : PositiveResidual batch10Witnesses[58]! := local_geometry10_58
geometric_case_auto local_geometry10_59 from batch10Witnesses 59 axes [27] claims 1
theorem geometry10_59 : PositiveResidual batch10Witnesses[59]! := local_geometry10_59
geometric_case_auto local_geometry10_60 from batch10Witnesses 60 axes [25] claims 1
theorem geometry10_60 : PositiveResidual batch10Witnesses[60]! := local_geometry10_60
geometric_case_auto local_geometry10_61 from batch10Witnesses 61 axes [57] claims 1
theorem geometry10_61 : PositiveResidual batch10Witnesses[61]! := local_geometry10_61
geometric_case_auto local_geometry10_62 from batch10Witnesses 62 axes [80] claims 1
theorem geometry10_62 : PositiveResidual batch10Witnesses[62]! := local_geometry10_62

end FivePointMonotone.Solutions.Orders.B02.Complete
