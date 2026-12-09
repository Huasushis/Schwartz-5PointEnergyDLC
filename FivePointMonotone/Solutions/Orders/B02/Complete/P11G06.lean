import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry11_62 from batch11Witnesses 62 axes [37] claims 1
theorem geometry11_62 : PositiveResidual batch11Witnesses[62]! := local_geometry11_62
geometric_case_auto local_geometry11_63 from batch11Witnesses 63 axes [90] claims 1
theorem geometry11_63 : PositiveResidual batch11Witnesses[63]! := local_geometry11_63
geometric_case_auto local_geometry11_64 from batch11Witnesses 64 axes [80] claims 1
theorem geometry11_64 : PositiveResidual batch11Witnesses[64]! := local_geometry11_64
geometric_case_auto local_geometry11_65 from batch11Witnesses 65 axes [80] claims 1
theorem geometry11_65 : PositiveResidual batch11Witnesses[65]! := local_geometry11_65
geometric_case_auto local_geometry11_66 from batch11Witnesses 66 axes [60] claims 1
theorem geometry11_66 : PositiveResidual batch11Witnesses[66]! := local_geometry11_66
geometric_case_auto local_geometry11_67 from batch11Witnesses 67 axes [110] claims 1
theorem geometry11_67 : PositiveResidual batch11Witnesses[67]! := local_geometry11_67
geometric_case_auto local_geometry11_68 from batch11Witnesses 68 axes [27] claims 1
theorem geometry11_68 : PositiveResidual batch11Witnesses[68]! := local_geometry11_68
geometric_case_auto local_geometry11_69 from batch11Witnesses 69 axes [100] claims 1
theorem geometry11_69 : PositiveResidual batch11Witnesses[69]! := local_geometry11_69
geometric_case_auto local_geometry11_70 from batch11Witnesses 70 axes [47] claims 1
theorem geometry11_70 : PositiveResidual batch11Witnesses[70]! := local_geometry11_70
geometric_case_auto local_geometry11_71 from batch11Witnesses 71 axes [90] claims 1
theorem geometry11_71 : PositiveResidual batch11Witnesses[71]! := local_geometry11_71
geometric_case_auto local_geometry11_73 from batch11Witnesses 73 axes [60] claims 1
theorem geometry11_73 : PositiveResidual batch11Witnesses[73]! := local_geometry11_73
geometric_case_auto local_geometry11_74 from batch11Witnesses 74 axes [80] claims 1
theorem geometry11_74 : PositiveResidual batch11Witnesses[74]! := local_geometry11_74

end FivePointMonotone.Solutions.Orders.B02.Complete
