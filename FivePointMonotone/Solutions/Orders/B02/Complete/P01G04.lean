import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry01_37 from batch01Witnesses 37 axes [24] claims 1
theorem geometry01_37 : PositiveResidual batch01Witnesses[37]! := local_geometry01_37
geometric_case_auto local_geometry01_38 from batch01Witnesses 38 axes [90] claims 1
theorem geometry01_38 : PositiveResidual batch01Witnesses[38]! := local_geometry01_38
geometric_case_auto local_geometry01_39 from batch01Witnesses 39 axes [27] claims 1
theorem geometry01_39 : PositiveResidual batch01Witnesses[39]! := local_geometry01_39
geometric_case_auto local_geometry01_40 from batch01Witnesses 40 axes [55] claims 1
theorem geometry01_40 : PositiveResidual batch01Witnesses[40]! := local_geometry01_40
geometric_case_auto local_geometry01_41 from batch01Witnesses 41 axes [90] claims 1
theorem geometry01_41 : PositiveResidual batch01Witnesses[41]! := local_geometry01_41
geometric_case_auto local_geometry01_42 from batch01Witnesses 42 axes [90] claims 1
theorem geometry01_42 : PositiveResidual batch01Witnesses[42]! := local_geometry01_42
geometric_case_auto local_geometry01_43 from batch01Witnesses 43 axes [89] claims 1
theorem geometry01_43 : PositiveResidual batch01Witnesses[43]! := local_geometry01_43
geometric_case_auto local_geometry01_44 from batch01Witnesses 44 axes [77] claims 1
theorem geometry01_44 : PositiveResidual batch01Witnesses[44]! := local_geometry01_44
geometric_case_auto local_geometry01_45 from batch01Witnesses 45 axes [70] claims 1
theorem geometry01_45 : PositiveResidual batch01Witnesses[45]! := local_geometry01_45
geometric_case_auto local_geometry01_46 from batch01Witnesses 46 axes [80] claims 1
theorem geometry01_46 : PositiveResidual batch01Witnesses[46]! := local_geometry01_46
geometric_case_auto local_geometry01_47 from batch01Witnesses 47 axes [27] claims 1
theorem geometry01_47 : PositiveResidual batch01Witnesses[47]! := local_geometry01_47
geometric_case_auto local_geometry01_48 from batch01Witnesses 48 axes [90] claims 1
theorem geometry01_48 : PositiveResidual batch01Witnesses[48]! := local_geometry01_48

end FivePointMonotone.Solutions.Orders.B02.Complete
