import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry04_0 from batch04Witnesses 0 bits 102 axes [54] claims 41 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 336, 360, 384, 386]
theorem geometry04_0 : PositiveResidual batch04Witnesses[0]! := local_geometry04_0
geometric_case local_geometry04_1 from batch04Witnesses 1 bits 139 axes [160] claims 102 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 336, 360, 384, 408, 423]
theorem geometry04_1 : PositiveResidual batch04Witnesses[1]! := local_geometry04_1
geometric_case local_geometry04_2 from batch04Witnesses 2 bits 197 axes [109] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 431]
theorem geometry04_2 : PositiveResidual batch04Witnesses[2]! := local_geometry04_2
geometric_case local_geometry04_3 from batch04Witnesses 3 bits 133 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 512, 535]
theorem geometry04_3 : PositiveResidual batch04Witnesses[3]! := local_geometry04_3
geometric_case local_geometry04_5 from batch04Witnesses 5 bits 79 axes [119] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 486]
theorem geometry04_5 : PositiveResidual batch04Witnesses[5]! := local_geometry04_5
geometric_case local_geometry04_6 from batch04Witnesses 6 bits 137 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 467]
theorem geometry04_6 : PositiveResidual batch04Witnesses[6]! := local_geometry04_6
geometric_case local_geometry04_7 from batch04Witnesses 7 bits 138 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 480, 528, 541]
theorem geometry04_7 : PositiveResidual batch04Witnesses[7]! := local_geometry04_7
geometric_case local_geometry04_8 from batch04Witnesses 8 bits 131 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 480, 524]
theorem geometry04_8 : PositiveResidual batch04Witnesses[8]! := local_geometry04_8
geometric_case local_geometry04_9 from batch04Witnesses 9 bits 107 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 480, 497]
theorem geometry04_9 : PositiveResidual batch04Witnesses[9]! := local_geometry04_9
geometric_case local_geometry04_10 from batch04Witnesses 10 bits 84 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 395]
theorem geometry04_10 : PositiveResidual batch04Witnesses[10]! := local_geometry04_10
geometric_case local_geometry04_11 from batch04Witnesses 11 bits 94 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 470]
theorem geometry04_11 : PositiveResidual batch04Witnesses[11]! := local_geometry04_11
geometric_case local_geometry04_12 from batch04Witnesses 12 bits 124 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 458]
theorem geometry04_12 : PositiveResidual batch04Witnesses[12]! := local_geometry04_12

end FivePointMonotone.Solutions.Orders.B02.Complete
