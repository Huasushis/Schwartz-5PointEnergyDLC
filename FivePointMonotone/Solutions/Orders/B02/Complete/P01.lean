import FivePointMonotone.Solutions.Orders.B02.Plain.Batch01
import FivePointMonotone.B02Assembly
import Bench.GeometryCases
import FivePointMonotone.Solutions.Orders.B02.Complete.P01G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P01G02
import FivePointMonotone.Solutions.Orders.B02.Complete.P01G03
import FivePointMonotone.Solutions.Orders.B02.Complete.P01G04
import FivePointMonotone.Solutions.Orders.B02.Complete.P01G05
import FivePointMonotone.Solutions.Orders.B02.Complete.P01G06
import FivePointMonotone.Solutions.Orders.B02.Complete.P01G07

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches

set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

private theorem geometry_01 :
    batch01Witnesses.toList.filter (fun w => w.model.three && w.model.geometry) =
    [batch01Witnesses[0]!, batch01Witnesses[1]!, batch01Witnesses[2]!, batch01Witnesses[3]!, batch01Witnesses[4]!, batch01Witnesses[5]!,
    batch01Witnesses[6]!, batch01Witnesses[7]!, batch01Witnesses[8]!, batch01Witnesses[9]!, batch01Witnesses[10]!, batch01Witnesses[11]!,
    batch01Witnesses[12]!, batch01Witnesses[13]!, batch01Witnesses[14]!, batch01Witnesses[15]!, batch01Witnesses[16]!, batch01Witnesses[17]!,
    batch01Witnesses[18]!, batch01Witnesses[19]!, batch01Witnesses[20]!, batch01Witnesses[21]!, batch01Witnesses[22]!, batch01Witnesses[23]!,
    batch01Witnesses[24]!, batch01Witnesses[25]!, batch01Witnesses[26]!, batch01Witnesses[27]!, batch01Witnesses[28]!, batch01Witnesses[29]!,
    batch01Witnesses[30]!, batch01Witnesses[31]!, batch01Witnesses[32]!, batch01Witnesses[33]!, batch01Witnesses[34]!, batch01Witnesses[35]!,
    batch01Witnesses[36]!, batch01Witnesses[37]!, batch01Witnesses[38]!, batch01Witnesses[39]!, batch01Witnesses[40]!, batch01Witnesses[41]!,
    batch01Witnesses[42]!, batch01Witnesses[43]!, batch01Witnesses[44]!, batch01Witnesses[45]!, batch01Witnesses[46]!, batch01Witnesses[47]!,
    batch01Witnesses[48]!, batch01Witnesses[49]!, batch01Witnesses[50]!, batch01Witnesses[51]!, batch01Witnesses[52]!, batch01Witnesses[53]!,
    batch01Witnesses[54]!, batch01Witnesses[55]!, batch01Witnesses[56]!, batch01Witnesses[57]!, batch01Witnesses[58]!, batch01Witnesses[59]!,
    batch01Witnesses[61]!, batch01Witnesses[62]!, batch01Witnesses[64]!, batch01Witnesses[65]!, batch01Witnesses[67]!, batch01Witnesses[68]!,
    batch01Witnesses[69]!, batch01Witnesses[72]!, batch01Witnesses[73]!, batch01Witnesses[74]!, batch01Witnesses[75]!, batch01Witnesses[79]!,
    batch01Witnesses[80]!, batch01Witnesses[81]!, batch01Witnesses[82]!, batch01Witnesses[83]!, batch01Witnesses[85]!, batch01Witnesses[87]!,
    batch01Witnesses[93]!, batch01Witnesses[94]!] := by rfl

theorem packet01 : ThreeFactorPacket batch01Witnesses := by
  intro w hw ht
  cases hg : w.model.geometry with
  | false => exact Fast.part01.2.2 w (List.mem_filter.mpr ⟨hw, by simp [Fast.selected, ht, hg]⟩)
  | true =>
    have cover : ∀ v ∈ batch01Witnesses.toList.filter (fun u => u.model.three && u.model.geometry), PositiveResidual v := by
      rw [geometry_01]
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨geometry01_0, geometry01_1, geometry01_2, geometry01_3, geometry01_4,
    geometry01_5, FivePointMonotone.Solutions.Orders.Batches.freeOrder, geometry01_7, geometry01_8, geometry01_9,
    geometry01_10, geometry01_11, geometry01_12, geometry01_13, geometry01_14,
    geometry01_15, geometry01_16, geometry01_17, geometry01_18, geometry01_19,
    geometry01_20, geometry01_21, geometry01_22, geometry01_23, geometry01_24,
    geometry01_25, geometry01_26, geometry01_27, geometry01_28, geometry01_29,
    geometry01_30, geometry01_31, geometry01_32, geometry01_33, geometry01_34,
    geometry01_35, geometry01_36, geometry01_37, geometry01_38, geometry01_39,
    geometry01_40, geometry01_41, geometry01_42, geometry01_43, geometry01_44,
    geometry01_45, geometry01_46, geometry01_47, geometry01_48, geometry01_49,
    geometry01_50, geometry01_51, geometry01_52, geometry01_53, geometry01_54,
    geometry01_55, geometry01_56, geometry01_57, geometry01_58, geometry01_59,
    geometry01_61, geometry01_62, geometry01_64, geometry01_65, geometry01_67,
    geometry01_68, geometry01_69, geometry01_72, geometry01_73, geometry01_74,
    geometry01_75, geometry01_79, geometry01_80, geometry01_81, geometry01_82,
    geometry01_83, geometry01_85, geometry01_87, geometry01_93, geometry01_94⟩
    exact cover w (List.mem_filter.mpr ⟨hw, by simp [ht, hg]⟩)

end FivePointMonotone.Solutions.Orders.B02.Complete
