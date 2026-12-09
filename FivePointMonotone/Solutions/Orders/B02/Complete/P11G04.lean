import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry11_37 from batch11Witnesses 37 axes [90] claims 1
theorem geometry11_37 : PositiveResidual batch11Witnesses[37]! := local_geometry11_37
geometric_case_auto local_geometry11_38 from batch11Witnesses 38 axes [49] claims 1
theorem geometry11_38 : PositiveResidual batch11Witnesses[38]! := local_geometry11_38
geometric_case_auto local_geometry11_39 from batch11Witnesses 39 axes [80] claims 1
theorem geometry11_39 : PositiveResidual batch11Witnesses[39]! := local_geometry11_39
geometric_case_auto local_geometry11_40 from batch11Witnesses 40 axes [90] claims 1
theorem geometry11_40 : PositiveResidual batch11Witnesses[40]! := local_geometry11_40
geometric_case_auto local_geometry11_41 from batch11Witnesses 41 axes [90] claims 1
theorem geometry11_41 : PositiveResidual batch11Witnesses[41]! := local_geometry11_41
geometric_case_auto local_geometry11_42 from batch11Witnesses 42 axes [80] claims 1
theorem geometry11_42 : PositiveResidual batch11Witnesses[42]! := local_geometry11_42
geometric_case_auto local_geometry11_43 from batch11Witnesses 43 axes [27] claims 1
theorem geometry11_43 : PositiveResidual batch11Witnesses[43]! := local_geometry11_43
geometric_case_auto local_geometry11_44 from batch11Witnesses 44 axes [90] claims 1
theorem geometry11_44 : PositiveResidual batch11Witnesses[44]! := local_geometry11_44
geometric_case_auto local_geometry11_45 from batch11Witnesses 45 axes [90] claims 1
theorem geometry11_45 : PositiveResidual batch11Witnesses[45]! := local_geometry11_45
geometric_case_auto local_geometry11_46 from batch11Witnesses 46 axes [70] claims 1
theorem geometry11_46 : PositiveResidual batch11Witnesses[46]! := local_geometry11_46
geometric_case_auto local_geometry11_47 from batch11Witnesses 47 axes [60] claims 1
theorem geometry11_47 : PositiveResidual batch11Witnesses[47]! := local_geometry11_47
geometric_case_auto local_geometry11_48 from batch11Witnesses 48 axes [31] claims 1
theorem geometry11_48 : PositiveResidual batch11Witnesses[48]! := local_geometry11_48

end FivePointMonotone.Solutions.Orders.B02.Complete
