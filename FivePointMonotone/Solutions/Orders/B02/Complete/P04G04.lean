import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry04_37 from batch04Witnesses 37 axes [109] claims 1
theorem geometry04_37 : PositiveResidual batch04Witnesses[37]! := local_geometry04_37
geometric_case_auto local_geometry04_38 from batch04Witnesses 38 axes [24] claims 1
theorem geometry04_38 : PositiveResidual batch04Witnesses[38]! := local_geometry04_38
geometric_case_auto local_geometry04_39 from batch04Witnesses 39 axes [100] claims 1
theorem geometry04_39 : PositiveResidual batch04Witnesses[39]! := local_geometry04_39
geometric_case_auto local_geometry04_40 from batch04Witnesses 40 axes [90] claims 1
theorem geometry04_40 : PositiveResidual batch04Witnesses[40]! := local_geometry04_40
geometric_case_auto local_geometry04_41 from batch04Witnesses 41 axes [93] claims 1
theorem geometry04_41 : PositiveResidual batch04Witnesses[41]! := local_geometry04_41
geometric_case_auto local_geometry04_42 from batch04Witnesses 42 axes [90] claims 1
theorem geometry04_42 : PositiveResidual batch04Witnesses[42]! := local_geometry04_42
geometric_case_auto local_geometry04_43 from batch04Witnesses 43 axes [77] claims 1
theorem geometry04_43 : PositiveResidual batch04Witnesses[43]! := local_geometry04_43
geometric_case_auto local_geometry04_44 from batch04Witnesses 44 axes [56] claims 1
theorem geometry04_44 : PositiveResidual batch04Witnesses[44]! := local_geometry04_44
geometric_case_auto local_geometry04_45 from batch04Witnesses 45 axes [92] claims 1
theorem geometry04_45 : PositiveResidual batch04Witnesses[45]! := local_geometry04_45
geometric_case_auto local_geometry04_46 from batch04Witnesses 46 axes [97] claims 1
theorem geometry04_46 : PositiveResidual batch04Witnesses[46]! := local_geometry04_46
geometric_case_auto local_geometry04_47 from batch04Witnesses 47 axes [90] claims 1
theorem geometry04_47 : PositiveResidual batch04Witnesses[47]! := local_geometry04_47
geometric_case_auto local_geometry04_48 from batch04Witnesses 48 axes [27] claims 1
theorem geometry04_48 : PositiveResidual batch04Witnesses[48]! := local_geometry04_48

end FivePointMonotone.Solutions.Orders.B02.Complete
