import FivePointMonotone.Solutions.Orders.B02.ReplayParameters

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case_auto local_geometry14_36 from batch14Witnesses 36 axes [90] claims 1
theorem geometry14_36 : PositiveResidual batch14Witnesses[36]! := local_geometry14_36
geometric_case_auto local_geometry14_37 from batch14Witnesses 37 axes [90] claims 1
theorem geometry14_37 : PositiveResidual batch14Witnesses[37]! := local_geometry14_37
geometric_case_auto local_geometry14_38 from batch14Witnesses 38 axes [90] claims 1
theorem geometry14_38 : PositiveResidual batch14Witnesses[38]! := local_geometry14_38
geometric_case_auto local_geometry14_39 from batch14Witnesses 39 axes [90] claims 1
theorem geometry14_39 : PositiveResidual batch14Witnesses[39]! := local_geometry14_39
geometric_case_auto local_geometry14_40 from batch14Witnesses 40 axes [27] claims 1
theorem geometry14_40 : PositiveResidual batch14Witnesses[40]! := local_geometry14_40
geometric_case_auto local_geometry14_41 from batch14Witnesses 41 axes [87] claims 1
theorem geometry14_41 : PositiveResidual batch14Witnesses[41]! := local_geometry14_41
geometric_case_auto local_geometry14_43 from batch14Witnesses 43 axes [19] claims 1
theorem geometry14_43 : PositiveResidual batch14Witnesses[43]! := local_geometry14_43
geometric_case_auto local_geometry14_44 from batch14Witnesses 44 axes [24] claims 1
theorem geometry14_44 : PositiveResidual batch14Witnesses[44]! := local_geometry14_44
geometric_case_auto local_geometry14_45 from batch14Witnesses 45 axes [17] claims 1
theorem geometry14_45 : PositiveResidual batch14Witnesses[45]! := local_geometry14_45
geometric_case_auto local_geometry14_46 from batch14Witnesses 46 axes [90] claims 1
theorem geometry14_46 : PositiveResidual batch14Witnesses[46]! := local_geometry14_46
geometric_case_auto local_geometry14_47 from batch14Witnesses 47 axes [68] claims 1
theorem geometry14_47 : PositiveResidual batch14Witnesses[47]! := local_geometry14_47
geometric_case_auto local_geometry14_48 from batch14Witnesses 48 axes [47] claims 1
theorem geometry14_48 : PositiveResidual batch14Witnesses[48]! := local_geometry14_48

end FivePointMonotone.Solutions.Orders.B02.Complete
