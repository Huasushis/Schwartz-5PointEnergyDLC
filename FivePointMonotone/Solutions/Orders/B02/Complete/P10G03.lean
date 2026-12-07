import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry10_24 from batch10Witnesses 24 bits 121 axes [101] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 288, 292]
theorem geometry10_24 : PositiveResidual batch10Witnesses[24]! := local_geometry10_24
geometric_case local_geometry10_25 from batch10Witnesses 25 bits 115 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 349]
theorem geometry10_25 : PositiveResidual batch10Witnesses[25]! := local_geometry10_25
geometric_case local_geometry10_26 from batch10Witnesses 26 bits 100 axes [100] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 279]
theorem geometry10_26 : PositiveResidual batch10Witnesses[26]! := local_geometry10_26
geometric_case local_geometry10_27 from batch10Witnesses 27 bits 135 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 410]
theorem geometry10_27 : PositiveResidual batch10Witnesses[27]! := local_geometry10_27
geometric_case local_geometry10_28 from batch10Witnesses 28 bits 92 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 402]
theorem geometry10_28 : PositiveResidual batch10Witnesses[28]! := local_geometry10_28
geometric_case local_geometry10_29 from batch10Witnesses 29 bits 78 axes [27] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 256, 263]
theorem geometry10_29 : PositiveResidual batch10Witnesses[29]! := local_geometry10_29
geometric_case local_geometry10_30 from batch10Witnesses 30 bits 121 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 384, 388]
theorem geometry10_30 : PositiveResidual batch10Witnesses[30]! := local_geometry10_30
geometric_case local_geometry10_31 from batch10Witnesses 31 bits 116 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 310]
theorem geometry10_31 : PositiveResidual batch10Witnesses[31]! := local_geometry10_31
geometric_case local_geometry10_32 from batch10Witnesses 32 bits 100 axes [95] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 372]
theorem geometry10_32 : PositiveResidual batch10Witnesses[32]! := local_geometry10_32
geometric_case local_geometry10_34 from batch10Witnesses 34 bits 101 axes [70] claims 1 cuts [32, 64, 96, 128, 160, 192, 224, 241]
theorem geometry10_34 : PositiveResidual batch10Witnesses[34]! := local_geometry10_34
geometric_case local_geometry10_35 from batch10Witnesses 35 bits 86 axes [90] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 352]
theorem geometry10_35 : PositiveResidual batch10Witnesses[35]! := local_geometry10_35
geometric_case local_geometry10_36 from batch10Witnesses 36 bits 100 axes [99] claims 1 cuts [48, 96, 144, 192, 240, 288, 336, 345]
theorem geometry10_36 : PositiveResidual batch10Witnesses[36]! := local_geometry10_36

end FivePointMonotone.Solutions.Orders.B02.Complete
