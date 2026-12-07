import FivePointMonotone.Solutions.Orders.B02.Plain.Batch02
import FivePointMonotone.B02Assembly
import FivePointMonotone.Solutions.Orders.B02.Complete.P02G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P02G02
import FivePointMonotone.Solutions.Orders.B02.Complete.P02G03
import FivePointMonotone.Solutions.Orders.B02.Complete.P02G04
import FivePointMonotone.Solutions.Orders.B02.Complete.P02G05
import FivePointMonotone.Solutions.Orders.B02.Complete.P02G06
import FivePointMonotone.Solutions.Orders.B02.Complete.P02G07

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches

set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

private theorem geometry_02 :
    batch02Witnesses.toList.filter (fun w => w.model.three && w.model.geometry) =
    [batch02Witnesses[0]!, batch02Witnesses[1]!, batch02Witnesses[2]!, batch02Witnesses[3]!, batch02Witnesses[4]!, batch02Witnesses[5]!,
    batch02Witnesses[6]!, batch02Witnesses[7]!, batch02Witnesses[8]!, batch02Witnesses[9]!, batch02Witnesses[11]!, batch02Witnesses[12]!,
    batch02Witnesses[13]!, batch02Witnesses[14]!, batch02Witnesses[15]!, batch02Witnesses[16]!, batch02Witnesses[17]!, batch02Witnesses[18]!,
    batch02Witnesses[20]!, batch02Witnesses[21]!, batch02Witnesses[22]!, batch02Witnesses[23]!, batch02Witnesses[24]!, batch02Witnesses[25]!,
    batch02Witnesses[26]!, batch02Witnesses[27]!, batch02Witnesses[28]!, batch02Witnesses[29]!, batch02Witnesses[30]!, batch02Witnesses[31]!,
    batch02Witnesses[32]!, batch02Witnesses[33]!, batch02Witnesses[34]!, batch02Witnesses[35]!, batch02Witnesses[36]!, batch02Witnesses[37]!,
    batch02Witnesses[38]!, batch02Witnesses[39]!, batch02Witnesses[40]!, batch02Witnesses[41]!, batch02Witnesses[42]!, batch02Witnesses[44]!,
    batch02Witnesses[47]!, batch02Witnesses[48]!, batch02Witnesses[49]!, batch02Witnesses[50]!, batch02Witnesses[51]!, batch02Witnesses[52]!,
    batch02Witnesses[53]!, batch02Witnesses[54]!, batch02Witnesses[55]!, batch02Witnesses[56]!, batch02Witnesses[57]!, batch02Witnesses[58]!,
    batch02Witnesses[59]!, batch02Witnesses[60]!, batch02Witnesses[61]!, batch02Witnesses[62]!, batch02Witnesses[63]!, batch02Witnesses[64]!,
    batch02Witnesses[66]!, batch02Witnesses[67]!, batch02Witnesses[69]!, batch02Witnesses[70]!, batch02Witnesses[71]!, batch02Witnesses[75]!,
    batch02Witnesses[76]!, batch02Witnesses[77]!, batch02Witnesses[78]!, batch02Witnesses[79]!, batch02Witnesses[80]!, batch02Witnesses[81]!,
    batch02Witnesses[82]!, batch02Witnesses[83]!, batch02Witnesses[84]!, batch02Witnesses[86]!, batch02Witnesses[87]!, batch02Witnesses[89]!,
    batch02Witnesses[90]!] := by rfl

theorem packet02 : ThreeFactorPacket batch02Witnesses := by
  intro w hw ht
  cases hg : w.model.geometry with
  | false => exact Fast.part02.2.2 w (List.mem_filter.mpr ⟨hw, by simp [Fast.selected, ht, hg]⟩)
  | true =>
    have cover : ∀ v ∈ batch02Witnesses.toList.filter (fun u => u.model.three && u.model.geometry), PositiveResidual v := by
      rw [geometry_02]
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨geometry02_0, geometry02_1, geometry02_2, geometry02_3, geometry02_4,
    geometry02_5, geometry02_6, geometry02_7, geometry02_8, geometry02_9,
    geometry02_11, geometry02_12, geometry02_13, geometry02_14, geometry02_15,
    geometry02_16, geometry02_17, geometry02_18, geometry02_20, geometry02_21,
    geometry02_22, geometry02_23, geometry02_24, geometry02_25, geometry02_26,
    geometry02_27, geometry02_28, geometry02_29, geometry02_30, geometry02_31,
    geometry02_32, geometry02_33, geometry02_34, geometry02_35, geometry02_36,
    geometry02_37, geometry02_38, geometry02_39, geometry02_40, geometry02_41,
    geometry02_42, geometry02_44, geometry02_47, geometry02_48, geometry02_49,
    geometry02_50, geometry02_51, geometry02_52, geometry02_53, geometry02_54,
    geometry02_55, geometry02_56, geometry02_57, geometry02_58, geometry02_59,
    geometry02_60, geometry02_61, geometry02_62, geometry02_63, geometry02_64,
    geometry02_66, geometry02_67, geometry02_69, geometry02_70, geometry02_71,
    geometry02_75, geometry02_76, geometry02_77, geometry02_78, geometry02_79,
    geometry02_80, geometry02_81, geometry02_82, geometry02_83, geometry02_84,
    geometry02_86, geometry02_87, geometry02_89, geometry02_90⟩
    exact cover w (List.mem_filter.mpr ⟨hw, by simp [ht, hg]⟩)

end FivePointMonotone.Solutions.Orders.B02.Complete
