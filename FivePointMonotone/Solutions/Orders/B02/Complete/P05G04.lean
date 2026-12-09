import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry05_36 from batch05Witnesses 36 axes [17] claims 1
theorem geometry05_36 : PositiveResidual batch05Witnesses[36]! := local_geometry05_36
geometric_case_auto local_geometry05_37 from batch05Witnesses 37 axes [90] claims 1
theorem geometry05_37 : PositiveResidual batch05Witnesses[37]! := local_geometry05_37
geometric_case_auto local_geometry05_38 from batch05Witnesses 38 axes [80] claims 1
theorem geometry05_38 : PositiveResidual batch05Witnesses[38]! := local_geometry05_38
geometric_case_auto local_geometry05_39 from batch05Witnesses 39 axes [90] claims 1
theorem geometry05_39 : PositiveResidual batch05Witnesses[39]! := local_geometry05_39
geometric_case_auto local_geometry05_40 from batch05Witnesses 40 axes [57] claims 1
theorem geometry05_40 : PositiveResidual batch05Witnesses[40]! := local_geometry05_40
geometric_case_auto local_geometry05_41 from batch05Witnesses 41 axes [92] claims 1
theorem geometry05_41 : PositiveResidual batch05Witnesses[41]! := local_geometry05_41
geometric_case_auto local_geometry05_42 from batch05Witnesses 42 axes [31] claims 1
theorem geometry05_42 : PositiveResidual batch05Witnesses[42]! := local_geometry05_42
geometric_case_auto local_geometry05_43 from batch05Witnesses 43 axes [90] claims 1
theorem geometry05_43 : PositiveResidual batch05Witnesses[43]! := local_geometry05_43
geometric_case_auto local_geometry05_44 from batch05Witnesses 44 axes [90] claims 1
theorem geometry05_44 : PositiveResidual batch05Witnesses[44]! := local_geometry05_44
geometric_case_auto local_geometry05_45 from batch05Witnesses 45 axes [80] claims 1
theorem geometry05_45 : PositiveResidual batch05Witnesses[45]! := local_geometry05_45
geometric_case_auto local_geometry05_46 from batch05Witnesses 46 axes [80] claims 1
theorem geometry05_46 : PositiveResidual batch05Witnesses[46]! := local_geometry05_46
geometric_case_auto local_geometry05_47 from batch05Witnesses 47 axes [90] claims 1
theorem geometry05_47 : PositiveResidual batch05Witnesses[47]! := local_geometry05_47

end FivePointMonotone.Solutions.Orders.B02.Complete
