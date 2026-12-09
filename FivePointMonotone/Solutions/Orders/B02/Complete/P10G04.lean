import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry10_37 from batch10Witnesses 37 axes [90] claims 1
theorem geometry10_37 : PositiveResidual batch10Witnesses[37]! := local_geometry10_37
geometric_case_auto local_geometry10_38 from batch10Witnesses 38 axes [27] claims 1
theorem geometry10_38 : PositiveResidual batch10Witnesses[38]! := local_geometry10_38
geometric_case_auto local_geometry10_39 from batch10Witnesses 39 axes [17] claims 1
theorem geometry10_39 : PositiveResidual batch10Witnesses[39]! := local_geometry10_39
geometric_case_auto local_geometry10_40 from batch10Witnesses 40 axes [100] claims 1
theorem geometry10_40 : PositiveResidual batch10Witnesses[40]! := local_geometry10_40
geometric_case_auto local_geometry10_41 from batch10Witnesses 41 axes [90] claims 1
theorem geometry10_41 : PositiveResidual batch10Witnesses[41]! := local_geometry10_41
geometric_case_auto local_geometry10_42 from batch10Witnesses 42 axes [110] claims 1
theorem geometry10_42 : PositiveResidual batch10Witnesses[42]! := local_geometry10_42
geometric_case_auto local_geometry10_43 from batch10Witnesses 43 axes [37] claims 1
theorem geometry10_43 : PositiveResidual batch10Witnesses[43]! := local_geometry10_43
geometric_case_auto local_geometry10_44 from batch10Witnesses 44 axes [80] claims 1
theorem geometry10_44 : PositiveResidual batch10Witnesses[44]! := local_geometry10_44
geometric_case_auto local_geometry10_45 from batch10Witnesses 45 axes [90] claims 1
theorem geometry10_45 : PositiveResidual batch10Witnesses[45]! := local_geometry10_45
geometric_case_auto local_geometry10_47 from batch10Witnesses 47 axes [97] claims 1
theorem geometry10_47 : PositiveResidual batch10Witnesses[47]! := local_geometry10_47
geometric_case_auto local_geometry10_48 from batch10Witnesses 48 axes [91] claims 1
theorem geometry10_48 : PositiveResidual batch10Witnesses[48]! := local_geometry10_48
geometric_case_auto local_geometry10_49 from batch10Witnesses 49 axes [80] claims 1
theorem geometry10_49 : PositiveResidual batch10Witnesses[49]! := local_geometry10_49

end FivePointMonotone.Solutions.Orders.B02.Complete
