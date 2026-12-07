import FivePointMonotone.Solutions.Orders.B02.Plain.Batch07
import FivePointMonotone.B02Assembly
import FivePointMonotone.Solutions.Orders.B02.Complete.P07G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P07G02
import FivePointMonotone.Solutions.Orders.B02.Complete.P07G03
import FivePointMonotone.Solutions.Orders.B02.Complete.P07G04
import FivePointMonotone.Solutions.Orders.B02.Complete.P07G05
import FivePointMonotone.Solutions.Orders.B02.Complete.P07G06
import FivePointMonotone.Solutions.Orders.B02.Complete.P07G07

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches

set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

private theorem geometry_07 :
    batch07Witnesses.toList.filter (fun w => w.model.three && w.model.geometry) =
    [batch07Witnesses[0]!, batch07Witnesses[1]!, batch07Witnesses[2]!, batch07Witnesses[3]!, batch07Witnesses[4]!, batch07Witnesses[5]!,
    batch07Witnesses[6]!, batch07Witnesses[7]!, batch07Witnesses[8]!, batch07Witnesses[9]!, batch07Witnesses[10]!, batch07Witnesses[11]!,
    batch07Witnesses[12]!, batch07Witnesses[13]!, batch07Witnesses[14]!, batch07Witnesses[15]!, batch07Witnesses[16]!, batch07Witnesses[17]!,
    batch07Witnesses[18]!, batch07Witnesses[19]!, batch07Witnesses[20]!, batch07Witnesses[21]!, batch07Witnesses[22]!, batch07Witnesses[23]!,
    batch07Witnesses[24]!, batch07Witnesses[25]!, batch07Witnesses[26]!, batch07Witnesses[27]!, batch07Witnesses[28]!, batch07Witnesses[29]!,
    batch07Witnesses[30]!, batch07Witnesses[31]!, batch07Witnesses[32]!, batch07Witnesses[33]!, batch07Witnesses[34]!, batch07Witnesses[35]!,
    batch07Witnesses[36]!, batch07Witnesses[37]!, batch07Witnesses[38]!, batch07Witnesses[39]!, batch07Witnesses[40]!, batch07Witnesses[41]!,
    batch07Witnesses[42]!, batch07Witnesses[43]!, batch07Witnesses[44]!, batch07Witnesses[45]!, batch07Witnesses[46]!, batch07Witnesses[47]!,
    batch07Witnesses[48]!, batch07Witnesses[49]!, batch07Witnesses[50]!, batch07Witnesses[51]!, batch07Witnesses[52]!, batch07Witnesses[53]!,
    batch07Witnesses[54]!, batch07Witnesses[55]!, batch07Witnesses[56]!, batch07Witnesses[57]!, batch07Witnesses[58]!, batch07Witnesses[60]!,
    batch07Witnesses[61]!, batch07Witnesses[62]!, batch07Witnesses[64]!, batch07Witnesses[65]!, batch07Witnesses[66]!, batch07Witnesses[67]!,
    batch07Witnesses[68]!, batch07Witnesses[69]!, batch07Witnesses[70]!, batch07Witnesses[71]!, batch07Witnesses[72]!, batch07Witnesses[73]!,
    batch07Witnesses[74]!, batch07Witnesses[76]!, batch07Witnesses[77]!, batch07Witnesses[78]!, batch07Witnesses[79]!, batch07Witnesses[80]!,
    batch07Witnesses[82]!, batch07Witnesses[83]!, batch07Witnesses[91]!, batch07Witnesses[94]!, batch07Witnesses[95]!] := by rfl

theorem packet07 : ThreeFactorPacket batch07Witnesses := by
  intro w hw ht
  cases hg : w.model.geometry with
  | false => exact Fast.part07.2.2 w (List.mem_filter.mpr ⟨hw, by simp [Fast.selected, ht, hg]⟩)
  | true =>
    have cover : ∀ v ∈ batch07Witnesses.toList.filter (fun u => u.model.three && u.model.geometry), PositiveResidual v := by
      rw [geometry_07]
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨geometry07_0, geometry07_1, geometry07_2, geometry07_3, geometry07_4,
    geometry07_5, geometry07_6, geometry07_7, geometry07_8, geometry07_9,
    geometry07_10, geometry07_11, geometry07_12, geometry07_13, geometry07_14,
    geometry07_15, geometry07_16, geometry07_17, geometry07_18, geometry07_19,
    geometry07_20, geometry07_21, geometry07_22, geometry07_23, geometry07_24,
    geometry07_25, geometry07_26, geometry07_27, geometry07_28, geometry07_29,
    geometry07_30, geometry07_31, geometry07_32, geometry07_33, geometry07_34,
    geometry07_35, geometry07_36, geometry07_37, geometry07_38, geometry07_39,
    geometry07_40, geometry07_41, geometry07_42, geometry07_43, geometry07_44,
    geometry07_45, geometry07_46, geometry07_47, geometry07_48, geometry07_49,
    geometry07_50, geometry07_51, geometry07_52, geometry07_53, geometry07_54,
    geometry07_55, geometry07_56, geometry07_57, geometry07_58, geometry07_60,
    geometry07_61, geometry07_62, geometry07_64, geometry07_65, geometry07_66,
    geometry07_67, geometry07_68, geometry07_69, geometry07_70, geometry07_71,
    geometry07_72, geometry07_73, geometry07_74, geometry07_76, geometry07_77,
    geometry07_78, geometry07_79, geometry07_80, geometry07_82, geometry07_83,
    geometry07_91, geometry07_94, geometry07_95⟩
    exact cover w (List.mem_filter.mpr ⟨hw, by simp [ht, hg]⟩)

end FivePointMonotone.Solutions.Orders.B02.Complete
