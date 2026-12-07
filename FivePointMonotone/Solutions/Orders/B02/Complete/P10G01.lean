import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry10_0 from batch10Witnesses 0 bits 133 axes [150] claims 56 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 336, 360, 384, 404]
theorem geometry10_0 : PositiveResidual batch10Witnesses[0]! := local_geometry10_0
geometric_case local_geometry10_1 from batch10Witnesses 1 bits 117 axes [127] claims 94 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 333]
theorem geometry10_1 : PositiveResidual batch10Witnesses[1]! := local_geometry10_1
geometric_case local_geometry10_2 from batch10Witnesses 2 bits 124 axes [120] claims 13 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 336, 347]
theorem geometry10_2 : PositiveResidual batch10Witnesses[2]! := local_geometry10_2
geometric_case local_geometry10_3 from batch10Witnesses 3 bits 136 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 512, 544, 576, 608, 609]
theorem geometry10_3 : PositiveResidual batch10Witnesses[3]! := local_geometry10_3
geometric_case local_geometry10_4 from batch10Witnesses 4 bits 123 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 512, 514]
theorem geometry10_4 : PositiveResidual batch10Witnesses[4]! := local_geometry10_4
geometric_case local_geometry10_5 from batch10Witnesses 5 bits 103 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 497]
theorem geometry10_5 : PositiveResidual batch10Witnesses[5]! := local_geometry10_5
geometric_case local_geometry10_6 from batch10Witnesses 6 bits 116 axes [117] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480]
theorem geometry10_6 : PositiveResidual batch10Witnesses[6]! := local_geometry10_6
geometric_case local_geometry10_7 from batch10Witnesses 7 bits 104 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 461]
theorem geometry10_7 : PositiveResidual batch10Witnesses[7]! := local_geometry10_7
geometric_case local_geometry10_8 from batch10Witnesses 8 bits 132 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 443]
theorem geometry10_8 : PositiveResidual batch10Witnesses[8]! := local_geometry10_8
geometric_case local_geometry10_9 from batch10Witnesses 9 bits 82 axes [117] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 419]
theorem geometry10_9 : PositiveResidual batch10Witnesses[9]! := local_geometry10_9
geometric_case local_geometry10_10 from batch10Witnesses 10 bits 133 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 407]
theorem geometry10_10 : PositiveResidual batch10Witnesses[10]! := local_geometry10_10
geometric_case local_geometry10_11 from batch10Witnesses 11 bits 134 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 475]
theorem geometry10_11 : PositiveResidual batch10Witnesses[11]! := local_geometry10_11

end FivePointMonotone.Solutions.Orders.B02.Complete
