import FivePointMonotone.Solutions.Orders.B02.Plain.Batch08
import FivePointMonotone.B02Assembly
import FivePointMonotone.Solutions.Orders.B02.Complete.P08G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P08G02
import FivePointMonotone.Solutions.Orders.B02.Complete.P08G03
import FivePointMonotone.Solutions.Orders.B02.Complete.P08G04
import FivePointMonotone.Solutions.Orders.B02.Complete.P08G05
import FivePointMonotone.Solutions.Orders.B02.Complete.P08G06
import FivePointMonotone.Solutions.Orders.B02.Complete.P08G07

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches

set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

private theorem geometry_08 :
    batch08Witnesses.toList.filter (fun w => w.model.three && w.model.geometry) =
    [batch08Witnesses[0]!, batch08Witnesses[1]!, batch08Witnesses[2]!, batch08Witnesses[3]!, batch08Witnesses[4]!, batch08Witnesses[5]!,
    batch08Witnesses[6]!, batch08Witnesses[7]!, batch08Witnesses[8]!, batch08Witnesses[9]!, batch08Witnesses[10]!, batch08Witnesses[11]!,
    batch08Witnesses[12]!, batch08Witnesses[13]!, batch08Witnesses[14]!, batch08Witnesses[15]!, batch08Witnesses[16]!, batch08Witnesses[17]!,
    batch08Witnesses[18]!, batch08Witnesses[19]!, batch08Witnesses[20]!, batch08Witnesses[21]!, batch08Witnesses[22]!, batch08Witnesses[23]!,
    batch08Witnesses[24]!, batch08Witnesses[25]!, batch08Witnesses[26]!, batch08Witnesses[27]!, batch08Witnesses[28]!, batch08Witnesses[29]!,
    batch08Witnesses[30]!, batch08Witnesses[31]!, batch08Witnesses[32]!, batch08Witnesses[33]!, batch08Witnesses[34]!, batch08Witnesses[35]!,
    batch08Witnesses[36]!, batch08Witnesses[39]!, batch08Witnesses[40]!, batch08Witnesses[41]!, batch08Witnesses[42]!, batch08Witnesses[43]!,
    batch08Witnesses[44]!, batch08Witnesses[45]!, batch08Witnesses[46]!, batch08Witnesses[47]!, batch08Witnesses[48]!, batch08Witnesses[49]!,
    batch08Witnesses[50]!, batch08Witnesses[51]!, batch08Witnesses[52]!, batch08Witnesses[53]!, batch08Witnesses[54]!, batch08Witnesses[57]!,
    batch08Witnesses[58]!, batch08Witnesses[59]!, batch08Witnesses[60]!, batch08Witnesses[62]!, batch08Witnesses[64]!, batch08Witnesses[65]!,
    batch08Witnesses[66]!, batch08Witnesses[67]!, batch08Witnesses[68]!, batch08Witnesses[69]!, batch08Witnesses[70]!, batch08Witnesses[71]!,
    batch08Witnesses[72]!, batch08Witnesses[73]!, batch08Witnesses[74]!, batch08Witnesses[75]!, batch08Witnesses[76]!, batch08Witnesses[78]!,
    batch08Witnesses[80]!, batch08Witnesses[81]!, batch08Witnesses[82]!, batch08Witnesses[83]!, batch08Witnesses[84]!, batch08Witnesses[88]!] := by rfl

theorem packet08 : ThreeFactorPacket batch08Witnesses := by
  intro w hw ht
  cases hg : w.model.geometry with
  | false => exact Fast.part08.2.2 w (List.mem_filter.mpr ⟨hw, by simp [Fast.selected, ht, hg]⟩)
  | true =>
    have cover : ∀ v ∈ batch08Witnesses.toList.filter (fun u => u.model.three && u.model.geometry), PositiveResidual v := by
      rw [geometry_08]
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨geometry08_0, geometry08_1, geometry08_2, geometry08_3, geometry08_4,
    geometry08_5, geometry08_6, geometry08_7, geometry08_8, geometry08_9,
    geometry08_10, geometry08_11, geometry08_12, geometry08_13, geometry08_14,
    geometry08_15, geometry08_16, geometry08_17, geometry08_18, geometry08_19,
    geometry08_20, geometry08_21, geometry08_22, geometry08_23, geometry08_24,
    geometry08_25, geometry08_26, geometry08_27, geometry08_28, geometry08_29,
    geometry08_30, geometry08_31, geometry08_32, geometry08_33, geometry08_34,
    geometry08_35, geometry08_36, geometry08_39, geometry08_40, geometry08_41,
    geometry08_42, geometry08_43, geometry08_44, geometry08_45, geometry08_46,
    geometry08_47, geometry08_48, geometry08_49, geometry08_50, geometry08_51,
    geometry08_52, geometry08_53, geometry08_54, geometry08_57, geometry08_58,
    geometry08_59, geometry08_60, geometry08_62, geometry08_64, geometry08_65,
    geometry08_66, geometry08_67, geometry08_68, geometry08_69, geometry08_70,
    geometry08_71, geometry08_72, geometry08_73, geometry08_74, geometry08_75,
    geometry08_76, geometry08_78, geometry08_80, geometry08_81, geometry08_82,
    geometry08_83, geometry08_84, geometry08_88⟩
    exact cover w (List.mem_filter.mpr ⟨hw, by simp [ht, hg]⟩)

end FivePointMonotone.Solutions.Orders.B02.Complete
