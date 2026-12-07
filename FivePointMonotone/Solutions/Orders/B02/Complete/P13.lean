import FivePointMonotone.Solutions.Orders.B02.Plain.Batch13
import FivePointMonotone.B02Assembly
import FivePointMonotone.Solutions.Orders.B02.Complete.P13G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P13G02
import FivePointMonotone.Solutions.Orders.B02.Complete.P13G03
import FivePointMonotone.Solutions.Orders.B02.Complete.P13G04
import FivePointMonotone.Solutions.Orders.B02.Complete.P13G05
import FivePointMonotone.Solutions.Orders.B02.Complete.P13G06
import FivePointMonotone.Solutions.Orders.B02.Complete.P13G07

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches

set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

private theorem geometry_13 :
    batch13Witnesses.toList.filter (fun w => w.model.three && w.model.geometry) =
    [batch13Witnesses[0]!, batch13Witnesses[1]!, batch13Witnesses[2]!, batch13Witnesses[3]!, batch13Witnesses[4]!, batch13Witnesses[5]!,
    batch13Witnesses[6]!, batch13Witnesses[7]!, batch13Witnesses[8]!, batch13Witnesses[9]!, batch13Witnesses[10]!, batch13Witnesses[11]!,
    batch13Witnesses[12]!, batch13Witnesses[13]!, batch13Witnesses[14]!, batch13Witnesses[15]!, batch13Witnesses[16]!, batch13Witnesses[17]!,
    batch13Witnesses[18]!, batch13Witnesses[19]!, batch13Witnesses[20]!, batch13Witnesses[21]!, batch13Witnesses[22]!, batch13Witnesses[23]!,
    batch13Witnesses[24]!, batch13Witnesses[25]!, batch13Witnesses[26]!, batch13Witnesses[27]!, batch13Witnesses[28]!, batch13Witnesses[29]!,
    batch13Witnesses[30]!, batch13Witnesses[32]!, batch13Witnesses[33]!, batch13Witnesses[34]!, batch13Witnesses[35]!, batch13Witnesses[36]!,
    batch13Witnesses[37]!, batch13Witnesses[38]!, batch13Witnesses[39]!, batch13Witnesses[40]!, batch13Witnesses[41]!, batch13Witnesses[42]!,
    batch13Witnesses[43]!, batch13Witnesses[44]!, batch13Witnesses[45]!, batch13Witnesses[46]!, batch13Witnesses[47]!, batch13Witnesses[48]!,
    batch13Witnesses[49]!, batch13Witnesses[50]!, batch13Witnesses[52]!, batch13Witnesses[53]!, batch13Witnesses[54]!, batch13Witnesses[55]!,
    batch13Witnesses[56]!, batch13Witnesses[57]!, batch13Witnesses[58]!, batch13Witnesses[59]!, batch13Witnesses[60]!, batch13Witnesses[61]!,
    batch13Witnesses[62]!, batch13Witnesses[64]!, batch13Witnesses[67]!, batch13Witnesses[68]!, batch13Witnesses[70]!, batch13Witnesses[71]!,
    batch13Witnesses[72]!, batch13Witnesses[73]!, batch13Witnesses[75]!, batch13Witnesses[76]!, batch13Witnesses[77]!, batch13Witnesses[78]!,
    batch13Witnesses[79]!, batch13Witnesses[83]!, batch13Witnesses[84]!, batch13Witnesses[86]!, batch13Witnesses[87]!, batch13Witnesses[88]!,
    batch13Witnesses[89]!, batch13Witnesses[90]!] := by rfl

theorem packet13 : ThreeFactorPacket batch13Witnesses := by
  intro w hw ht
  cases hg : w.model.geometry with
  | false => exact Fast.part13.2.2 w (List.mem_filter.mpr ⟨hw, by simp [Fast.selected, ht, hg]⟩)
  | true =>
    have cover : ∀ v ∈ batch13Witnesses.toList.filter (fun u => u.model.three && u.model.geometry), PositiveResidual v := by
      rw [geometry_13]
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨geometry13_0, geometry13_1, geometry13_2, geometry13_3, geometry13_4,
    geometry13_5, geometry13_6, geometry13_7, geometry13_8, geometry13_9,
    geometry13_10, geometry13_11, geometry13_12, geometry13_13, geometry13_14,
    geometry13_15, geometry13_16, geometry13_17, geometry13_18, geometry13_19,
    geometry13_20, geometry13_21, geometry13_22, geometry13_23, geometry13_24,
    geometry13_25, geometry13_26, geometry13_27, geometry13_28, geometry13_29,
    geometry13_30, geometry13_32, geometry13_33, geometry13_34, geometry13_35,
    geometry13_36, geometry13_37, geometry13_38, geometry13_39, geometry13_40,
    geometry13_41, geometry13_42, geometry13_43, geometry13_44, geometry13_45,
    geometry13_46, geometry13_47, geometry13_48, geometry13_49, geometry13_50,
    geometry13_52, geometry13_53, geometry13_54, geometry13_55, geometry13_56,
    geometry13_57, geometry13_58, geometry13_59, geometry13_60, geometry13_61,
    geometry13_62, geometry13_64, geometry13_67, geometry13_68, geometry13_70,
    geometry13_71, geometry13_72, geometry13_73, geometry13_75, geometry13_76,
    geometry13_77, geometry13_78, geometry13_79, geometry13_83, geometry13_84,
    geometry13_86, geometry13_87, geometry13_88, geometry13_89, geometry13_90⟩
    exact cover w (List.mem_filter.mpr ⟨hw, by simp [ht, hg]⟩)

end FivePointMonotone.Solutions.Orders.B02.Complete
