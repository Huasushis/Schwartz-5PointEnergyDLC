import FivePointMonotone.Solutions.Orders.B02.Plain.Batch10
import FivePointMonotone.B02Assembly
import FivePointMonotone.Solutions.Orders.B02.Complete.P10G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P10G02
import FivePointMonotone.Solutions.Orders.B02.Complete.P10G03
import FivePointMonotone.Solutions.Orders.B02.Complete.P10G04
import FivePointMonotone.Solutions.Orders.B02.Complete.P10G05
import FivePointMonotone.Solutions.Orders.B02.Complete.P10G06
import FivePointMonotone.Solutions.Orders.B02.Complete.P10G07

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches

set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

private theorem geometry_10 :
    batch10Witnesses.toList.filter (fun w => w.model.three && w.model.geometry) =
    [batch10Witnesses[0]!, batch10Witnesses[1]!, batch10Witnesses[2]!, batch10Witnesses[3]!, batch10Witnesses[4]!, batch10Witnesses[5]!,
    batch10Witnesses[6]!, batch10Witnesses[7]!, batch10Witnesses[8]!, batch10Witnesses[9]!, batch10Witnesses[10]!, batch10Witnesses[11]!,
    batch10Witnesses[12]!, batch10Witnesses[13]!, batch10Witnesses[14]!, batch10Witnesses[15]!, batch10Witnesses[16]!, batch10Witnesses[17]!,
    batch10Witnesses[18]!, batch10Witnesses[19]!, batch10Witnesses[20]!, batch10Witnesses[21]!, batch10Witnesses[22]!, batch10Witnesses[23]!,
    batch10Witnesses[24]!, batch10Witnesses[25]!, batch10Witnesses[26]!, batch10Witnesses[27]!, batch10Witnesses[28]!, batch10Witnesses[29]!,
    batch10Witnesses[30]!, batch10Witnesses[31]!, batch10Witnesses[32]!, batch10Witnesses[34]!, batch10Witnesses[35]!, batch10Witnesses[36]!,
    batch10Witnesses[37]!, batch10Witnesses[38]!, batch10Witnesses[39]!, batch10Witnesses[40]!, batch10Witnesses[41]!, batch10Witnesses[42]!,
    batch10Witnesses[43]!, batch10Witnesses[44]!, batch10Witnesses[45]!, batch10Witnesses[47]!, batch10Witnesses[48]!, batch10Witnesses[49]!,
    batch10Witnesses[50]!, batch10Witnesses[51]!, batch10Witnesses[52]!, batch10Witnesses[53]!, batch10Witnesses[54]!, batch10Witnesses[55]!,
    batch10Witnesses[57]!, batch10Witnesses[58]!, batch10Witnesses[59]!, batch10Witnesses[60]!, batch10Witnesses[61]!, batch10Witnesses[62]!,
    batch10Witnesses[63]!, batch10Witnesses[66]!, batch10Witnesses[67]!, batch10Witnesses[68]!, batch10Witnesses[69]!, batch10Witnesses[70]!,
    batch10Witnesses[71]!, batch10Witnesses[73]!, batch10Witnesses[75]!, batch10Witnesses[77]!, batch10Witnesses[78]!, batch10Witnesses[79]!,
    batch10Witnesses[81]!, batch10Witnesses[82]!, batch10Witnesses[84]!, batch10Witnesses[85]!, batch10Witnesses[86]!, batch10Witnesses[88]!,
    batch10Witnesses[89]!] := by rfl

theorem packet10 : ThreeFactorPacket batch10Witnesses := by
  intro w hw ht
  cases hg : w.model.geometry with
  | false => exact Fast.part10.2.2 w (List.mem_filter.mpr ⟨hw, by simp [Fast.selected, ht, hg]⟩)
  | true =>
    have cover : ∀ v ∈ batch10Witnesses.toList.filter (fun u => u.model.three && u.model.geometry), PositiveResidual v := by
      rw [geometry_10]
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨geometry10_0, geometry10_1, geometry10_2, geometry10_3, geometry10_4,
    geometry10_5, geometry10_6, geometry10_7, geometry10_8, geometry10_9,
    geometry10_10, geometry10_11, geometry10_12, geometry10_13, geometry10_14,
    geometry10_15, geometry10_16, geometry10_17, geometry10_18, geometry10_19,
    geometry10_20, geometry10_21, geometry10_22, geometry10_23, geometry10_24,
    geometry10_25, geometry10_26, geometry10_27, geometry10_28, geometry10_29,
    geometry10_30, geometry10_31, geometry10_32, geometry10_34, geometry10_35,
    geometry10_36, geometry10_37, geometry10_38, geometry10_39, geometry10_40,
    geometry10_41, geometry10_42, geometry10_43, geometry10_44, geometry10_45,
    geometry10_47, geometry10_48, geometry10_49, geometry10_50, geometry10_51,
    geometry10_52, geometry10_53, geometry10_54, geometry10_55, geometry10_57,
    geometry10_58, geometry10_59, geometry10_60, geometry10_61, geometry10_62,
    geometry10_63, geometry10_66, geometry10_67, geometry10_68, geometry10_69,
    geometry10_70, geometry10_71, geometry10_73, geometry10_75, geometry10_77,
    geometry10_78, geometry10_79, geometry10_81, geometry10_82, geometry10_84,
    geometry10_85, geometry10_86, geometry10_88, geometry10_89⟩
    exact cover w (List.mem_filter.mpr ⟨hw, by simp [ht, hg]⟩)

end FivePointMonotone.Solutions.Orders.B02.Complete
