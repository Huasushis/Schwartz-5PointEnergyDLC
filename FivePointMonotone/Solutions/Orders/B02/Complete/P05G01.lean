import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry05_0 from batch05Witnesses 0 axes [0] claims 551
theorem geometry05_0 : PositiveResidual batch05Witnesses[0]! := local_geometry05_0
geometric_case_auto local_geometry05_1 from batch05Witnesses 1 axes [110] claims 1
theorem geometry05_1 : PositiveResidual batch05Witnesses[1]! := local_geometry05_1
geometric_case_auto local_geometry05_2 from batch05Witnesses 2 axes [120] claims 12
theorem geometry05_2 : PositiveResidual batch05Witnesses[2]! := local_geometry05_2
geometric_case_auto local_geometry05_3 from batch05Witnesses 3 axes [110] claims 1
theorem geometry05_3 : PositiveResidual batch05Witnesses[3]! := local_geometry05_3
geometric_case_auto local_geometry05_4 from batch05Witnesses 4 axes [110] claims 1
theorem geometry05_4 : PositiveResidual batch05Witnesses[4]! := local_geometry05_4
geometric_case_auto local_geometry05_5 from batch05Witnesses 5 axes [110] claims 1
theorem geometry05_5 : PositiveResidual batch05Witnesses[5]! := local_geometry05_5
geometric_case_auto local_geometry05_6 from batch05Witnesses 6 axes [118] claims 1
theorem geometry05_6 : PositiveResidual batch05Witnesses[6]! := local_geometry05_6
geometric_case_auto local_geometry05_7 from batch05Witnesses 7 axes [110] claims 1
theorem geometry05_7 : PositiveResidual batch05Witnesses[7]! := local_geometry05_7
geometric_case_auto local_geometry05_8 from batch05Witnesses 8 axes [100] claims 1
theorem geometry05_8 : PositiveResidual batch05Witnesses[8]! := local_geometry05_8
geometric_case_auto local_geometry05_9 from batch05Witnesses 9 axes [101] claims 1
theorem geometry05_9 : PositiveResidual batch05Witnesses[9]! := local_geometry05_9
geometric_case_auto local_geometry05_10 from batch05Witnesses 10 axes [100] claims 1
theorem geometry05_10 : PositiveResidual batch05Witnesses[10]! := local_geometry05_10
geometric_case_auto local_geometry05_11 from batch05Witnesses 11 axes [110] claims 1
theorem geometry05_11 : PositiveResidual batch05Witnesses[11]! := local_geometry05_11

end FivePointMonotone.Solutions.Orders.B02.Complete
