import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry04_64 from batch04Witnesses 64 axes [44] claims 1
theorem geometry04_64 : PositiveResidual batch04Witnesses[64]! := local_geometry04_64
geometric_case_auto local_geometry04_65 from batch04Witnesses 65 axes [24] claims 1
theorem geometry04_65 : PositiveResidual batch04Witnesses[65]! := local_geometry04_65
geometric_case_auto local_geometry04_66 from batch04Witnesses 66 axes [35] claims 1
theorem geometry04_66 : PositiveResidual batch04Witnesses[66]! := local_geometry04_66
geometric_case_auto local_geometry04_67 from batch04Witnesses 67 axes [11] claims 1
theorem geometry04_67 : PositiveResidual batch04Witnesses[67]! := local_geometry04_67
geometric_case_auto local_geometry04_68 from batch04Witnesses 68 axes [70] claims 1
theorem geometry04_68 : PositiveResidual batch04Witnesses[68]! := local_geometry04_68
geometric_case_auto local_geometry04_69 from batch04Witnesses 69 axes [20] claims 1
theorem geometry04_69 : PositiveResidual batch04Witnesses[69]! := local_geometry04_69
geometric_case_auto local_geometry04_70 from batch04Witnesses 70 axes [37] claims 1
theorem geometry04_70 : PositiveResidual batch04Witnesses[70]! := local_geometry04_70
geometric_case_auto local_geometry04_71 from batch04Witnesses 71 axes [80] claims 1
theorem geometry04_71 : PositiveResidual batch04Witnesses[71]! := local_geometry04_71
geometric_case_auto local_geometry04_73 from batch04Witnesses 73 axes [70] claims 1
theorem geometry04_73 : PositiveResidual batch04Witnesses[73]! := local_geometry04_73
geometric_case_auto local_geometry04_74 from batch04Witnesses 74 axes [70] claims 1
theorem geometry04_74 : PositiveResidual batch04Witnesses[74]! := local_geometry04_74
geometric_case_auto local_geometry04_75 from batch04Witnesses 75 axes [20] claims 1
theorem geometry04_75 : PositiveResidual batch04Witnesses[75]! := local_geometry04_75
geometric_case_auto local_geometry04_76 from batch04Witnesses 76 axes [70] claims 1
theorem geometry04_76 : PositiveResidual batch04Witnesses[76]! := local_geometry04_76

end FivePointMonotone.Solutions.Orders.B02.Complete
