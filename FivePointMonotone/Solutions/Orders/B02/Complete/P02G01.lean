import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry02_0 from batch02Witnesses 0 bits 138 axes [900, 74] claims 192 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 336, 360, 384, 408, 432, 456, 468]
theorem geometry02_0 : PositiveResidual batch02Witnesses[0]! := local_geometry02_0
geometric_case local_geometry02_1 from batch02Witnesses 1 bits 203 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 510]
theorem geometry02_1 : PositiveResidual batch02Witnesses[1]! := local_geometry02_1
geometric_case local_geometry02_2 from batch02Witnesses 2 bits 76 axes [20] claims 44 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 265]
theorem geometry02_2 : PositiveResidual batch02Witnesses[2]! := local_geometry02_2
geometric_case local_geometry02_3 from batch02Witnesses 3 bits 126 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 512, 533]
theorem geometry02_3 : PositiveResidual batch02Witnesses[3]! := local_geometry02_3
geometric_case local_geometry02_4 from batch02Witnesses 4 bits 125 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 503]
theorem geometry02_4 : PositiveResidual batch02Witnesses[4]! := local_geometry02_4
geometric_case local_geometry02_5 from batch02Witnesses 5 bits 146 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 484]
theorem geometry02_5 : PositiveResidual batch02Witnesses[5]! := local_geometry02_5
geometric_case local_geometry02_6 from batch02Witnesses 6 bits 131 axes [117] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 454]
theorem geometry02_6 : PositiveResidual batch02Witnesses[6]! := local_geometry02_6
geometric_case local_geometry02_7 from batch02Witnesses 7 bits 82 axes [119] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 446]
theorem geometry02_7 : PositiveResidual batch02Witnesses[7]! := local_geometry02_7
geometric_case local_geometry02_8 from batch02Witnesses 8 bits 62 axes [130] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 420]
theorem geometry02_8 : PositiveResidual batch02Witnesses[8]! := local_geometry02_8
geometric_case local_geometry02_9 from batch02Witnesses 9 bits 159 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 480, 493]
theorem geometry02_9 : PositiveResidual batch02Witnesses[9]! := local_geometry02_9
geometric_case local_geometry02_11 from batch02Witnesses 11 bits 140 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 467]
theorem geometry02_11 : PositiveResidual batch02Witnesses[11]! := local_geometry02_11
geometric_case local_geometry02_12 from batch02Witnesses 12 bits 120 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 452]
theorem geometry02_12 : PositiveResidual batch02Witnesses[12]! := local_geometry02_12

end FivePointMonotone.Solutions.Orders.B02.Complete
