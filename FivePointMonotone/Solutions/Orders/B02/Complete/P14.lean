import FivePointMonotone.Solutions.Orders.B02.Plain.Batch14
import FivePointMonotone.B02Assembly
import Bench.PlaneReplay
import FivePointMonotone.Solutions.Orders.B02.Complete.P14G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P14G02
import FivePointMonotone.Solutions.Orders.B02.Complete.P14G03
import FivePointMonotone.Solutions.Orders.B02.Complete.P14G04
import FivePointMonotone.Solutions.Orders.B02.Complete.P14G05
import FivePointMonotone.Solutions.Orders.B02.Complete.P14G06
import FivePointMonotone.Solutions.Orders.B02.Complete.P14G07

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches

set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

private theorem geometry_14 :
    batch14Witnesses.toList.filter (fun w => w.model.three && w.model.geometry) =
    [batch14Witnesses[0]!, batch14Witnesses[1]!, batch14Witnesses[2]!, batch14Witnesses[3]!, batch14Witnesses[4]!, batch14Witnesses[5]!,
    batch14Witnesses[6]!, batch14Witnesses[7]!, batch14Witnesses[8]!, batch14Witnesses[9]!, batch14Witnesses[10]!, batch14Witnesses[11]!,
    batch14Witnesses[12]!, batch14Witnesses[13]!, batch14Witnesses[14]!, batch14Witnesses[15]!, batch14Witnesses[16]!, batch14Witnesses[17]!,
    batch14Witnesses[18]!, batch14Witnesses[19]!, batch14Witnesses[20]!, batch14Witnesses[21]!, batch14Witnesses[22]!, batch14Witnesses[23]!,
    batch14Witnesses[24]!, batch14Witnesses[25]!, batch14Witnesses[26]!, batch14Witnesses[27]!, batch14Witnesses[28]!, batch14Witnesses[29]!,
    batch14Witnesses[30]!, batch14Witnesses[31]!, batch14Witnesses[32]!, batch14Witnesses[33]!, batch14Witnesses[34]!, batch14Witnesses[35]!,
    batch14Witnesses[36]!, batch14Witnesses[37]!, batch14Witnesses[38]!, batch14Witnesses[39]!, batch14Witnesses[40]!, batch14Witnesses[41]!,
    batch14Witnesses[43]!, batch14Witnesses[44]!, batch14Witnesses[45]!, batch14Witnesses[46]!, batch14Witnesses[47]!, batch14Witnesses[48]!,
    batch14Witnesses[49]!, batch14Witnesses[50]!, batch14Witnesses[51]!, batch14Witnesses[52]!, batch14Witnesses[53]!, batch14Witnesses[54]!,
    batch14Witnesses[55]!, batch14Witnesses[56]!, batch14Witnesses[57]!, batch14Witnesses[59]!, batch14Witnesses[61]!, batch14Witnesses[62]!,
    batch14Witnesses[63]!, batch14Witnesses[64]!, batch14Witnesses[65]!, batch14Witnesses[66]!, batch14Witnesses[68]!, batch14Witnesses[69]!,
    batch14Witnesses[71]!, batch14Witnesses[72]!, batch14Witnesses[73]!, batch14Witnesses[74]!, batch14Witnesses[75]!, batch14Witnesses[77]!,
    batch14Witnesses[78]!, batch14Witnesses[79]!, batch14Witnesses[81]!, batch14Witnesses[83]!, batch14Witnesses[84]!, batch14Witnesses[85]!,
    batch14Witnesses[86]!, batch14Witnesses[90]!, batch14Witnesses[92]!, batch14Witnesses[106]!] := by rfl

theorem packet14 : ThreeFactorPacket batch14Witnesses := by
  intro w hw ht
  cases hg : w.model.geometry with
  | false => exact Fast.part14.2.2 w (List.mem_filter.mpr ⟨hw, by simp [Fast.selected, ht, hg]⟩)
  | true =>
    have cover : ∀ v ∈ batch14Witnesses.toList.filter (fun u => u.model.three && u.model.geometry), PositiveResidual v := by
      rw [geometry_14]
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨geometry14_0, geometry14_1, geometry14_2, geometry14_3, geometry14_4,
    geometry14_5, geometry14_6, geometry14_7, geometry14_8, geometry14_9,
    geometry14_10, geometry14_11, geometry14_12, geometry14_13, geometry14_14,
    geometry14_15, geometry14_16, geometry14_17, geometry14_18, geometry14_19,
    geometry14_20, geometry14_21, geometry14_22, geometry14_23, geometry14_24,
    geometry14_25, geometry14_26, geometry14_27, geometry14_28, geometry14_29,
    geometry14_30, geometry14_31, geometry14_32, geometry14_33, geometry14_34,
    geometry14_35, geometry14_36, geometry14_37, geometry14_38, geometry14_39,
    geometry14_40, geometry14_41, geometry14_43, geometry14_44, geometry14_45,
    geometry14_46, geometry14_47, geometry14_48, geometry14_49, geometry14_50,
    geometry14_51, geometry14_52, geometry14_53, geometry14_54, geometry14_55,
    geometry14_56, geometry14_57, geometry14_59, geometry14_61, geometry14_62,
    geometry14_63, geometry14_64, geometry14_65, geometry14_66, geometry14_68,
    geometry14_69, geometry14_71, geometry14_72, geometry14_73, geometry14_74,
    geometry14_75, geometry14_77, geometry14_78, geometry14_79, geometry14_81,
    geometry14_83, geometry14_84, geometry14_85, geometry14_86, geometry14_90,
    geometry14_92, FivePointMonotone.Solutions.Orders.Batches.byTree⟩
    exact cover w (List.mem_filter.mpr ⟨hw, by simp [ht, hg]⟩)

end FivePointMonotone.Solutions.Orders.B02.Complete
