import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry07_0 from batch07Witnesses 0 bits 101 axes [24] claims 106 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 336, 348]
theorem geometry07_0 : PositiveResidual batch07Witnesses[0]! := local_geometry07_0
geometric_case local_geometry07_1 from batch07Witnesses 1 bits 256 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 512, 533]
theorem geometry07_1 : PositiveResidual batch07Witnesses[1]! := local_geometry07_1
geometric_case local_geometry07_2 from batch07Witnesses 2 bits 111 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 458]
theorem geometry07_2 : PositiveResidual batch07Witnesses[2]! := local_geometry07_2
geometric_case local_geometry07_3 from batch07Witnesses 3 bits 139 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 512, 544, 571]
theorem geometry07_3 : PositiveResidual batch07Witnesses[3]! := local_geometry07_3
geometric_case local_geometry07_4 from batch07Witnesses 4 bits 148 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 507]
theorem geometry07_4 : PositiveResidual batch07Witnesses[4]! := local_geometry07_4
geometric_case local_geometry07_5 from batch07Witnesses 5 bits 143 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 488]
theorem geometry07_5 : PositiveResidual batch07Witnesses[5]! := local_geometry07_5
geometric_case local_geometry07_6 from batch07Witnesses 6 bits 140 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 471]
theorem geometry07_6 : PositiveResidual batch07Witnesses[6]! := local_geometry07_6
geometric_case local_geometry07_7 from batch07Witnesses 7 bits 167 axes [108] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 450]
theorem geometry07_7 : PositiveResidual batch07Witnesses[7]! := local_geometry07_7
geometric_case local_geometry07_8 from batch07Witnesses 8 bits 156 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 480, 527]
theorem geometry07_8 : PositiveResidual batch07Witnesses[8]! := local_geometry07_8
geometric_case local_geometry07_9 from batch07Witnesses 9 bits 121 axes [118] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 415]
theorem geometry07_9 : PositiveResidual batch07Witnesses[9]! := local_geometry07_9
geometric_case local_geometry07_10 from batch07Witnesses 10 bits 150 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 480, 483]
theorem geometry07_10 : PositiveResidual batch07Witnesses[10]! := local_geometry07_10
geometric_case local_geometry07_11 from batch07Witnesses 11 bits 134 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 473]
theorem geometry07_11 : PositiveResidual batch07Witnesses[11]! := local_geometry07_11

end FivePointMonotone.Solutions.Orders.B02.Complete
