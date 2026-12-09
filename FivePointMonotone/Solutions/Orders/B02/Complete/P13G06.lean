import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry13_62 from batch13Witnesses 62 axes [63] claims 1
theorem geometry13_62 : PositiveResidual batch13Witnesses[62]! := local_geometry13_62
geometric_case_auto local_geometry13_64 from batch13Witnesses 64 axes [57] claims 1
theorem geometry13_64 : PositiveResidual batch13Witnesses[64]! := local_geometry13_64
geometric_case_auto local_geometry13_67 from batch13Witnesses 67 axes [100] claims 1
theorem geometry13_67 : PositiveResidual batch13Witnesses[67]! := local_geometry13_67
geometric_case_auto local_geometry13_68 from batch13Witnesses 68 axes [60] claims 1
theorem geometry13_68 : PositiveResidual batch13Witnesses[68]! := local_geometry13_68
geometric_case_auto local_geometry13_70 from batch13Witnesses 70 axes [57] claims 1
theorem geometry13_70 : PositiveResidual batch13Witnesses[70]! := local_geometry13_70
geometric_case_auto local_geometry13_71 from batch13Witnesses 71 axes [70] claims 1
theorem geometry13_71 : PositiveResidual batch13Witnesses[71]! := local_geometry13_71
geometric_case_auto local_geometry13_72 from batch13Witnesses 72 axes [70] claims 1
theorem geometry13_72 : PositiveResidual batch13Witnesses[72]! := local_geometry13_72
geometric_case_auto local_geometry13_73 from batch13Witnesses 73 axes [77] claims 1
theorem geometry13_73 : PositiveResidual batch13Witnesses[73]! := local_geometry13_73
geometric_case_auto local_geometry13_75 from batch13Witnesses 75 axes [25] claims 1
theorem geometry13_75 : PositiveResidual batch13Witnesses[75]! := local_geometry13_75
geometric_case_auto local_geometry13_76 from batch13Witnesses 76 axes [24] claims 1
theorem geometry13_76 : PositiveResidual batch13Witnesses[76]! := local_geometry13_76
geometric_case_auto local_geometry13_77 from batch13Witnesses 77 axes [84] claims 1
theorem geometry13_77 : PositiveResidual batch13Witnesses[77]! := local_geometry13_77
geometric_case_auto local_geometry13_78 from batch13Witnesses 78 axes [100] claims 1
theorem geometry13_78 : PositiveResidual batch13Witnesses[78]! := local_geometry13_78

end FivePointMonotone.Solutions.Orders.B02.Complete
