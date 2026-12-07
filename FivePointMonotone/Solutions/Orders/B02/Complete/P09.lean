import FivePointMonotone.Solutions.Orders.B02.Plain.Batch09
import FivePointMonotone.B02Assembly
import Bench.GeometryCases
import FivePointMonotone.Solutions.Orders.B02.Complete.P09G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P09G02
import FivePointMonotone.Solutions.Orders.B02.Complete.P09G03
import FivePointMonotone.Solutions.Orders.B02.Complete.P09G04
import FivePointMonotone.Solutions.Orders.B02.Complete.P09G05
import FivePointMonotone.Solutions.Orders.B02.Complete.P09G06
import FivePointMonotone.Solutions.Orders.B02.Complete.P09G07

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches

set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

private theorem geometry_09 :
    batch09Witnesses.toList.filter (fun w => w.model.three && w.model.geometry) =
    [batch09Witnesses[0]!, batch09Witnesses[1]!, batch09Witnesses[2]!, batch09Witnesses[3]!, batch09Witnesses[4]!, batch09Witnesses[5]!,
    batch09Witnesses[6]!, batch09Witnesses[7]!, batch09Witnesses[8]!, batch09Witnesses[9]!, batch09Witnesses[10]!, batch09Witnesses[11]!,
    batch09Witnesses[12]!, batch09Witnesses[13]!, batch09Witnesses[14]!, batch09Witnesses[15]!, batch09Witnesses[16]!, batch09Witnesses[17]!,
    batch09Witnesses[18]!, batch09Witnesses[19]!, batch09Witnesses[20]!, batch09Witnesses[21]!, batch09Witnesses[22]!, batch09Witnesses[24]!,
    batch09Witnesses[25]!, batch09Witnesses[26]!, batch09Witnesses[27]!, batch09Witnesses[28]!, batch09Witnesses[29]!, batch09Witnesses[30]!,
    batch09Witnesses[31]!, batch09Witnesses[32]!, batch09Witnesses[33]!, batch09Witnesses[34]!, batch09Witnesses[35]!, batch09Witnesses[36]!,
    batch09Witnesses[37]!, batch09Witnesses[38]!, batch09Witnesses[39]!, batch09Witnesses[40]!, batch09Witnesses[41]!, batch09Witnesses[42]!,
    batch09Witnesses[43]!, batch09Witnesses[44]!, batch09Witnesses[45]!, batch09Witnesses[46]!, batch09Witnesses[47]!, batch09Witnesses[48]!,
    batch09Witnesses[49]!, batch09Witnesses[50]!, batch09Witnesses[52]!, batch09Witnesses[53]!, batch09Witnesses[54]!, batch09Witnesses[55]!,
    batch09Witnesses[56]!, batch09Witnesses[57]!, batch09Witnesses[58]!, batch09Witnesses[59]!, batch09Witnesses[60]!, batch09Witnesses[62]!,
    batch09Witnesses[63]!, batch09Witnesses[64]!, batch09Witnesses[65]!, batch09Witnesses[66]!, batch09Witnesses[67]!, batch09Witnesses[68]!,
    batch09Witnesses[70]!, batch09Witnesses[73]!, batch09Witnesses[74]!, batch09Witnesses[75]!, batch09Witnesses[77]!, batch09Witnesses[79]!,
    batch09Witnesses[81]!, batch09Witnesses[82]!, batch09Witnesses[83]!, batch09Witnesses[84]!, batch09Witnesses[85]!, batch09Witnesses[86]!,
    batch09Witnesses[87]!, batch09Witnesses[90]!, batch09Witnesses[92]!, batch09Witnesses[94]!] := by rfl

theorem packet09 : ThreeFactorPacket batch09Witnesses := by
  intro w hw ht
  cases hg : w.model.geometry with
  | false => exact Fast.part09.2.2 w (List.mem_filter.mpr ⟨hw, by simp [Fast.selected, ht, hg]⟩)
  | true =>
    have cover : ∀ v ∈ batch09Witnesses.toList.filter (fun u => u.model.three && u.model.geometry), PositiveResidual v := by
      rw [geometry_09]
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨geometry09_0, geometry09_1, geometry09_2, geometry09_3, geometry09_4,
    geometry09_5, geometry09_6, geometry09_7, FivePointMonotone.Solutions.Orders.Batches.largestFixed, geometry09_9,
    geometry09_10, geometry09_11, geometry09_12, geometry09_13, geometry09_14,
    geometry09_15, geometry09_16, geometry09_17, geometry09_18, geometry09_19,
    geometry09_20, geometry09_21, geometry09_22, geometry09_24, geometry09_25,
    geometry09_26, geometry09_27, geometry09_28, geometry09_29, geometry09_30,
    geometry09_31, geometry09_32, geometry09_33, geometry09_34, geometry09_35,
    geometry09_36, geometry09_37, geometry09_38, geometry09_39, geometry09_40,
    geometry09_41, geometry09_42, geometry09_43, geometry09_44, geometry09_45,
    geometry09_46, geometry09_47, geometry09_48, geometry09_49, geometry09_50,
    geometry09_52, geometry09_53, geometry09_54, geometry09_55, geometry09_56,
    geometry09_57, geometry09_58, geometry09_59, geometry09_60, geometry09_62,
    geometry09_63, geometry09_64, geometry09_65, geometry09_66, geometry09_67,
    geometry09_68, geometry09_70, geometry09_73, geometry09_74, geometry09_75,
    geometry09_77, geometry09_79, geometry09_81, geometry09_82, geometry09_83,
    geometry09_84, geometry09_85, geometry09_86, geometry09_87, geometry09_90,
    geometry09_92, geometry09_94⟩
    exact cover w (List.mem_filter.mpr ⟨hw, by simp [ht, hg]⟩)

end FivePointMonotone.Solutions.Orders.B02.Complete
