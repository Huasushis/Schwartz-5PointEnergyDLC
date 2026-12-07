import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry05_24 from batch05Witnesses 24 bits 119 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 350]
theorem geometry05_24 : PositiveResidual batch05Witnesses[24]! := local_geometry05_24
geometric_case local_geometry05_25 from batch05Witnesses 25 bits 101 axes [107] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 349]
theorem geometry05_25 : PositiveResidual batch05Witnesses[25]! := local_geometry05_25
geometric_case local_geometry05_26 from batch05Witnesses 26 bits 133 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 416]
theorem geometry05_26 : PositiveResidual batch05Witnesses[26]! := local_geometry05_26
geometric_case local_geometry05_27 from batch05Witnesses 27 bits 87 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 275]
theorem geometry05_27 : PositiveResidual batch05Witnesses[27]! := local_geometry05_27
geometric_case local_geometry05_28 from batch05Witnesses 28 bits 117 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 401]
theorem geometry05_28 : PositiveResidual batch05Witnesses[28]! := local_geometry05_28
geometric_case local_geometry05_29 from batch05Witnesses 29 bits 133 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 320]
theorem geometry05_29 : PositiveResidual batch05Witnesses[29]! := local_geometry05_29
geometric_case local_geometry05_30 from batch05Witnesses 30 bits 108 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 387]
theorem geometry05_30 : PositiveResidual batch05Witnesses[30]! := local_geometry05_30
geometric_case local_geometry05_31 from batch05Witnesses 31 bits 95 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 254]
theorem geometry05_31 : PositiveResidual batch05Witnesses[31]! := local_geometry05_31
geometric_case local_geometry05_32 from batch05Witnesses 32 bits 90 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 251]
theorem geometry05_32 : PositiveResidual batch05Witnesses[32]! := local_geometry05_32
geometric_case local_geometry05_33 from batch05Witnesses 33 bits 81 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 363]
theorem geometry05_33 : PositiveResidual batch05Witnesses[33]! := local_geometry05_33
geometric_case local_geometry05_34 from batch05Witnesses 34 bits 96 axes [44] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 241]
theorem geometry05_34 : PositiveResidual batch05Witnesses[34]! := local_geometry05_34
geometric_case local_geometry05_35 from batch05Witnesses 35 bits 84 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 356]
theorem geometry05_35 : PositiveResidual batch05Witnesses[35]! := local_geometry05_35

end FivePointMonotone.Solutions.Orders.B02.Complete
