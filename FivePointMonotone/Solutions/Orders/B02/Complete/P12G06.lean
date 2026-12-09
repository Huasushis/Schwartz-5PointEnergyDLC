import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry12_63 from batch12Witnesses 63 axes [58] claims 1
theorem geometry12_63 : PositiveResidual batch12Witnesses[63]! := local_geometry12_63
geometric_case_auto local_geometry12_64 from batch12Witnesses 64 axes [90] claims 1
theorem geometry12_64 : PositiveResidual batch12Witnesses[64]! := local_geometry12_64
geometric_case_auto local_geometry12_65 from batch12Witnesses 65 axes [9] claims 1
theorem geometry12_65 : PositiveResidual batch12Witnesses[65]! := local_geometry12_65
geometric_case_auto local_geometry12_66 from batch12Witnesses 66 axes [60] claims 1
theorem geometry12_66 : PositiveResidual batch12Witnesses[66]! := local_geometry12_66
geometric_case_auto local_geometry12_67 from batch12Witnesses 67 axes [64] claims 1
theorem geometry12_67 : PositiveResidual batch12Witnesses[67]! := local_geometry12_67
geometric_case_auto local_geometry12_69 from batch12Witnesses 69 axes [71] claims 1
theorem geometry12_69 : PositiveResidual batch12Witnesses[69]! := local_geometry12_69
geometric_case_auto local_geometry12_70 from batch12Witnesses 70 axes [34] claims 1
theorem geometry12_70 : PositiveResidual batch12Witnesses[70]! := local_geometry12_70
geometric_case_auto local_geometry12_71 from batch12Witnesses 71 axes [45] claims 1
theorem geometry12_71 : PositiveResidual batch12Witnesses[71]! := local_geometry12_71
geometric_case_auto local_geometry12_72 from batch12Witnesses 72 axes [17] claims 1
theorem geometry12_72 : PositiveResidual batch12Witnesses[72]! := local_geometry12_72
geometric_case_auto local_geometry12_73 from batch12Witnesses 73 axes [9] claims 1
theorem geometry12_73 : PositiveResidual batch12Witnesses[73]! := local_geometry12_73
geometric_case_auto local_geometry12_75 from batch12Witnesses 75 axes [70] claims 1
theorem geometry12_75 : PositiveResidual batch12Witnesses[75]! := local_geometry12_75
geometric_case_auto local_geometry12_76 from batch12Witnesses 76 axes [59] claims 1
theorem geometry12_76 : PositiveResidual batch12Witnesses[76]! := local_geometry12_76

end FivePointMonotone.Solutions.Orders.B02.Complete
