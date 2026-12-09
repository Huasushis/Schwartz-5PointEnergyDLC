import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry13_37 from batch13Witnesses 37 axes [100] claims 1
theorem geometry13_37 : PositiveResidual batch13Witnesses[37]! := local_geometry13_37
geometric_case_auto local_geometry13_38 from batch13Witnesses 38 axes [90] claims 1
theorem geometry13_38 : PositiveResidual batch13Witnesses[38]! := local_geometry13_38
geometric_case_auto local_geometry13_39 from batch13Witnesses 39 axes [90] claims 1
theorem geometry13_39 : PositiveResidual batch13Witnesses[39]! := local_geometry13_39
geometric_case_auto local_geometry13_40 from batch13Witnesses 40 axes [90] claims 1
theorem geometry13_40 : PositiveResidual batch13Witnesses[40]! := local_geometry13_40
geometric_case_auto local_geometry13_41 from batch13Witnesses 41 axes [99] claims 1
theorem geometry13_41 : PositiveResidual batch13Witnesses[41]! := local_geometry13_41
geometric_case_auto local_geometry13_42 from batch13Witnesses 42 axes [90] claims 1
theorem geometry13_42 : PositiveResidual batch13Witnesses[42]! := local_geometry13_42
geometric_case_auto local_geometry13_43 from batch13Witnesses 43 axes [69] claims 1
theorem geometry13_43 : PositiveResidual batch13Witnesses[43]! := local_geometry13_43
geometric_case_auto local_geometry13_44 from batch13Witnesses 44 axes [57] claims 1
theorem geometry13_44 : PositiveResidual batch13Witnesses[44]! := local_geometry13_44
geometric_case_auto local_geometry13_45 from batch13Witnesses 45 axes [80] claims 1
theorem geometry13_45 : PositiveResidual batch13Witnesses[45]! := local_geometry13_45
geometric_case_auto local_geometry13_46 from batch13Witnesses 46 axes [95] claims 1
theorem geometry13_46 : PositiveResidual batch13Witnesses[46]! := local_geometry13_46
geometric_case_auto local_geometry13_47 from batch13Witnesses 47 axes [87] claims 1
theorem geometry13_47 : PositiveResidual batch13Witnesses[47]! := local_geometry13_47
geometric_case_auto local_geometry13_48 from batch13Witnesses 48 axes [80] claims 1
theorem geometry13_48 : PositiveResidual batch13Witnesses[48]! := local_geometry13_48

end FivePointMonotone.Solutions.Orders.B02.Complete
