import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry10_81 from batch10Witnesses 81 axes [60] claims 1
theorem geometry10_81 : PositiveResidual batch10Witnesses[81]! := local_geometry10_81
geometric_case_auto local_geometry10_82 from batch10Witnesses 82 axes [70] claims 1
theorem geometry10_82 : PositiveResidual batch10Witnesses[82]! := local_geometry10_82
geometric_case_auto local_geometry10_84 from batch10Witnesses 84 axes [82] claims 1
theorem geometry10_84 : PositiveResidual batch10Witnesses[84]! := local_geometry10_84
geometric_case_auto local_geometry10_85 from batch10Witnesses 85 axes [27] claims 1
theorem geometry10_85 : PositiveResidual batch10Witnesses[85]! := local_geometry10_85
geometric_case_auto local_geometry10_86 from batch10Witnesses 86 axes [72] claims 1
theorem geometry10_86 : PositiveResidual batch10Witnesses[86]! := local_geometry10_86
geometric_case_auto local_geometry10_88 from batch10Witnesses 88 axes [70] claims 1
theorem geometry10_88 : PositiveResidual batch10Witnesses[88]! := local_geometry10_88
geometric_case_auto local_geometry10_89 from batch10Witnesses 89 axes [70] claims 1
theorem geometry10_89 : PositiveResidual batch10Witnesses[89]! := local_geometry10_89

end FivePointMonotone.Solutions.Orders.B02.Complete
