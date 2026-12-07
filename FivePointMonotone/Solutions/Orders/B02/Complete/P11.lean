import FivePointMonotone.Solutions.Orders.B02.Plain.Batch11
import FivePointMonotone.B02Assembly
import FivePointMonotone.Solutions.Orders.B02.Complete.P11G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P11G02
import FivePointMonotone.Solutions.Orders.B02.Complete.P11G03
import FivePointMonotone.Solutions.Orders.B02.Complete.P11G04
import FivePointMonotone.Solutions.Orders.B02.Complete.P11G05
import FivePointMonotone.Solutions.Orders.B02.Complete.P11G06
import FivePointMonotone.Solutions.Orders.B02.Complete.P11G07

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches

set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

private theorem geometry_11 :
    batch11Witnesses.toList.filter (fun w => w.model.three && w.model.geometry) =
    [batch11Witnesses[0]!, batch11Witnesses[1]!, batch11Witnesses[2]!, batch11Witnesses[3]!, batch11Witnesses[4]!, batch11Witnesses[5]!,
    batch11Witnesses[6]!, batch11Witnesses[7]!, batch11Witnesses[8]!, batch11Witnesses[9]!, batch11Witnesses[10]!, batch11Witnesses[11]!,
    batch11Witnesses[12]!, batch11Witnesses[13]!, batch11Witnesses[14]!, batch11Witnesses[15]!, batch11Witnesses[16]!, batch11Witnesses[17]!,
    batch11Witnesses[18]!, batch11Witnesses[19]!, batch11Witnesses[20]!, batch11Witnesses[21]!, batch11Witnesses[22]!, batch11Witnesses[23]!,
    batch11Witnesses[24]!, batch11Witnesses[25]!, batch11Witnesses[26]!, batch11Witnesses[27]!, batch11Witnesses[28]!, batch11Witnesses[29]!,
    batch11Witnesses[30]!, batch11Witnesses[31]!, batch11Witnesses[32]!, batch11Witnesses[33]!, batch11Witnesses[34]!, batch11Witnesses[35]!,
    batch11Witnesses[37]!, batch11Witnesses[38]!, batch11Witnesses[39]!, batch11Witnesses[40]!, batch11Witnesses[41]!, batch11Witnesses[42]!,
    batch11Witnesses[43]!, batch11Witnesses[44]!, batch11Witnesses[45]!, batch11Witnesses[46]!, batch11Witnesses[47]!, batch11Witnesses[48]!,
    batch11Witnesses[49]!, batch11Witnesses[50]!, batch11Witnesses[51]!, batch11Witnesses[52]!, batch11Witnesses[53]!, batch11Witnesses[54]!,
    batch11Witnesses[55]!, batch11Witnesses[57]!, batch11Witnesses[58]!, batch11Witnesses[59]!, batch11Witnesses[60]!, batch11Witnesses[61]!,
    batch11Witnesses[62]!, batch11Witnesses[63]!, batch11Witnesses[64]!, batch11Witnesses[65]!, batch11Witnesses[66]!, batch11Witnesses[67]!,
    batch11Witnesses[68]!, batch11Witnesses[69]!, batch11Witnesses[70]!, batch11Witnesses[71]!, batch11Witnesses[73]!, batch11Witnesses[74]!,
    batch11Witnesses[75]!, batch11Witnesses[76]!, batch11Witnesses[77]!, batch11Witnesses[78]!, batch11Witnesses[79]!, batch11Witnesses[81]!,
    batch11Witnesses[85]!, batch11Witnesses[86]!, batch11Witnesses[88]!, batch11Witnesses[89]!] := by rfl

theorem packet11 : ThreeFactorPacket batch11Witnesses := by
  intro w hw ht
  cases hg : w.model.geometry with
  | false => exact Fast.part11.2.2 w (List.mem_filter.mpr ⟨hw, by simp [Fast.selected, ht, hg]⟩)
  | true =>
    have cover : ∀ v ∈ batch11Witnesses.toList.filter (fun u => u.model.three && u.model.geometry), PositiveResidual v := by
      rw [geometry_11]
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨geometry11_0, geometry11_1, geometry11_2, geometry11_3, geometry11_4,
    geometry11_5, geometry11_6, geometry11_7, geometry11_8, geometry11_9,
    geometry11_10, geometry11_11, geometry11_12, geometry11_13, geometry11_14,
    geometry11_15, geometry11_16, geometry11_17, geometry11_18, geometry11_19,
    geometry11_20, geometry11_21, geometry11_22, geometry11_23, geometry11_24,
    geometry11_25, geometry11_26, geometry11_27, geometry11_28, geometry11_29,
    geometry11_30, geometry11_31, geometry11_32, geometry11_33, geometry11_34,
    geometry11_35, geometry11_37, geometry11_38, geometry11_39, geometry11_40,
    geometry11_41, geometry11_42, geometry11_43, geometry11_44, geometry11_45,
    geometry11_46, geometry11_47, geometry11_48, geometry11_49, geometry11_50,
    geometry11_51, geometry11_52, geometry11_53, geometry11_54, geometry11_55,
    geometry11_57, geometry11_58, geometry11_59, geometry11_60, geometry11_61,
    geometry11_62, geometry11_63, geometry11_64, geometry11_65, geometry11_66,
    geometry11_67, geometry11_68, geometry11_69, geometry11_70, geometry11_71,
    geometry11_73, geometry11_74, geometry11_75, geometry11_76, geometry11_77,
    geometry11_78, geometry11_79, geometry11_81, geometry11_85, geometry11_86,
    geometry11_88, geometry11_89⟩
    exact cover w (List.mem_filter.mpr ⟨hw, by simp [ht, hg]⟩)

end FivePointMonotone.Solutions.Orders.B02.Complete
