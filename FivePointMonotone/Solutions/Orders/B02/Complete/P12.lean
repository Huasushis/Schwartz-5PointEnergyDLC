import FivePointMonotone.Solutions.Orders.B02.Plain.Batch12
import FivePointMonotone.B02Assembly
import FivePointMonotone.Solutions.Orders.B02.Complete.P12G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P12G02
import FivePointMonotone.Solutions.Orders.B02.Complete.P12G03
import FivePointMonotone.Solutions.Orders.B02.Complete.P12G04
import FivePointMonotone.Solutions.Orders.B02.Complete.P12G05
import FivePointMonotone.Solutions.Orders.B02.Complete.P12G06
import FivePointMonotone.Solutions.Orders.B02.Complete.P12G07

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches

set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

private theorem geometry_12 :
    batch12Witnesses.toList.filter (fun w => w.model.three && w.model.geometry) =
    [batch12Witnesses[0]!, batch12Witnesses[1]!, batch12Witnesses[2]!, batch12Witnesses[3]!, batch12Witnesses[4]!, batch12Witnesses[5]!,
    batch12Witnesses[6]!, batch12Witnesses[7]!, batch12Witnesses[8]!, batch12Witnesses[9]!, batch12Witnesses[10]!, batch12Witnesses[11]!,
    batch12Witnesses[12]!, batch12Witnesses[13]!, batch12Witnesses[14]!, batch12Witnesses[15]!, batch12Witnesses[16]!, batch12Witnesses[17]!,
    batch12Witnesses[18]!, batch12Witnesses[19]!, batch12Witnesses[20]!, batch12Witnesses[21]!, batch12Witnesses[22]!, batch12Witnesses[23]!,
    batch12Witnesses[24]!, batch12Witnesses[25]!, batch12Witnesses[26]!, batch12Witnesses[27]!, batch12Witnesses[28]!, batch12Witnesses[29]!,
    batch12Witnesses[30]!, batch12Witnesses[31]!, batch12Witnesses[32]!, batch12Witnesses[33]!, batch12Witnesses[34]!, batch12Witnesses[35]!,
    batch12Witnesses[36]!, batch12Witnesses[37]!, batch12Witnesses[38]!, batch12Witnesses[39]!, batch12Witnesses[40]!, batch12Witnesses[41]!,
    batch12Witnesses[42]!, batch12Witnesses[43]!, batch12Witnesses[44]!, batch12Witnesses[45]!, batch12Witnesses[46]!, batch12Witnesses[47]!,
    batch12Witnesses[48]!, batch12Witnesses[49]!, batch12Witnesses[50]!, batch12Witnesses[52]!, batch12Witnesses[53]!, batch12Witnesses[54]!,
    batch12Witnesses[55]!, batch12Witnesses[56]!, batch12Witnesses[58]!, batch12Witnesses[60]!, batch12Witnesses[61]!, batch12Witnesses[62]!,
    batch12Witnesses[63]!, batch12Witnesses[64]!, batch12Witnesses[65]!, batch12Witnesses[66]!, batch12Witnesses[67]!, batch12Witnesses[69]!,
    batch12Witnesses[70]!, batch12Witnesses[71]!, batch12Witnesses[72]!, batch12Witnesses[73]!, batch12Witnesses[75]!, batch12Witnesses[76]!,
    batch12Witnesses[81]!, batch12Witnesses[83]!, batch12Witnesses[84]!, batch12Witnesses[89]!, batch12Witnesses[90]!, batch12Witnesses[92]!] := by rfl

theorem packet12 : ThreeFactorPacket batch12Witnesses := by
  intro w hw ht
  cases hg : w.model.geometry with
  | false => exact Fast.part12.2.2 w (List.mem_filter.mpr ⟨hw, by simp [Fast.selected, ht, hg]⟩)
  | true =>
    have cover : ∀ v ∈ batch12Witnesses.toList.filter (fun u => u.model.three && u.model.geometry), PositiveResidual v := by
      rw [geometry_12]
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨geometry12_0, geometry12_1, geometry12_2, geometry12_3, geometry12_4,
    geometry12_5, geometry12_6, geometry12_7, geometry12_8, geometry12_9,
    geometry12_10, geometry12_11, geometry12_12, geometry12_13, geometry12_14,
    geometry12_15, geometry12_16, geometry12_17, geometry12_18, geometry12_19,
    geometry12_20, geometry12_21, geometry12_22, geometry12_23, geometry12_24,
    geometry12_25, geometry12_26, geometry12_27, geometry12_28, geometry12_29,
    geometry12_30, geometry12_31, geometry12_32, geometry12_33, geometry12_34,
    geometry12_35, geometry12_36, geometry12_37, geometry12_38, geometry12_39,
    geometry12_40, geometry12_41, geometry12_42, geometry12_43, geometry12_44,
    geometry12_45, geometry12_46, geometry12_47, geometry12_48, geometry12_49,
    geometry12_50, geometry12_52, geometry12_53, geometry12_54, geometry12_55,
    geometry12_56, geometry12_58, geometry12_60, geometry12_61, geometry12_62,
    geometry12_63, geometry12_64, geometry12_65, geometry12_66, geometry12_67,
    geometry12_69, geometry12_70, geometry12_71, geometry12_72, geometry12_73,
    geometry12_75, geometry12_76, geometry12_81, geometry12_83, geometry12_84,
    geometry12_89, geometry12_90, geometry12_92⟩
    exact cover w (List.mem_filter.mpr ⟨hw, by simp [ht, hg]⟩)

end FivePointMonotone.Solutions.Orders.B02.Complete
