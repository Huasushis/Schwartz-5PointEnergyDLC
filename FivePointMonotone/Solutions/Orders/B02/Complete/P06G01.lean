import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry06_0 from batch06Witnesses 0 bits 112 axes [900] claims 131 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 336, 349]
theorem geometry06_0 : PositiveResidual batch06Witnesses[0]! := local_geometry06_0
geometric_case local_geometry06_1 from batch06Witnesses 1 bits 156 axes [130] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 512, 517]
theorem geometry06_1 : PositiveResidual batch06Witnesses[1]! := local_geometry06_1
geometric_case local_geometry06_2 from batch06Witnesses 2 bits 108 axes [20] claims 32 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 307]
theorem geometry06_2 : PositiveResidual batch06Witnesses[2]! := local_geometry06_2
geometric_case local_geometry06_3 from batch06Witnesses 3 bits 110 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 512, 544, 564]
theorem geometry06_3 : PositiveResidual batch06Witnesses[3]! := local_geometry06_3
geometric_case local_geometry06_4 from batch06Witnesses 4 bits 134 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 506]
theorem geometry06_4 : PositiveResidual batch06Witnesses[4]! := local_geometry06_4
geometric_case local_geometry06_5 from batch06Witnesses 5 bits 87 axes [117] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 487]
theorem geometry06_5 : PositiveResidual batch06Witnesses[5]! := local_geometry06_5
geometric_case local_geometry06_7 from batch06Witnesses 7 bits 98 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 450]
theorem geometry06_7 : PositiveResidual batch06Witnesses[7]! := local_geometry06_7
geometric_case local_geometry06_8 from batch06Witnesses 8 bits 132 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 434]
theorem geometry06_8 : PositiveResidual batch06Witnesses[8]! := local_geometry06_8
geometric_case local_geometry06_9 from batch06Witnesses 9 bits 103 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 414]
theorem geometry06_9 : PositiveResidual batch06Witnesses[9]! := local_geometry06_9
geometric_case local_geometry06_10 from batch06Witnesses 10 bits 117 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 479]
theorem geometry06_10 : PositiveResidual batch06Witnesses[10]! := local_geometry06_10
geometric_case local_geometry06_11 from batch06Witnesses 11 bits 122 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 471]
theorem geometry06_11 : PositiveResidual batch06Witnesses[11]! := local_geometry06_11
geometric_case local_geometry06_12 from batch06Witnesses 12 bits 88 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 380]
theorem geometry06_12 : PositiveResidual batch06Witnesses[12]! := local_geometry06_12

end FivePointMonotone.Solutions.Orders.B02.Complete
