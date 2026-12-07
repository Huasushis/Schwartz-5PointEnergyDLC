import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry05_36 from batch05Witnesses 36 bits 95 axes [17] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 229]
theorem geometry05_36 : PositiveResidual batch05Witnesses[36]! := local_geometry05_36
geometric_case local_geometry05_37 from batch05Witnesses 37 bits 104 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 275]
theorem geometry05_37 : PositiveResidual batch05Witnesses[37]! := local_geometry05_37
geometric_case local_geometry05_38 from batch05Witnesses 38 bits 137 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 335]
theorem geometry05_38 : PositiveResidual batch05Witnesses[38]! := local_geometry05_38
geometric_case local_geometry05_39 from batch05Witnesses 39 bits 110 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 266]
theorem geometry05_39 : PositiveResidual batch05Witnesses[39]! := local_geometry05_39
geometric_case local_geometry05_40 from batch05Witnesses 40 bits 87 axes [57] claims 1 cuts [32, 64, 96, 128, 160, 192, 217]
theorem geometry05_40 : PositiveResidual batch05Witnesses[40]! := local_geometry05_40
geometric_case local_geometry05_41 from batch05Witnesses 41 bits 106 axes [92] claims 1 cuts [48, 96, 144, 192, 240, 255]
theorem geometry05_41 : PositiveResidual batch05Witnesses[41]! := local_geometry05_41
geometric_case local_geometry05_42 from batch05Witnesses 42 bits 94 axes [31] claims 1 cuts [32, 64, 96, 128, 160, 192, 207]
theorem geometry05_42 : PositiveResidual batch05Witnesses[42]! := local_geometry05_42
geometric_case local_geometry05_43 from batch05Witnesses 43 bits 90 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 247]
theorem geometry05_43 : PositiveResidual batch05Witnesses[43]! := local_geometry05_43
geometric_case local_geometry05_44 from batch05Witnesses 44 bits 104 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 242]
theorem geometry05_44 : PositiveResidual batch05Witnesses[44]! := local_geometry05_44
geometric_case local_geometry05_45 from batch05Witnesses 45 bits 72 axes [80] claims 1 cuts [32, 64, 96, 128, 160, 192, 198]
theorem geometry05_45 : PositiveResidual batch05Witnesses[45]! := local_geometry05_45
geometric_case local_geometry05_46 from batch05Witnesses 46 bits 116 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 287]
theorem geometry05_46 : PositiveResidual batch05Witnesses[46]! := local_geometry05_46
geometric_case local_geometry05_47 from batch05Witnesses 47 bits 63 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 284]
theorem geometry05_47 : PositiveResidual batch05Witnesses[47]! := local_geometry05_47

end FivePointMonotone.Solutions.Orders.B02.Complete
