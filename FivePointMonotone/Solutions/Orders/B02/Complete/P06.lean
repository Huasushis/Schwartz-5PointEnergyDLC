import FivePointMonotone.Solutions.Orders.B02.Plain.Batch06
import FivePointMonotone.B02Assembly
import FivePointMonotone.Solutions.Orders.B02.Complete.P06G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P06G02
import FivePointMonotone.Solutions.Orders.B02.Complete.P06G03
import FivePointMonotone.Solutions.Orders.B02.Complete.P06G04
import FivePointMonotone.Solutions.Orders.B02.Complete.P06G05
import FivePointMonotone.Solutions.Orders.B02.Complete.P06G06
import FivePointMonotone.Solutions.Orders.B02.Complete.P06G07

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches

set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

private theorem geometry_06 :
    batch06Witnesses.toList.filter (fun w => w.model.three && w.model.geometry) =
    [batch06Witnesses[0]!, batch06Witnesses[1]!, batch06Witnesses[2]!, batch06Witnesses[3]!, batch06Witnesses[4]!, batch06Witnesses[5]!,
    batch06Witnesses[7]!, batch06Witnesses[8]!, batch06Witnesses[9]!, batch06Witnesses[10]!, batch06Witnesses[11]!, batch06Witnesses[12]!,
    batch06Witnesses[13]!, batch06Witnesses[14]!, batch06Witnesses[15]!, batch06Witnesses[16]!, batch06Witnesses[17]!, batch06Witnesses[18]!,
    batch06Witnesses[19]!, batch06Witnesses[20]!, batch06Witnesses[21]!, batch06Witnesses[22]!, batch06Witnesses[23]!, batch06Witnesses[24]!,
    batch06Witnesses[25]!, batch06Witnesses[26]!, batch06Witnesses[27]!, batch06Witnesses[28]!, batch06Witnesses[29]!, batch06Witnesses[30]!,
    batch06Witnesses[31]!, batch06Witnesses[32]!, batch06Witnesses[33]!, batch06Witnesses[34]!, batch06Witnesses[35]!, batch06Witnesses[36]!,
    batch06Witnesses[37]!, batch06Witnesses[38]!, batch06Witnesses[39]!, batch06Witnesses[41]!, batch06Witnesses[42]!, batch06Witnesses[43]!,
    batch06Witnesses[44]!, batch06Witnesses[45]!, batch06Witnesses[46]!, batch06Witnesses[47]!, batch06Witnesses[48]!, batch06Witnesses[49]!,
    batch06Witnesses[50]!, batch06Witnesses[51]!, batch06Witnesses[52]!, batch06Witnesses[53]!, batch06Witnesses[55]!, batch06Witnesses[56]!,
    batch06Witnesses[57]!, batch06Witnesses[58]!, batch06Witnesses[59]!, batch06Witnesses[60]!, batch06Witnesses[61]!, batch06Witnesses[62]!,
    batch06Witnesses[63]!, batch06Witnesses[64]!, batch06Witnesses[65]!, batch06Witnesses[66]!, batch06Witnesses[67]!, batch06Witnesses[68]!,
    batch06Witnesses[69]!, batch06Witnesses[70]!, batch06Witnesses[71]!, batch06Witnesses[72]!, batch06Witnesses[73]!, batch06Witnesses[74]!,
    batch06Witnesses[75]!, batch06Witnesses[76]!, batch06Witnesses[77]!, batch06Witnesses[81]!, batch06Witnesses[82]!, batch06Witnesses[83]!,
    batch06Witnesses[86]!, batch06Witnesses[90]!, batch06Witnesses[95]!] := by rfl

theorem packet06 : ThreeFactorPacket batch06Witnesses := by
  intro w hw ht
  cases hg : w.model.geometry with
  | false => exact Fast.part06.2.2 w (List.mem_filter.mpr ⟨hw, by simp [Fast.selected, ht, hg]⟩)
  | true =>
    have cover : ∀ v ∈ batch06Witnesses.toList.filter (fun u => u.model.three && u.model.geometry), PositiveResidual v := by
      rw [geometry_06]
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨geometry06_0, geometry06_1, geometry06_2, geometry06_3, geometry06_4,
    geometry06_5, geometry06_7, geometry06_8, geometry06_9, geometry06_10,
    geometry06_11, geometry06_12, geometry06_13, geometry06_14, geometry06_15,
    geometry06_16, geometry06_17, geometry06_18, geometry06_19, geometry06_20,
    geometry06_21, geometry06_22, geometry06_23, geometry06_24, geometry06_25,
    geometry06_26, geometry06_27, geometry06_28, geometry06_29, geometry06_30,
    geometry06_31, geometry06_32, geometry06_33, geometry06_34, geometry06_35,
    geometry06_36, geometry06_37, geometry06_38, geometry06_39, geometry06_41,
    geometry06_42, geometry06_43, geometry06_44, geometry06_45, geometry06_46,
    geometry06_47, geometry06_48, geometry06_49, geometry06_50, geometry06_51,
    geometry06_52, geometry06_53, geometry06_55, geometry06_56, geometry06_57,
    geometry06_58, geometry06_59, geometry06_60, geometry06_61, geometry06_62,
    geometry06_63, geometry06_64, geometry06_65, geometry06_66, geometry06_67,
    geometry06_68, geometry06_69, geometry06_70, geometry06_71, geometry06_72,
    geometry06_73, geometry06_74, geometry06_75, geometry06_76, geometry06_77,
    geometry06_81, geometry06_82, geometry06_83, geometry06_86, geometry06_90,
    geometry06_95⟩
    exact cover w (List.mem_filter.mpr ⟨hw, by simp [ht, hg]⟩)

end FivePointMonotone.Solutions.Orders.B02.Complete
