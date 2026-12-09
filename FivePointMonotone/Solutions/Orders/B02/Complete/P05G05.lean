import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry05_48 from batch05Witnesses 48 axes [87] claims 1
theorem geometry05_48 : PositiveResidual batch05Witnesses[48]! := local_geometry05_48
geometric_case_auto local_geometry05_49 from batch05Witnesses 49 axes [80] claims 1
theorem geometry05_49 : PositiveResidual batch05Witnesses[49]! := local_geometry05_49
geometric_case_auto local_geometry05_50 from batch05Witnesses 50 axes [60] claims 1
theorem geometry05_50 : PositiveResidual batch05Witnesses[50]! := local_geometry05_50
geometric_case_auto local_geometry05_51 from batch05Witnesses 51 axes [50] claims 1
theorem geometry05_51 : PositiveResidual batch05Witnesses[51]! := local_geometry05_51
geometric_case_auto local_geometry05_52 from batch05Witnesses 52 axes [19] claims 1
theorem geometry05_52 : PositiveResidual batch05Witnesses[52]! := local_geometry05_52
geometric_case_auto local_geometry05_53 from batch05Witnesses 53 axes [60] claims 1
theorem geometry05_53 : PositiveResidual batch05Witnesses[53]! := local_geometry05_53
geometric_case_auto local_geometry05_55 from batch05Witnesses 55 axes [90] claims 1
theorem geometry05_55 : PositiveResidual batch05Witnesses[55]! := local_geometry05_55
geometric_case_auto local_geometry05_56 from batch05Witnesses 56 axes [67] claims 1
theorem geometry05_56 : PositiveResidual batch05Witnesses[56]! := local_geometry05_56
geometric_case_auto local_geometry05_57 from batch05Witnesses 57 axes [80] claims 1
theorem geometry05_57 : PositiveResidual batch05Witnesses[57]! := local_geometry05_57
geometric_case_auto local_geometry05_58 from batch05Witnesses 58 axes [90] claims 1
theorem geometry05_58 : PositiveResidual batch05Witnesses[58]! := local_geometry05_58
geometric_case_auto local_geometry05_59 from batch05Witnesses 59 axes [17] claims 1
theorem geometry05_59 : PositiveResidual batch05Witnesses[59]! := local_geometry05_59
geometric_case_auto local_geometry05_60 from batch05Witnesses 60 axes [80] claims 1
theorem geometry05_60 : PositiveResidual batch05Witnesses[60]! := local_geometry05_60

end FivePointMonotone.Solutions.Orders.B02.Complete
