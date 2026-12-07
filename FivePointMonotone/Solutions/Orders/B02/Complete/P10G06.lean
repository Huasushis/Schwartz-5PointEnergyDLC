import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry10_63 from batch10Witnesses 63 bits 61 axes [44] claims 1 cuts [32, 64, 96, 128, 147]
theorem geometry10_63 : PositiveResidual batch10Witnesses[63]! := local_geometry10_63
geometric_case local_geometry10_66 from batch10Witnesses 66 bits 77 axes [64] claims 1 cuts [48, 96, 144, 171]
theorem geometry10_66 : PositiveResidual batch10Witnesses[66]! := local_geometry10_66
geometric_case local_geometry10_67 from batch10Witnesses 67 bits 64 axes [70] claims 1 cuts [48, 96, 144, 168]
theorem geometry10_67 : PositiveResidual batch10Witnesses[67]! := local_geometry10_67
geometric_case local_geometry10_68 from batch10Witnesses 68 bits 58 axes [24] claims 1 cuts [48, 96, 144, 166]
theorem geometry10_68 : PositiveResidual batch10Witnesses[68]! := local_geometry10_68
geometric_case local_geometry10_69 from batch10Witnesses 69 bits 72 axes [44] claims 1 cuts [48, 96, 144, 164]
theorem geometry10_69 : PositiveResidual batch10Witnesses[69]! := local_geometry10_69
geometric_case local_geometry10_70 from batch10Witnesses 70 bits 56 axes [44] claims 1 cuts [48, 96, 144, 160]
theorem geometry10_70 : PositiveResidual batch10Witnesses[70]! := local_geometry10_70
geometric_case local_geometry10_71 from batch10Witnesses 71 bits 100 axes [57] claims 1 cuts [48, 96, 144, 192, 197]
theorem geometry10_71 : PositiveResidual batch10Witnesses[71]! := local_geometry10_71
geometric_case local_geometry10_73 from batch10Witnesses 73 bits 88 axes [70] claims 1 cuts [48, 96, 144, 190]
theorem geometry10_73 : PositiveResidual batch10Witnesses[73]! := local_geometry10_73
geometric_case local_geometry10_75 from batch10Witnesses 75 bits 65 axes [24] claims 1 cuts [48, 96, 144, 148]
theorem geometry10_75 : PositiveResidual batch10Witnesses[75]! := local_geometry10_75
geometric_case local_geometry10_77 from batch10Witnesses 77 bits 65 axes [60] claims 1 cuts [48, 96, 144, 175]
theorem geometry10_77 : PositiveResidual batch10Witnesses[77]! := local_geometry10_77
geometric_case local_geometry10_78 from batch10Witnesses 78 bits 83 axes [80] claims 1 cuts [48, 96, 144, 174]
theorem geometry10_78 : PositiveResidual batch10Witnesses[78]! := local_geometry10_78
geometric_case local_geometry10_79 from batch10Witnesses 79 bits 60 axes [19] claims 1 cuts [32, 64, 96, 115]
theorem geometry10_79 : PositiveResidual batch10Witnesses[79]! := local_geometry10_79

end FivePointMonotone.Solutions.Orders.B02.Complete
