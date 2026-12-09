import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry07_36 from batch07Witnesses 36 axes [89] claims 1
theorem geometry07_36 : PositiveResidual batch07Witnesses[36]! := local_geometry07_36
geometric_case_auto local_geometry07_37 from batch07Witnesses 37 axes [80] claims 1
theorem geometry07_37 : PositiveResidual batch07Witnesses[37]! := local_geometry07_37
geometric_case_auto local_geometry07_38 from batch07Witnesses 38 axes [87] claims 1
theorem geometry07_38 : PositiveResidual batch07Witnesses[38]! := local_geometry07_38
geometric_case_auto local_geometry07_39 from batch07Witnesses 39 axes [99] claims 1
theorem geometry07_39 : PositiveResidual batch07Witnesses[39]! := local_geometry07_39
geometric_case_auto local_geometry07_40 from batch07Witnesses 40 axes [80] claims 1
theorem geometry07_40 : PositiveResidual batch07Witnesses[40]! := local_geometry07_40
geometric_case_auto local_geometry07_41 from batch07Witnesses 41 axes [74] claims 1
theorem geometry07_41 : PositiveResidual batch07Witnesses[41]! := local_geometry07_41
geometric_case_auto local_geometry07_42 from batch07Witnesses 42 axes [91] claims 1
theorem geometry07_42 : PositiveResidual batch07Witnesses[42]! := local_geometry07_42
geometric_case_auto local_geometry07_43 from batch07Witnesses 43 axes [37] claims 1
theorem geometry07_43 : PositiveResidual batch07Witnesses[43]! := local_geometry07_43
geometric_case_auto local_geometry07_44 from batch07Witnesses 44 axes [90] claims 1
theorem geometry07_44 : PositiveResidual batch07Witnesses[44]! := local_geometry07_44
geometric_case_auto local_geometry07_45 from batch07Witnesses 45 axes [60] claims 1
theorem geometry07_45 : PositiveResidual batch07Witnesses[45]! := local_geometry07_45
geometric_case_auto local_geometry07_46 from batch07Witnesses 46 axes [90] claims 1
theorem geometry07_46 : PositiveResidual batch07Witnesses[46]! := local_geometry07_46
geometric_case_auto local_geometry07_47 from batch07Witnesses 47 axes [10] claims 1
theorem geometry07_47 : PositiveResidual batch07Witnesses[47]! := local_geometry07_47

end FivePointMonotone.Solutions.Orders.B02.Complete
