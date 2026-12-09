import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry09_64 from batch09Witnesses 64 axes [82] claims 1
theorem geometry09_64 : PositiveResidual batch09Witnesses[64]! := local_geometry09_64
geometric_case_auto local_geometry09_65 from batch09Witnesses 65 axes [21] claims 1
theorem geometry09_65 : PositiveResidual batch09Witnesses[65]! := local_geometry09_65
geometric_case_auto local_geometry09_66 from batch09Witnesses 66 axes [70] claims 1
theorem geometry09_66 : PositiveResidual batch09Witnesses[66]! := local_geometry09_66
geometric_case_auto local_geometry09_67 from batch09Witnesses 67 axes [80] claims 1
theorem geometry09_67 : PositiveResidual batch09Witnesses[67]! := local_geometry09_67
geometric_case_auto local_geometry09_68 from batch09Witnesses 68 axes [58] claims 1
theorem geometry09_68 : PositiveResidual batch09Witnesses[68]! := local_geometry09_68
geometric_case_auto local_geometry09_70 from batch09Witnesses 70 axes [57] claims 1
theorem geometry09_70 : PositiveResidual batch09Witnesses[70]! := local_geometry09_70
geometric_case_auto local_geometry09_73 from batch09Witnesses 73 axes [37] claims 1
theorem geometry09_73 : PositiveResidual batch09Witnesses[73]! := local_geometry09_73
geometric_case_auto local_geometry09_74 from batch09Witnesses 74 axes [74] claims 1
theorem geometry09_74 : PositiveResidual batch09Witnesses[74]! := local_geometry09_74
geometric_case_auto local_geometry09_75 from batch09Witnesses 75 axes [80] claims 1
theorem geometry09_75 : PositiveResidual batch09Witnesses[75]! := local_geometry09_75
geometric_case_auto local_geometry09_77 from batch09Witnesses 77 axes [24] claims 1
theorem geometry09_77 : PositiveResidual batch09Witnesses[77]! := local_geometry09_77
geometric_case_auto local_geometry09_79 from batch09Witnesses 79 axes [70] claims 1
theorem geometry09_79 : PositiveResidual batch09Witnesses[79]! := local_geometry09_79
geometric_case_auto local_geometry09_81 from batch09Witnesses 81 axes [54] claims 1
theorem geometry09_81 : PositiveResidual batch09Witnesses[81]! := local_geometry09_81

end FivePointMonotone.Solutions.Orders.B02.Complete
