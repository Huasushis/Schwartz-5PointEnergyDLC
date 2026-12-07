import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry12_0 from batch12Witnesses 0 bits 126 axes [90] claims 40 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 336, 360, 384, 391]
theorem geometry12_0 : PositiveResidual batch12Witnesses[0]! := local_geometry12_0
geometric_case local_geometry12_1 from batch12Witnesses 1 bits 201 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 460]
theorem geometry12_1 : PositiveResidual batch12Witnesses[1]! := local_geometry12_1
geometric_case local_geometry12_2 from batch12Witnesses 2 bits 111 axes [110] claims 16 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 334]
theorem geometry12_2 : PositiveResidual batch12Witnesses[2]! := local_geometry12_2
geometric_case local_geometry12_3 from batch12Witnesses 3 bits 117 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 512, 544, 576, 580]
theorem geometry12_3 : PositiveResidual batch12Witnesses[3]! := local_geometry12_3
geometric_case local_geometry12_4 from batch12Witnesses 4 bits 135 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 512, 515]
theorem geometry12_4 : PositiveResidual batch12Witnesses[4]! := local_geometry12_4
geometric_case local_geometry12_5 from batch12Witnesses 5 bits 134 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 497]
theorem geometry12_5 : PositiveResidual batch12Witnesses[5]! := local_geometry12_5
geometric_case local_geometry12_6 from batch12Witnesses 6 bits 123 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 482]
theorem geometry12_6 : PositiveResidual batch12Witnesses[6]! := local_geometry12_6
geometric_case local_geometry12_7 from batch12Witnesses 7 bits 112 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 458]
theorem geometry12_7 : PositiveResidual batch12Witnesses[7]! := local_geometry12_7
geometric_case local_geometry12_8 from batch12Witnesses 8 bits 103 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 443]
theorem geometry12_8 : PositiveResidual batch12Witnesses[8]! := local_geometry12_8
geometric_case local_geometry12_9 from batch12Witnesses 9 bits 82 axes [120] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 422]
theorem geometry12_9 : PositiveResidual batch12Witnesses[9]! := local_geometry12_9
geometric_case local_geometry12_10 from batch12Witnesses 10 bits 169 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 480, 491]
theorem geometry12_10 : PositiveResidual batch12Witnesses[10]! := local_geometry12_10
geometric_case local_geometry12_11 from batch12Witnesses 11 bits 106 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 476]
theorem geometry12_11 : PositiveResidual batch12Witnesses[11]! := local_geometry12_11

end FivePointMonotone.Solutions.Orders.B02.Complete
