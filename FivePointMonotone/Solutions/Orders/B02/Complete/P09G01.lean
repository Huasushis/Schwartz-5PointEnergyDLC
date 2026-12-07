import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry09_0 from batch09Witnesses 0 bits 130 axes [930] claims 402 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 336, 360, 384, 408, 430]
theorem geometry09_0 : PositiveResidual batch09Witnesses[0]! := local_geometry09_0
geometric_case local_geometry09_1 from batch09Witnesses 1 bits 108 axes [660, 500] claims 402 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 336, 360, 384, 402]
theorem geometry09_1 : PositiveResidual batch09Witnesses[1]! := local_geometry09_1
geometric_case local_geometry09_2 from batch09Witnesses 2 bits 110 axes [51] claims 24 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 331]
theorem geometry09_2 : PositiveResidual batch09Witnesses[2]! := local_geometry09_2
geometric_case local_geometry09_3 from batch09Witnesses 3 bits 136 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 512, 544, 576, 593]
theorem geometry09_3 : PositiveResidual batch09Witnesses[3]! := local_geometry09_3
geometric_case local_geometry09_4 from batch09Witnesses 4 bits 165 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 512, 513]
theorem geometry09_4 : PositiveResidual batch09Witnesses[4]! := local_geometry09_4
geometric_case local_geometry09_5 from batch09Witnesses 5 bits 76 axes [119] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 494]
theorem geometry09_5 : PositiveResidual batch09Witnesses[5]! := local_geometry09_5
geometric_case local_geometry09_6 from batch09Witnesses 6 bits 92 axes [118] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 477]
theorem geometry09_6 : PositiveResidual batch09Witnesses[6]! := local_geometry09_6
geometric_case local_geometry09_7 from batch09Witnesses 7 bits 156 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 480, 528, 552]
theorem geometry09_7 : PositiveResidual batch09Witnesses[7]! := local_geometry09_7
geometric_case local_geometry09_9 from batch09Witnesses 9 bits 81 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 430]
theorem geometry09_9 : PositiveResidual batch09Witnesses[9]! := local_geometry09_9
geometric_case local_geometry09_10 from batch09Witnesses 10 bits 123 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 480, 484]
theorem geometry09_10 : PositiveResidual batch09Witnesses[10]! := local_geometry09_10
geometric_case local_geometry09_11 from batch09Witnesses 11 bits 156 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 475]
theorem geometry09_11 : PositiveResidual batch09Witnesses[11]! := local_geometry09_11
geometric_case local_geometry09_12 from batch09Witnesses 12 bits 126 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 467]
theorem geometry09_12 : PositiveResidual batch09Witnesses[12]! := local_geometry09_12

end FivePointMonotone.Solutions.Orders.B02.Complete
