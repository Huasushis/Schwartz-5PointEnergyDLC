import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches.Packed

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

geometric_case local_geometry05_77 from batch05Witnesses 77 bits 56 axes [100] claims 1 cuts [48, 96, 144]
theorem geometry05_77 : PositiveResidual batch05Witnesses[77]! := local_geometry05_77
geometric_case local_geometry05_78 from batch05Witnesses 78 bits 63 axes [54] claims 1 cuts [48, 96, 144, 172]
theorem geometry05_78 : PositiveResidual batch05Witnesses[78]! := local_geometry05_78
geometric_case local_geometry05_79 from batch05Witnesses 79 bits 59 axes [80] claims 1 cuts [48, 96, 144, 171]
theorem geometry05_79 : PositiveResidual batch05Witnesses[79]! := local_geometry05_79
geometric_case local_geometry05_80 from batch05Witnesses 80 bits 59 axes [24] claims 1 cuts [48, 96, 136]
theorem geometry05_80 : PositiveResidual batch05Witnesses[80]! := local_geometry05_80
geometric_case local_geometry05_82 from batch05Witnesses 82 bits 112 axes [70] claims 1 cuts [48, 96, 144, 192, 203]
theorem geometry05_82 : PositiveResidual batch05Witnesses[82]! := local_geometry05_82
geometric_case local_geometry05_83 from batch05Witnesses 83 bits 57 axes [109] claims 1 cuts [48, 96, 144, 158]
theorem geometry05_83 : PositiveResidual batch05Witnesses[83]! := local_geometry05_83
geometric_case local_geometry05_84 from batch05Witnesses 84 bits 58 axes [19] claims 1 cuts [48, 96, 123]
theorem geometry05_84 : PositiveResidual batch05Witnesses[84]! := local_geometry05_84
geometric_case local_geometry05_86 from batch05Witnesses 86 bits 61 axes [47] claims 1 cuts [48, 96, 143]
theorem geometry05_86 : PositiveResidual batch05Witnesses[86]! := local_geometry05_86
geometric_case local_geometry05_87 from batch05Witnesses 87 bits 56 axes [19] claims 1 cuts [48, 96, 112]
theorem geometry05_87 : PositiveResidual batch05Witnesses[87]! := local_geometry05_87
geometric_case local_geometry05_88 from batch05Witnesses 88 bits 56 axes [110] claims 1 cuts [48, 96, 138]
theorem geometry05_88 : PositiveResidual batch05Witnesses[88]! := local_geometry05_88
geometric_case local_geometry05_89 from batch05Witnesses 89 bits 56 axes [18] claims 1 cuts [48, 96, 104]
theorem geometry05_89 : PositiveResidual batch05Witnesses[89]! := local_geometry05_89
geometric_case local_geometry05_92 from batch05Witnesses 92 bits 86 axes [76] claims 1 cuts [48, 96, 144, 151]
theorem geometry05_92 : PositiveResidual batch05Witnesses[92]! := local_geometry05_92

end FivePointMonotone.Solutions.Orders.B02.Complete
