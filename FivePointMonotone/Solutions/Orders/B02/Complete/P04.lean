import FivePointMonotone.Solutions.Orders.B02.Plain.Batch04
import FivePointMonotone.B02Assembly
import Bench.GeometryCases
import Bench.StrongPlaneReplay
import FivePointMonotone.Solutions.Orders.B02.Complete.P04G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P04G02
import FivePointMonotone.Solutions.Orders.B02.Complete.P04G03
import FivePointMonotone.Solutions.Orders.B02.Complete.P04G04
import FivePointMonotone.Solutions.Orders.B02.Complete.P04G05
import FivePointMonotone.Solutions.Orders.B02.Complete.P04G06
import FivePointMonotone.Solutions.Orders.B02.Complete.P04G07

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches

set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

private theorem geometry_04 :
    batch04Witnesses.toList.filter (fun w => w.model.three && w.model.geometry) =
    [batch04Witnesses[0]!, batch04Witnesses[1]!, batch04Witnesses[2]!, batch04Witnesses[3]!, batch04Witnesses[4]!, batch04Witnesses[5]!,
    batch04Witnesses[6]!, batch04Witnesses[7]!, batch04Witnesses[8]!, batch04Witnesses[9]!, batch04Witnesses[10]!, batch04Witnesses[11]!,
    batch04Witnesses[12]!, batch04Witnesses[13]!, batch04Witnesses[14]!, batch04Witnesses[15]!, batch04Witnesses[16]!, batch04Witnesses[17]!,
    batch04Witnesses[18]!, batch04Witnesses[19]!, batch04Witnesses[20]!, batch04Witnesses[21]!, batch04Witnesses[22]!, batch04Witnesses[23]!,
    batch04Witnesses[24]!, batch04Witnesses[25]!, batch04Witnesses[26]!, batch04Witnesses[27]!, batch04Witnesses[28]!, batch04Witnesses[29]!,
    batch04Witnesses[30]!, batch04Witnesses[31]!, batch04Witnesses[32]!, batch04Witnesses[33]!, batch04Witnesses[34]!, batch04Witnesses[35]!,
    batch04Witnesses[36]!, batch04Witnesses[37]!, batch04Witnesses[38]!, batch04Witnesses[39]!, batch04Witnesses[40]!, batch04Witnesses[41]!,
    batch04Witnesses[42]!, batch04Witnesses[43]!, batch04Witnesses[44]!, batch04Witnesses[45]!, batch04Witnesses[46]!, batch04Witnesses[47]!,
    batch04Witnesses[48]!, batch04Witnesses[49]!, batch04Witnesses[51]!, batch04Witnesses[52]!, batch04Witnesses[53]!, batch04Witnesses[54]!,
    batch04Witnesses[55]!, batch04Witnesses[56]!, batch04Witnesses[57]!, batch04Witnesses[58]!, batch04Witnesses[60]!, batch04Witnesses[61]!,
    batch04Witnesses[62]!, batch04Witnesses[63]!, batch04Witnesses[64]!, batch04Witnesses[65]!, batch04Witnesses[66]!, batch04Witnesses[67]!,
    batch04Witnesses[68]!, batch04Witnesses[69]!, batch04Witnesses[70]!, batch04Witnesses[71]!, batch04Witnesses[73]!, batch04Witnesses[74]!,
    batch04Witnesses[75]!, batch04Witnesses[76]!, batch04Witnesses[77]!, batch04Witnesses[79]!, batch04Witnesses[80]!, batch04Witnesses[81]!,
    batch04Witnesses[82]!, batch04Witnesses[83]!, batch04Witnesses[84]!, batch04Witnesses[89]!, batch04Witnesses[94]!, batch04Witnesses[95]!] := by rfl

theorem packet04 : ThreeFactorPacket batch04Witnesses := by
  intro w hw ht
  cases hg : w.model.geometry with
  | false => exact Fast.part04.2.2 w (List.mem_filter.mpr ⟨hw, by simp [Fast.selected, ht, hg]⟩)
  | true =>
    have cover : ∀ v ∈ batch04Witnesses.toList.filter (fun u => u.model.three && u.model.geometry), PositiveResidual v := by
      rw [geometry_04]
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨geometry04_0, geometry04_1, geometry04_2, geometry04_3, FivePointMonotone.Solutions.Orders.Batches.strengthened04,
    geometry04_5, geometry04_6, geometry04_7, geometry04_8, geometry04_9,
    geometry04_10, geometry04_11, geometry04_12, geometry04_13, geometry04_14,
    geometry04_15, geometry04_16, geometry04_17, geometry04_18, geometry04_19,
    geometry04_20, geometry04_21, geometry04_22, geometry04_23, geometry04_24,
    geometry04_25, geometry04_26, geometry04_27, geometry04_28, geometry04_29,
    geometry04_30, geometry04_31, geometry04_32, geometry04_33, geometry04_34,
    geometry04_35, geometry04_36, geometry04_37, geometry04_38, geometry04_39,
    geometry04_40, geometry04_41, geometry04_42, geometry04_43, geometry04_44,
    geometry04_45, geometry04_46, geometry04_47, geometry04_48, geometry04_49,
    FivePointMonotone.Solutions.Orders.Batches.fixedOrder, geometry04_52, geometry04_53, geometry04_54, geometry04_55,
    geometry04_56, geometry04_57, geometry04_58, geometry04_60, geometry04_61,
    geometry04_62, geometry04_63, geometry04_64, geometry04_65, geometry04_66,
    geometry04_67, geometry04_68, geometry04_69, geometry04_70, geometry04_71,
    geometry04_73, geometry04_74, geometry04_75, geometry04_76, geometry04_77,
    geometry04_79, geometry04_80, geometry04_81, geometry04_82, geometry04_83,
    geometry04_84, geometry04_89, geometry04_94, geometry04_95⟩
    exact cover w (List.mem_filter.mpr ⟨hw, by simp [ht, hg]⟩)

end FivePointMonotone.Solutions.Orders.B02.Complete
