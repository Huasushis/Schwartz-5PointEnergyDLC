import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry02_38 from batch02Witnesses 38 axes [99] claims 1
theorem geometry02_38 : PositiveResidual batch02Witnesses[38]! := local_geometry02_38
geometric_case_auto local_geometry02_39 from batch02Witnesses 39 axes [90] claims 1
theorem geometry02_39 : PositiveResidual batch02Witnesses[39]! := local_geometry02_39
geometric_case_auto local_geometry02_40 from batch02Witnesses 40 axes [98] claims 1
theorem geometry02_40 : PositiveResidual batch02Witnesses[40]! := local_geometry02_40
geometric_case_auto local_geometry02_41 from batch02Witnesses 41 axes [90] claims 1
theorem geometry02_41 : PositiveResidual batch02Witnesses[41]! := local_geometry02_41
geometric_case_auto local_geometry02_42 from batch02Witnesses 42 axes [27] claims 1
theorem geometry02_42 : PositiveResidual batch02Witnesses[42]! := local_geometry02_42
geometric_case_auto local_geometry02_44 from batch02Witnesses 44 axes [51] claims 1
theorem geometry02_44 : PositiveResidual batch02Witnesses[44]! := local_geometry02_44
geometric_case_auto local_geometry02_47 from batch02Witnesses 47 axes [80] claims 1
theorem geometry02_47 : PositiveResidual batch02Witnesses[47]! := local_geometry02_47
geometric_case_auto local_geometry02_48 from batch02Witnesses 48 axes [92] claims 1
theorem geometry02_48 : PositiveResidual batch02Witnesses[48]! := local_geometry02_48
geometric_case_auto local_geometry02_49 from batch02Witnesses 49 axes [70] claims 1
theorem geometry02_49 : PositiveResidual batch02Witnesses[49]! := local_geometry02_49
geometric_case_auto local_geometry02_50 from batch02Witnesses 50 axes [17] claims 1
theorem geometry02_50 : PositiveResidual batch02Witnesses[50]! := local_geometry02_50
geometric_case_auto local_geometry02_51 from batch02Witnesses 51 axes [54] claims 1
theorem geometry02_51 : PositiveResidual batch02Witnesses[51]! := local_geometry02_51
geometric_case_auto local_geometry02_52 from batch02Witnesses 52 axes [27] claims 1
theorem geometry02_52 : PositiveResidual batch02Witnesses[52]! := local_geometry02_52

end FivePointMonotone.Solutions.Orders.B02.Complete
