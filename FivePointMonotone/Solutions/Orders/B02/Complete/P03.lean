import FivePointMonotone.Solutions.Orders.B02.Plain.Batch03
import FivePointMonotone.B02Assembly
import Bench.GeometryCases
import FivePointMonotone.Solutions.Orders.B02.Ordinary.Free03
import FivePointMonotone.Solutions.Orders.B02.Complete.P03G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P03G02
import FivePointMonotone.Solutions.Orders.B02.Complete.P03G03
import FivePointMonotone.Solutions.Orders.B02.Complete.P03G04
import FivePointMonotone.Solutions.Orders.B02.Complete.P03G05
import FivePointMonotone.Solutions.Orders.B02.Complete.P03G06
import FivePointMonotone.Solutions.Orders.B02.Complete.P03G07

namespace FivePointMonotone.Solutions.Orders.B02.Complete
open FivePointMonotone.OrderCertificate
open FivePointMonotone.Solutions.Orders.Batches

set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

private theorem geometry_03 :
    batch03Witnesses.toList.filter (fun w => w.model.three && w.model.geometry) =
    [batch03Witnesses[0]!, batch03Witnesses[1]!, batch03Witnesses[2]!, batch03Witnesses[3]!, batch03Witnesses[4]!, batch03Witnesses[5]!,
    batch03Witnesses[6]!, batch03Witnesses[7]!, batch03Witnesses[8]!, batch03Witnesses[10]!, batch03Witnesses[12]!, batch03Witnesses[13]!,
    batch03Witnesses[14]!, batch03Witnesses[15]!, batch03Witnesses[16]!, batch03Witnesses[17]!, batch03Witnesses[18]!, batch03Witnesses[19]!,
    batch03Witnesses[20]!, batch03Witnesses[21]!, batch03Witnesses[22]!, batch03Witnesses[23]!, batch03Witnesses[24]!, batch03Witnesses[25]!,
    batch03Witnesses[26]!, batch03Witnesses[27]!, batch03Witnesses[29]!, batch03Witnesses[30]!, batch03Witnesses[31]!, batch03Witnesses[32]!,
    batch03Witnesses[33]!, batch03Witnesses[34]!, batch03Witnesses[35]!, batch03Witnesses[36]!, batch03Witnesses[37]!, batch03Witnesses[38]!,
    batch03Witnesses[39]!, batch03Witnesses[40]!, batch03Witnesses[41]!, batch03Witnesses[42]!, batch03Witnesses[43]!, batch03Witnesses[44]!,
    batch03Witnesses[45]!, batch03Witnesses[47]!, batch03Witnesses[48]!, batch03Witnesses[49]!, batch03Witnesses[50]!, batch03Witnesses[51]!,
    batch03Witnesses[52]!, batch03Witnesses[53]!, batch03Witnesses[55]!, batch03Witnesses[56]!, batch03Witnesses[57]!, batch03Witnesses[58]!,
    batch03Witnesses[59]!, batch03Witnesses[60]!, batch03Witnesses[61]!, batch03Witnesses[62]!, batch03Witnesses[63]!, batch03Witnesses[64]!,
    batch03Witnesses[66]!, batch03Witnesses[68]!, batch03Witnesses[69]!, batch03Witnesses[70]!, batch03Witnesses[72]!, batch03Witnesses[73]!,
    batch03Witnesses[75]!, batch03Witnesses[76]!, batch03Witnesses[78]!, batch03Witnesses[80]!, batch03Witnesses[81]!, batch03Witnesses[82]!,
    batch03Witnesses[85]!, batch03Witnesses[86]!, batch03Witnesses[87]!, batch03Witnesses[88]!, batch03Witnesses[89]!, batch03Witnesses[91]!,
    batch03Witnesses[97]!] := by rfl

theorem packet03 : ThreeFactorPacket batch03Witnesses := by
  intro w hw ht
  cases hg : w.model.geometry with
  | false => exact Fast.part03.2.2 w (List.mem_filter.mpr ⟨hw, by simp [Fast.selected, ht, hg]⟩)
  | true =>
    have cover : ∀ v ∈ batch03Witnesses.toList.filter (fun u => u.model.three && u.model.geometry), PositiveResidual v := by
      rw [geometry_03]
      simp only [List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true, and_true]
      exact ⟨FivePointMonotone.Solutions.Orders.Batches.Ordinary.free03_first, geometry03_1, FivePointMonotone.Solutions.Orders.Batches.Ordinary.free03_second, geometry03_3, geometry03_4,
    geometry03_5, geometry03_6, geometry03_7, geometry03_8, geometry03_10,
    geometry03_12, geometry03_13, geometry03_14, geometry03_15, geometry03_16,
    geometry03_17, geometry03_18, geometry03_19, geometry03_20, geometry03_21,
    geometry03_22, geometry03_23, geometry03_24, geometry03_25, geometry03_26,
    geometry03_27, geometry03_29, geometry03_30, geometry03_31, geometry03_32,
    geometry03_33, geometry03_34, geometry03_35, geometry03_36, geometry03_37,
    geometry03_38, geometry03_39, geometry03_40, geometry03_41, geometry03_42,
    geometry03_43, geometry03_44, geometry03_45, geometry03_47, geometry03_48,
    geometry03_49, geometry03_50, geometry03_51, geometry03_52, geometry03_53,
    geometry03_55, geometry03_56, geometry03_57, geometry03_58, geometry03_59,
    geometry03_60, geometry03_61, geometry03_62, geometry03_63, geometry03_64,
    geometry03_66, geometry03_68, geometry03_69, geometry03_70, geometry03_72,
    geometry03_73, geometry03_75, geometry03_76, geometry03_78, geometry03_80,
    geometry03_81, geometry03_82, geometry03_85, FivePointMonotone.Solutions.Orders.Batches.withSlackRow, geometry03_87,
    geometry03_88, geometry03_89, geometry03_91, geometry03_97⟩
    exact cover w (List.mem_filter.mpr ⟨hw, by simp [ht, hg]⟩)

end FivePointMonotone.Solutions.Orders.B02.Complete
