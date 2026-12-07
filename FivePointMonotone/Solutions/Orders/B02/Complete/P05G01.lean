import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry05_0 from batch05Witnesses 0 bits 104 axes [0] claims 551 cuts [24, 48, 72, 96, 120, 144, 168, 192, 216, 240, 264, 288, 312, 336, 360, 384, 408, 432, 456, 480, 483]
theorem geometry05_0 : PositiveResidual batch05Witnesses[0]! := local_geometry05_0
geometric_case local_geometry05_1 from batch05Witnesses 1 bits 204 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 512, 515]
theorem geometry05_1 : PositiveResidual batch05Witnesses[1]! := local_geometry05_1
geometric_case local_geometry05_2 from batch05Witnesses 2 bits 147 axes [120] claims 12 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 420]
theorem geometry05_2 : PositiveResidual batch05Witnesses[2]! := local_geometry05_2
geometric_case local_geometry05_3 from batch05Witnesses 3 bits 124 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 512, 537]
theorem geometry05_3 : PositiveResidual batch05Witnesses[3]! := local_geometry05_3
geometric_case local_geometry05_4 from batch05Witnesses 4 bits 144 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 505]
theorem geometry05_4 : PositiveResidual batch05Witnesses[4]! := local_geometry05_4
geometric_case local_geometry05_5 from batch05Witnesses 5 bits 149 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 480, 487]
theorem geometry05_5 : PositiveResidual batch05Witnesses[5]! := local_geometry05_5
geometric_case local_geometry05_6 from batch05Witnesses 6 bits 124 axes [118] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 468]
theorem geometry05_6 : PositiveResidual batch05Witnesses[6]! := local_geometry05_6
geometric_case local_geometry05_7 from batch05Witnesses 7 bits 125 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 416, 448, 450]
theorem geometry05_7 : PositiveResidual batch05Witnesses[7]! := local_geometry05_7
geometric_case local_geometry05_8 from batch05Witnesses 8 bits 125 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 480, 525]
theorem geometry05_8 : PositiveResidual batch05Witnesses[8]! := local_geometry05_8
geometric_case local_geometry05_9 from batch05Witnesses 9 bits 108 axes [101] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 413]
theorem geometry05_9 : PositiveResidual batch05Witnesses[9]! := local_geometry05_9
geometric_case local_geometry05_10 from batch05Witnesses 10 bits 119 axes [100] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 432, 478]
theorem geometry05_10 : PositiveResidual batch05Witnesses[10]! := local_geometry05_10
geometric_case local_geometry05_11 from batch05Witnesses 11 bits 109 axes [110] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 320, 352, 384, 389]
theorem geometry05_11 : PositiveResidual batch05Witnesses[11]! := local_geometry05_11

end FivePointMonotone.Solutions.Orders.B02.Complete
