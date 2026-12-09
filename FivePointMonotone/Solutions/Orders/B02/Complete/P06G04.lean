import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry06_37 from batch06Witnesses 37 axes [90] claims 1
theorem geometry06_37 : PositiveResidual batch06Witnesses[37]! := local_geometry06_37
geometric_case_auto local_geometry06_38 from batch06Witnesses 38 axes [90] claims 1
theorem geometry06_38 : PositiveResidual batch06Witnesses[38]! := local_geometry06_38
geometric_case_auto local_geometry06_39 from batch06Witnesses 39 axes [27] claims 1
theorem geometry06_39 : PositiveResidual batch06Witnesses[39]! := local_geometry06_39
geometric_case_auto local_geometry06_41 from batch06Witnesses 41 axes [90] claims 1
theorem geometry06_41 : PositiveResidual batch06Witnesses[41]! := local_geometry06_41
geometric_case_auto local_geometry06_42 from batch06Witnesses 42 axes [80] claims 1
theorem geometry06_42 : PositiveResidual batch06Witnesses[42]! := local_geometry06_42
geometric_case_auto local_geometry06_43 from batch06Witnesses 43 axes [27] claims 1
theorem geometry06_43 : PositiveResidual batch06Witnesses[43]! := local_geometry06_43
geometric_case_auto local_geometry06_44 from batch06Witnesses 44 axes [90] claims 1
theorem geometry06_44 : PositiveResidual batch06Witnesses[44]! := local_geometry06_44
geometric_case_auto local_geometry06_45 from batch06Witnesses 45 axes [90] claims 1
theorem geometry06_45 : PositiveResidual batch06Witnesses[45]! := local_geometry06_45
geometric_case_auto local_geometry06_46 from batch06Witnesses 46 axes [24] claims 1
theorem geometry06_46 : PositiveResidual batch06Witnesses[46]! := local_geometry06_46
geometric_case_auto local_geometry06_47 from batch06Witnesses 47 axes [37] claims 1
theorem geometry06_47 : PositiveResidual batch06Witnesses[47]! := local_geometry06_47
geometric_case_auto local_geometry06_48 from batch06Witnesses 48 axes [20] claims 1
theorem geometry06_48 : PositiveResidual batch06Witnesses[48]! := local_geometry06_48
geometric_case_auto local_geometry06_49 from batch06Witnesses 49 axes [34] claims 1
theorem geometry06_49 : PositiveResidual batch06Witnesses[49]! := local_geometry06_49

end FivePointMonotone.Solutions.Orders.B02.Complete
