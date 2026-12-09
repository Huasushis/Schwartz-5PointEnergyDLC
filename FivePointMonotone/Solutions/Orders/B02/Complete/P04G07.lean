import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry04_77 from batch04Witnesses 77 axes [27] claims 1
theorem geometry04_77 : PositiveResidual batch04Witnesses[77]! := local_geometry04_77
geometric_case_auto local_geometry04_79 from batch04Witnesses 79 axes [60] claims 1
theorem geometry04_79 : PositiveResidual batch04Witnesses[79]! := local_geometry04_79
geometric_case_auto local_geometry04_80 from batch04Witnesses 80 axes [47] claims 1
theorem geometry04_80 : PositiveResidual batch04Witnesses[80]! := local_geometry04_80
geometric_case_auto local_geometry04_81 from batch04Witnesses 81 axes [70] claims 1
theorem geometry04_81 : PositiveResidual batch04Witnesses[81]! := local_geometry04_81
geometric_case_auto local_geometry04_82 from batch04Witnesses 82 axes [70] claims 1
theorem geometry04_82 : PositiveResidual batch04Witnesses[82]! := local_geometry04_82
geometric_case_auto local_geometry04_83 from batch04Witnesses 83 axes [43] claims 1
theorem geometry04_83 : PositiveResidual batch04Witnesses[83]! := local_geometry04_83
geometric_case_auto local_geometry04_84 from batch04Witnesses 84 axes [17] claims 1
theorem geometry04_84 : PositiveResidual batch04Witnesses[84]! := local_geometry04_84
geometric_case_auto local_geometry04_89 from batch04Witnesses 89 axes [62] claims 1
theorem geometry04_89 : PositiveResidual batch04Witnesses[89]! := local_geometry04_89
geometric_case_auto local_geometry04_94 from batch04Witnesses 94 axes [60] claims 1
theorem geometry04_94 : PositiveResidual batch04Witnesses[94]! := local_geometry04_94
geometric_case_auto local_geometry04_95 from batch04Witnesses 95 axes [19] claims 1
theorem geometry04_95 : PositiveResidual batch04Witnesses[95]! := local_geometry04_95

end FivePointMonotone.Solutions.Orders.B02.Complete
