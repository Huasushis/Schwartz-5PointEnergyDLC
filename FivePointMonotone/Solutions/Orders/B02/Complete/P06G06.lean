import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry06_63 from batch06Witnesses 63 axes [80] claims 1
theorem geometry06_63 : PositiveResidual batch06Witnesses[63]! := local_geometry06_63
geometric_case_auto local_geometry06_64 from batch06Witnesses 64 axes [67] claims 1
theorem geometry06_64 : PositiveResidual batch06Witnesses[64]! := local_geometry06_64
geometric_case_auto local_geometry06_65 from batch06Witnesses 65 axes [100] claims 1
theorem geometry06_65 : PositiveResidual batch06Witnesses[65]! := local_geometry06_65
geometric_case_auto local_geometry06_66 from batch06Witnesses 66 axes [27] claims 1
theorem geometry06_66 : PositiveResidual batch06Witnesses[66]! := local_geometry06_66
geometric_case_auto local_geometry06_67 from batch06Witnesses 67 axes [25] claims 1
theorem geometry06_67 : PositiveResidual batch06Witnesses[67]! := local_geometry06_67
geometric_case_auto local_geometry06_68 from batch06Witnesses 68 axes [60] claims 1
theorem geometry06_68 : PositiveResidual batch06Witnesses[68]! := local_geometry06_68
geometric_case_auto local_geometry06_69 from batch06Witnesses 69 axes [110] claims 1
theorem geometry06_69 : PositiveResidual batch06Witnesses[69]! := local_geometry06_69
geometric_case_auto local_geometry06_70 from batch06Witnesses 70 axes [70] claims 1
theorem geometry06_70 : PositiveResidual batch06Witnesses[70]! := local_geometry06_70
geometric_case_auto local_geometry06_71 from batch06Witnesses 71 axes [17] claims 1
theorem geometry06_71 : PositiveResidual batch06Witnesses[71]! := local_geometry06_71
geometric_case_auto local_geometry06_72 from batch06Witnesses 72 axes [110] claims 1
theorem geometry06_72 : PositiveResidual batch06Witnesses[72]! := local_geometry06_72
geometric_case_auto local_geometry06_73 from batch06Witnesses 73 axes [27] claims 1
theorem geometry06_73 : PositiveResidual batch06Witnesses[73]! := local_geometry06_73
geometric_case_auto local_geometry06_74 from batch06Witnesses 74 axes [34] claims 1
theorem geometry06_74 : PositiveResidual batch06Witnesses[74]! := local_geometry06_74

end FivePointMonotone.Solutions.Orders.B02.Complete
