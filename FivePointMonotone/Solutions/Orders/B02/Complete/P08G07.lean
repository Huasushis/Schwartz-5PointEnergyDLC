import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry08_80 from batch08Witnesses 80 axes [45] claims 1
theorem geometry08_80 : PositiveResidual batch08Witnesses[80]! := local_geometry08_80
geometric_case_auto local_geometry08_81 from batch08Witnesses 81 axes [24] claims 1
theorem geometry08_81 : PositiveResidual batch08Witnesses[81]! := local_geometry08_81
geometric_case_auto local_geometry08_82 from batch08Witnesses 82 axes [54] claims 1
theorem geometry08_82 : PositiveResidual batch08Witnesses[82]! := local_geometry08_82
geometric_case_auto local_geometry08_83 from batch08Witnesses 83 axes [37] claims 1
theorem geometry08_83 : PositiveResidual batch08Witnesses[83]! := local_geometry08_83
geometric_case_auto local_geometry08_84 from batch08Witnesses 84 axes [20] claims 1
theorem geometry08_84 : PositiveResidual batch08Witnesses[84]! := local_geometry08_84
geometric_case_auto local_geometry08_88 from batch08Witnesses 88 axes [71] claims 1
theorem geometry08_88 : PositiveResidual batch08Witnesses[88]! := local_geometry08_88

end FivePointMonotone.Solutions.Orders.B02.Complete
