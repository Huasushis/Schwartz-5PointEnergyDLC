import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry05_61 from batch05Witnesses 61 axes [25] claims 1
theorem geometry05_61 : PositiveResidual batch05Witnesses[61]! := local_geometry05_61
geometric_case_auto local_geometry05_62 from batch05Witnesses 62 axes [53] claims 1
theorem geometry05_62 : PositiveResidual batch05Witnesses[62]! := local_geometry05_62
geometric_case_auto local_geometry05_63 from batch05Witnesses 63 axes [17] claims 1
theorem geometry05_63 : PositiveResidual batch05Witnesses[63]! := local_geometry05_63
geometric_case_auto local_geometry05_64 from batch05Witnesses 64 axes [66] claims 1
theorem geometry05_64 : PositiveResidual batch05Witnesses[64]! := local_geometry05_64
geometric_case_auto local_geometry05_65 from batch05Witnesses 65 axes [80] claims 1
theorem geometry05_65 : PositiveResidual batch05Witnesses[65]! := local_geometry05_65
geometric_case_auto local_geometry05_66 from batch05Witnesses 66 axes [27] claims 1
theorem geometry05_66 : PositiveResidual batch05Witnesses[66]! := local_geometry05_66
geometric_case_auto local_geometry05_68 from batch05Witnesses 68 axes [43] claims 1
theorem geometry05_68 : PositiveResidual batch05Witnesses[68]! := local_geometry05_68
geometric_case_auto local_geometry05_69 from batch05Witnesses 69 axes [24] claims 1
theorem geometry05_69 : PositiveResidual batch05Witnesses[69]! := local_geometry05_69
geometric_case_auto local_geometry05_70 from batch05Witnesses 70 axes [65] claims 1
theorem geometry05_70 : PositiveResidual batch05Witnesses[70]! := local_geometry05_70
geometric_case_auto local_geometry05_71 from batch05Witnesses 71 axes [74] claims 1
theorem geometry05_71 : PositiveResidual batch05Witnesses[71]! := local_geometry05_71
geometric_case_auto local_geometry05_72 from batch05Witnesses 72 axes [17] claims 1
theorem geometry05_72 : PositiveResidual batch05Witnesses[72]! := local_geometry05_72
geometric_case_auto local_geometry05_73 from batch05Witnesses 73 axes [25] claims 1
theorem geometry05_73 : PositiveResidual batch05Witnesses[73]! := local_geometry05_73

end FivePointMonotone.Solutions.Orders.B02.Complete
