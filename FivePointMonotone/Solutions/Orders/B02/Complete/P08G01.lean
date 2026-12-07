import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry08_0 from batch08Witnesses 0 bits 154 axes [24] claims 106 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 336, 360, 384, 408, 432, 456, 480, 491]
theorem geometry08_0 : PositiveResidual batch08Witnesses[0]! := local_geometry08_0
geometric_case local_geometry08_1 from batch08Witnesses 1 bits 119 axes [180] claims 56 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 336, 360]
theorem geometry08_1 : PositiveResidual batch08Witnesses[1]! := local_geometry08_1
geometric_case local_geometry08_2 from batch08Witnesses 2 bits 121 axes [150] claims 50 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 336, 360, 373]
theorem geometry08_2 : PositiveResidual batch08Witnesses[2]! := local_geometry08_2
geometric_case local_geometry08_3 from batch08Witnesses 3 bits 129 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 512, 544, 567]
theorem geometry08_3 : PositiveResidual batch08Witnesses[3]! := local_geometry08_3
geometric_case local_geometry08_4 from batch08Witnesses 4 bits 129 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 506]
theorem geometry08_4 : PositiveResidual batch08Witnesses[4]! := local_geometry08_4
geometric_case local_geometry08_5 from batch08Witnesses 5 bits 130 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 488]
theorem geometry08_5 : PositiveResidual batch08Witnesses[5]! := local_geometry08_5
geometric_case local_geometry08_6 from batch08Witnesses 6 bits 128 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 470]
theorem geometry08_6 : PositiveResidual batch08Witnesses[6]! := local_geometry08_6
geometric_case local_geometry08_7 from batch08Witnesses 7 bits 86 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 451]
theorem geometry08_7 : PositiveResidual batch08Witnesses[7]! := local_geometry08_7
geometric_case local_geometry08_8 from batch08Witnesses 8 bits 140 axes [109] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 434]
theorem geometry08_8 : PositiveResidual batch08Witnesses[8]! := local_geometry08_8
geometric_case local_geometry08_9 from batch08Witnesses 9 bits 132 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 480, 506]
theorem geometry08_9 : PositiveResidual batch08Witnesses[9]! := local_geometry08_9
geometric_case local_geometry08_10 from batch08Witnesses 10 bits 130 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 480]
theorem geometry08_10 : PositiveResidual batch08Witnesses[10]! := local_geometry08_10
geometric_case local_geometry08_11 from batch08Witnesses 11 bits 143 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 472]
theorem geometry08_11 : PositiveResidual batch08Witnesses[11]! := local_geometry08_11

end FivePointMonotone.Solutions.Orders.B02.Complete
