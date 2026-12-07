import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry01_0 from batch01Witnesses 0 bits 136 axes [150] claims 90 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 336, 360, 384, 408, 432, 456, 480, 484]
theorem geometry01_0 : PositiveResidual batch01Witnesses[0]! := local_geometry01_0
geometric_case local_geometry01_1 from batch01Witnesses 1 bits 104 axes [330] claims 120 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 336, 360]
theorem geometry01_1 : PositiveResidual batch01Witnesses[1]! := local_geometry01_1
geometric_case local_geometry01_2 from batch01Witnesses 2 bits 97 axes [160] claims 64 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 287]
theorem geometry01_2 : PositiveResidual batch01Witnesses[2]! := local_geometry01_2
geometric_case local_geometry01_3 from batch01Witnesses 3 bits 138 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 512, 530]
theorem geometry01_3 : PositiveResidual batch01Witnesses[3]! := local_geometry01_3
geometric_case local_geometry01_4 from batch01Witnesses 4 bits 153 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 500]
theorem geometry01_4 : PositiveResidual batch01Witnesses[4]! := local_geometry01_4
geometric_case local_geometry01_5 from batch01Witnesses 5 bits 136 axes [101] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 483]
theorem geometry01_5 : PositiveResidual batch01Witnesses[5]! := local_geometry01_5
geometric_case local_geometry01_7 from batch01Witnesses 7 bits 95 axes [117] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 445]
theorem geometry01_7 : PositiveResidual batch01Witnesses[7]! := local_geometry01_7
geometric_case local_geometry01_8 from batch01Witnesses 8 bits 94 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 420]
theorem geometry01_8 : PositiveResidual batch01Witnesses[8]! := local_geometry01_8
geometric_case local_geometry01_9 from batch01Witnesses 9 bits 131 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 480, 494]
theorem geometry01_9 : PositiveResidual batch01Witnesses[9]! := local_geometry01_9
geometric_case local_geometry01_10 from batch01Witnesses 10 bits 112 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 475]
theorem geometry01_10 : PositiveResidual batch01Witnesses[10]! := local_geometry01_10
geometric_case local_geometry01_11 from batch01Witnesses 11 bits 79 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 466]
theorem geometry01_11 : PositiveResidual batch01Witnesses[11]! := local_geometry01_11
geometric_case local_geometry01_12 from batch01Witnesses 12 bits 113 axes [109] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 454]
theorem geometry01_12 : PositiveResidual batch01Witnesses[12]! := local_geometry01_12

end FivePointMonotone.Solutions.Orders.B02.Complete
