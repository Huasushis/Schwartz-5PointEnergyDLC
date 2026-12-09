import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry08_66 from batch08Witnesses 66 axes [38] claims 1
theorem geometry08_66 : PositiveResidual batch08Witnesses[66]! := local_geometry08_66
geometric_case_auto local_geometry08_67 from batch08Witnesses 67 axes [37] claims 1
theorem geometry08_67 : PositiveResidual batch08Witnesses[67]! := local_geometry08_67
geometric_case_auto local_geometry08_68 from batch08Witnesses 68 axes [44] claims 1
theorem geometry08_68 : PositiveResidual batch08Witnesses[68]! := local_geometry08_68
geometric_case_auto local_geometry08_69 from batch08Witnesses 69 axes [70] claims 1
theorem geometry08_69 : PositiveResidual batch08Witnesses[69]! := local_geometry08_69
geometric_case_auto local_geometry08_70 from batch08Witnesses 70 axes [24] claims 1
theorem geometry08_70 : PositiveResidual batch08Witnesses[70]! := local_geometry08_70
geometric_case_auto local_geometry08_71 from batch08Witnesses 71 axes [27] claims 1
theorem geometry08_71 : PositiveResidual batch08Witnesses[71]! := local_geometry08_71
geometric_case_auto local_geometry08_72 from batch08Witnesses 72 axes [24] claims 1
theorem geometry08_72 : PositiveResidual batch08Witnesses[72]! := local_geometry08_72
geometric_case_auto local_geometry08_73 from batch08Witnesses 73 axes [14] claims 1
theorem geometry08_73 : PositiveResidual batch08Witnesses[73]! := local_geometry08_73
geometric_case_auto local_geometry08_74 from batch08Witnesses 74 axes [34] claims 1
theorem geometry08_74 : PositiveResidual batch08Witnesses[74]! := local_geometry08_74
geometric_case_auto local_geometry08_75 from batch08Witnesses 75 axes [119] claims 1
theorem geometry08_75 : PositiveResidual batch08Witnesses[75]! := local_geometry08_75
geometric_case_auto local_geometry08_76 from batch08Witnesses 76 axes [50] claims 1
theorem geometry08_76 : PositiveResidual batch08Witnesses[76]! := local_geometry08_76
geometric_case_auto local_geometry08_78 from batch08Witnesses 78 axes [17] claims 1
theorem geometry08_78 : PositiveResidual batch08Witnesses[78]! := local_geometry08_78

end FivePointMonotone.Solutions.Orders.B02.Complete
