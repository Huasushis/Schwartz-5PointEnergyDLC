import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry02_26 from batch02Witnesses 26 bits 113 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 408]
theorem geometry02_26 : PositiveResidual batch02Witnesses[26]! := local_geometry02_26
geometric_case local_geometry02_27 from batch02Witnesses 27 bits 105 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 404]
theorem geometry02_27 : PositiveResidual batch02Witnesses[27]! := local_geometry02_27
geometric_case local_geometry02_28 from batch02Witnesses 28 bits 101 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 392]
theorem geometry02_28 : PositiveResidual batch02Witnesses[28]! := local_geometry02_28
geometric_case local_geometry02_29 from batch02Witnesses 29 bits 84 axes [40] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 261]
theorem geometry02_29 : PositiveResidual batch02Witnesses[29]! := local_geometry02_29
geometric_case local_geometry02_30 from batch02Witnesses 30 bits 117 axes [80] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 377]
theorem geometry02_30 : PositiveResidual batch02Witnesses[30]! := local_geometry02_30
geometric_case local_geometry02_31 from batch02Witnesses 31 bits 86 axes [70] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 252]
theorem geometry02_31 : PositiveResidual batch02Witnesses[31]! := local_geometry02_31
geometric_case local_geometry02_32 from batch02Witnesses 32 bits 83 axes [107] claims 1 cuts [48, 96, 144, 192, 240, 288, 295]
theorem geometry02_32 : PositiveResidual batch02Witnesses[32]! := local_geometry02_32
geometric_case local_geometry02_33 from batch02Witnesses 33 bits 88 axes [89] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 241]
theorem geometry02_33 : PositiveResidual batch02Witnesses[33]! := local_geometry02_33
geometric_case local_geometry02_34 from batch02Witnesses 34 bits 92 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 284]
theorem geometry02_34 : PositiveResidual batch02Witnesses[34]! := local_geometry02_34
geometric_case local_geometry02_35 from batch02Witnesses 35 bits 99 axes [104] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 232]
theorem geometry02_35 : PositiveResidual batch02Witnesses[35]! := local_geometry02_35
geometric_case local_geometry02_36 from batch02Witnesses 36 bits 92 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 339]
theorem geometry02_36 : PositiveResidual batch02Witnesses[36]! := local_geometry02_36
geometric_case local_geometry02_37 from batch02Witnesses 37 bits 102 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336]
theorem geometry02_37 : PositiveResidual batch02Witnesses[37]! := local_geometry02_37

end FivePointMonotone.Solutions.Orders.B02.Complete
