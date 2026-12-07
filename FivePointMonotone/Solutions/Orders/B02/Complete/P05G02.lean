import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry05_12 from batch05Witnesses 12 bits 103 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 459]
theorem geometry05_12 : PositiveResidual batch05Witnesses[12]! := local_geometry05_12
geometric_case local_geometry05_13 from batch05Witnesses 13 bits 90 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 370]
theorem geometry05_13 : PositiveResidual batch05Witnesses[13]! := local_geometry05_13
geometric_case local_geometry05_14 from batch05Witnesses 14 bits 146 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 443]
theorem geometry05_14 : PositiveResidual batch05Witnesses[14]! := local_geometry05_14
geometric_case local_geometry05_15 from batch05Witnesses 15 bits 131 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 436]
theorem geometry05_15 : PositiveResidual batch05Witnesses[15]! := local_geometry05_15
geometric_case local_geometry05_16 from batch05Witnesses 16 bits 109 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 431]
theorem geometry05_16 : PositiveResidual batch05Witnesses[16]! := local_geometry05_16
geometric_case local_geometry05_17 from batch05Witnesses 17 bits 121 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 420]
theorem geometry05_17 : PositiveResidual batch05Witnesses[17]! := local_geometry05_17
geometric_case local_geometry05_18 from batch05Witnesses 18 bits 83 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 413]
theorem geometry05_18 : PositiveResidual batch05Witnesses[18]! := local_geometry05_18
geometric_case local_geometry05_19 from batch05Witnesses 19 bits 119 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 404]
theorem geometry05_19 : PositiveResidual batch05Witnesses[19]! := local_geometry05_19
geometric_case local_geometry05_20 from batch05Witnesses 20 bits 108 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 396]
theorem geometry05_20 : PositiveResidual batch05Witnesses[20]! := local_geometry05_20
geometric_case local_geometry05_21 from batch05Witnesses 21 bits 107 axes [109] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384]
theorem geometry05_21 : PositiveResidual batch05Witnesses[21]! := local_geometry05_21
geometric_case local_geometry05_22 from batch05Witnesses 22 bits 89 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 376]
theorem geometry05_22 : PositiveResidual batch05Witnesses[22]! := local_geometry05_22
geometric_case local_geometry05_23 from batch05Witnesses 23 bits 113 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 448]
theorem geometry05_23 : PositiveResidual batch05Witnesses[23]! := local_geometry05_23

end FivePointMonotone.Solutions.Orders.B02.Complete
