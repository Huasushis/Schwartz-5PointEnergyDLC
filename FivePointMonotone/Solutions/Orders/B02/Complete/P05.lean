import FivePointMonotone.Solutions.Orders.B02.Plain.Batch05
import FivePointMonotone.B02Assembly
import FivePointMonotone.Solutions.Orders.B02.Complete.P05G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P05G02
import FivePointMonotone.Solutions.Orders.B02.Complete.P05G03
import FivePointMonotone.Solutions.Orders.B02.Complete.P05G04
import FivePointMonotone.Solutions.Orders.B02.Complete.P05G05
import FivePointMonotone.Solutions.Orders.B02.Complete.P05G06
import FivePointMonotone.Solutions.Orders.B02.Complete.P05G07

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches

set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

private theorem geometry_05 :
    batch05Witnesses.toList.filter (fun w => w.model.three && w.model.geometry) =
    [batch05Witnesses[0]!, batch05Witnesses[1]!, batch05Witnesses[2]!, batch05Witnesses[3]!, batch05Witnesses[4]!, batch05Witnesses[5]!,
    batch05Witnesses[6]!, batch05Witnesses[7]!, batch05Witnesses[8]!, batch05Witnesses[9]!, batch05Witnesses[10]!, batch05Witnesses[11]!,
    batch05Witnesses[12]!, batch05Witnesses[13]!, batch05Witnesses[14]!, batch05Witnesses[15]!, batch05Witnesses[16]!, batch05Witnesses[17]!,
    batch05Witnesses[18]!, batch05Witnesses[19]!, batch05Witnesses[20]!, batch05Witnesses[21]!, batch05Witnesses[22]!, batch05Witnesses[23]!,
    batch05Witnesses[24]!, batch05Witnesses[25]!, batch05Witnesses[26]!, batch05Witnesses[27]!, batch05Witnesses[28]!, batch05Witnesses[29]!,
    batch05Witnesses[30]!, batch05Witnesses[31]!, batch05Witnesses[32]!, batch05Witnesses[33]!, batch05Witnesses[34]!, batch05Witnesses[35]!,
    batch05Witnesses[36]!, batch05Witnesses[37]!, batch05Witnesses[38]!, batch05Witnesses[39]!, batch05Witnesses[40]!, batch05Witnesses[41]!,
    batch05Witnesses[42]!, batch05Witnesses[43]!, batch05Witnesses[44]!, batch05Witnesses[45]!, batch05Witnesses[46]!, batch05Witnesses[47]!,
    batch05Witnesses[48]!, batch05Witnesses[49]!, batch05Witnesses[50]!, batch05Witnesses[51]!, batch05Witnesses[52]!, batch05Witnesses[53]!,
    batch05Witnesses[55]!, batch05Witnesses[56]!, batch05Witnesses[57]!, batch05Witnesses[58]!, batch05Witnesses[59]!, batch05Witnesses[60]!,
    batch05Witnesses[61]!, batch05Witnesses[62]!, batch05Witnesses[63]!, batch05Witnesses[64]!, batch05Witnesses[65]!, batch05Witnesses[66]!,
    batch05Witnesses[68]!, batch05Witnesses[69]!, batch05Witnesses[70]!, batch05Witnesses[71]!, batch05Witnesses[72]!, batch05Witnesses[73]!,
    batch05Witnesses[77]!, batch05Witnesses[78]!, batch05Witnesses[79]!, batch05Witnesses[80]!, batch05Witnesses[82]!, batch05Witnesses[83]!,
    batch05Witnesses[84]!, batch05Witnesses[86]!, batch05Witnesses[87]!, batch05Witnesses[88]!, batch05Witnesses[89]!, batch05Witnesses[92]!] := by rfl

theorem packet05 : ThreeFactorPacket batch05Witnesses := by
  intro w hw ht
  cases hg : w.model.geometry with
  | false => exact Fast.part05.2.2 w (List.mem_filter.mpr ⟨hw, by simp [Fast.selected, ht, hg]⟩)
  | true =>
    have cover : ∀ v ∈ batch05Witnesses.toList.filter (fun u => u.model.three && u.model.geometry), PositiveResidual v := by
      rw [geometry_05]
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨geometry05_0, geometry05_1, geometry05_2, geometry05_3, geometry05_4,
    geometry05_5, geometry05_6, geometry05_7, geometry05_8, geometry05_9,
    geometry05_10, geometry05_11, geometry05_12, geometry05_13, geometry05_14,
    geometry05_15, geometry05_16, geometry05_17, geometry05_18, geometry05_19,
    geometry05_20, geometry05_21, geometry05_22, geometry05_23, geometry05_24,
    geometry05_25, geometry05_26, geometry05_27, geometry05_28, geometry05_29,
    geometry05_30, geometry05_31, geometry05_32, geometry05_33, geometry05_34,
    geometry05_35, geometry05_36, geometry05_37, geometry05_38, geometry05_39,
    geometry05_40, geometry05_41, geometry05_42, geometry05_43, geometry05_44,
    geometry05_45, geometry05_46, geometry05_47, geometry05_48, geometry05_49,
    geometry05_50, geometry05_51, geometry05_52, geometry05_53, geometry05_55,
    geometry05_56, geometry05_57, geometry05_58, geometry05_59, geometry05_60,
    geometry05_61, geometry05_62, geometry05_63, geometry05_64, geometry05_65,
    geometry05_66, geometry05_68, geometry05_69, geometry05_70, geometry05_71,
    geometry05_72, geometry05_73, geometry05_77, geometry05_78, geometry05_79,
    geometry05_80, geometry05_82, geometry05_83, geometry05_84, geometry05_86,
    geometry05_87, geometry05_88, geometry05_89, geometry05_92⟩
    exact cover w (List.mem_filter.mpr ⟨hw, by simp [ht, hg]⟩)

end FivePointMonotone.Solutions.Orders.B02.Complete
