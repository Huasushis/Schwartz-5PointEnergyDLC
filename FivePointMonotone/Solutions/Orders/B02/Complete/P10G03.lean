import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry10_24 from batch10Witnesses 24 axes [101] claims 1
theorem geometry10_24 : PositiveResidual batch10Witnesses[24]! := local_geometry10_24
geometric_case_auto local_geometry10_25 from batch10Witnesses 25 axes [90] claims 1
theorem geometry10_25 : PositiveResidual batch10Witnesses[25]! := local_geometry10_25
geometric_case_auto local_geometry10_26 from batch10Witnesses 26 axes [100] claims 1
theorem geometry10_26 : PositiveResidual batch10Witnesses[26]! := local_geometry10_26
geometric_case_auto local_geometry10_27 from batch10Witnesses 27 axes [90] claims 1
theorem geometry10_27 : PositiveResidual batch10Witnesses[27]! := local_geometry10_27
geometric_case_auto local_geometry10_28 from batch10Witnesses 28 axes [90] claims 1
theorem geometry10_28 : PositiveResidual batch10Witnesses[28]! := local_geometry10_28
geometric_case_auto local_geometry10_29 from batch10Witnesses 29 axes [27] claims 1
theorem geometry10_29 : PositiveResidual batch10Witnesses[29]! := local_geometry10_29
geometric_case_auto local_geometry10_30 from batch10Witnesses 30 axes [90] claims 1
theorem geometry10_30 : PositiveResidual batch10Witnesses[30]! := local_geometry10_30
geometric_case_auto local_geometry10_31 from batch10Witnesses 31 axes [90] claims 1
theorem geometry10_31 : PositiveResidual batch10Witnesses[31]! := local_geometry10_31
geometric_case_auto local_geometry10_32 from batch10Witnesses 32 axes [95] claims 1
theorem geometry10_32 : PositiveResidual batch10Witnesses[32]! := local_geometry10_32
geometric_case_auto local_geometry10_34 from batch10Witnesses 34 axes [70] claims 1
theorem geometry10_34 : PositiveResidual batch10Witnesses[34]! := local_geometry10_34
geometric_case_auto local_geometry10_35 from batch10Witnesses 35 axes [90] claims 1
theorem geometry10_35 : PositiveResidual batch10Witnesses[35]! := local_geometry10_35
geometric_case_auto local_geometry10_36 from batch10Witnesses 36 axes [99] claims 1
theorem geometry10_36 : PositiveResidual batch10Witnesses[36]! := local_geometry10_36

end FivePointMonotone.Solutions.Orders.B02.Complete
