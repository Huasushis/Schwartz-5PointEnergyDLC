import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry13_0 from batch13Witnesses 0 bits 91 axes [3600] claims 84 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 336, 354]
theorem geometry13_0 : PositiveResidual batch13Witnesses[0]! := local_geometry13_0
geometric_case local_geometry13_1 from batch13Witnesses 1 bits 94 axes [37] claims 12 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 336, 360, 365]
theorem geometry13_1 : PositiveResidual batch13Witnesses[1]! := local_geometry13_1
geometric_case local_geometry13_2 from batch13Witnesses 2 bits 84 axes [24] claims 8 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 280]
theorem geometry13_2 : PositiveResidual batch13Witnesses[2]! := local_geometry13_2
geometric_case local_geometry13_3 from batch13Witnesses 3 bits 140 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 512, 544, 574]
theorem geometry13_3 : PositiveResidual batch13Witnesses[3]! := local_geometry13_3
geometric_case local_geometry13_4 from batch13Witnesses 4 bits 133 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 509]
theorem geometry13_4 : PositiveResidual batch13Witnesses[4]! := local_geometry13_4
geometric_case local_geometry13_5 from batch13Witnesses 5 bits 151 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 493]
theorem geometry13_5 : PositiveResidual batch13Witnesses[5]! := local_geometry13_5
geometric_case local_geometry13_6 from batch13Witnesses 6 bits 139 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 477]
theorem geometry13_6 : PositiveResidual batch13Witnesses[6]! := local_geometry13_6
geometric_case local_geometry13_7 from batch13Witnesses 7 bits 118 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 453]
theorem geometry13_7 : PositiveResidual batch13Witnesses[7]! := local_geometry13_7
geometric_case local_geometry13_8 from batch13Witnesses 8 bits 126 axes [101] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 438]
theorem geometry13_8 : PositiveResidual batch13Witnesses[8]! := local_geometry13_8
geometric_case local_geometry13_9 from batch13Witnesses 9 bits 124 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 480, 520]
theorem geometry13_9 : PositiveResidual batch13Witnesses[9]! := local_geometry13_9
geometric_case local_geometry13_10 from batch13Witnesses 10 bits 121 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 480, 487]
theorem geometry13_10 : PositiveResidual batch13Witnesses[10]! := local_geometry13_10
geometric_case local_geometry13_11 from batch13Witnesses 11 bits 147 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 474]
theorem geometry13_11 : PositiveResidual batch13Witnesses[11]! := local_geometry13_11

end FivePointMonotone.Solutions.Orders.B02.Complete
