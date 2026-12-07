import Bench.GeometryCases
import FivePointMonotone.Solutions.Orders.B02.Complete.P01G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P02G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P04G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P05G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P06G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P07G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P08G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P09G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P10G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P11G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P12G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P12G02
import FivePointMonotone.Solutions.Orders.B02.Complete.P13G01
import FivePointMonotone.Solutions.Orders.B02.Complete.P14G01
import FivePointMonotone.Solutions.Orders.B02.Guards
import FivePointMonotone.Solutions.Orders.B02.Ordinary.Free03

namespace FivePointMonotone.Solutions.Orders.Batches.Ordinary
open OrderCertificate

set_option Elab.async false
set_option maxRecDepth 64000
set_option maxHeartbeats 96000000

/-- Reuse the checked packed residual and certify the selected support axes.
The stored checkpoint avoids a second traversal of the certificate multipliers. -/
private theorem onCutsFromCheckpoint {widthBits : Nat} {w : Witness} {old : List Nat}
    {total : Packed.Total} (supportAxes : List Nat)
    (previous : Packed.test widthBits w old = true) (visit : Packed.visit widthBits w = some total)
    (positive : (supportAxes.all fun i => i < 10 * (Triple.nested w.model.allowed).size &&
      0 < Packed.digit (Packed.base widthBits) total.net i) = true)
    (width : Planes.width w.model ≤ 2^13) (three : w.model.three = true)
    (zeroAllowed : 0 ∈ w.model.allowed) (cover : Endpoints.coversAll w.model supportAxes = true) :
    Endpoints.OnCuts w := by
  have h : Packed.test widthBits w supportAxes = true := by
    simp only [Packed.test, visit, Option.any_some, Packed.valid, Bool.and_eq_true]
      at previous ⊢
    exact ⟨previous.1, positive⟩
  exact Endpoints.onCuts three zeroAllowed (Packed.checked width h) cover

/- Resolve an existing private checkpoint emitted by `geometric_case`. -/
open Lean in
local elab "saved% " mod:ident decl:ident : term =>
  return .const (mkPrivateNameCore mod.getId decl.getId) []

open Lean Elab Command in
local elab "archived_cut " name:ident " from " ws:ident index:num " bits " widthBits:num
    " axes " axisHints:term:max " using " mod:ident decl:ident stop:num : command => do
  let saved (suffix : String) := mkIdent (decl.getId.appendAfter suffix)
  let last := s!"{stop.getNat}"
  let packed := saved s!"_total_{last}"
  let full := saved s!"_full_{last}"
  let check := saved "_arithmetic"
  let w ← `($ws[$index]!)
  elabCommand (← `(private theorem $name : Endpoints.OnCuts $w := by
    have visit : Packed.visit $widthBits $w = some (saved% $mod $packed) :=
      Packed.done (by decide +kernel) (saved% $mod $full)
    exact onCutsFromCheckpoint $axisHints (saved% $mod $check) visit
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel)))

archived_cut free01_0_onCuts from batch01Witnesses 0 bits 136 axes [4150]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P01G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry01_0 484

archived_cut free01_1_onCuts from batch01Witnesses 1 bits 104 axes [2650]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P01G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry01_1 360

archived_cut free01_2_onCuts from batch01Witnesses 2 bits 97 axes [2249]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P01G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry01_2 287

archived_cut free01_6_onCuts from batch01Witnesses 6 bits 53 axes [1939]
  using Bench.GeometryCases FivePointMonotone.Solutions.Orders.Batches.certfreeOrder 215

archived_cut free02_0_onCuts from batch02Witnesses 0 bits 138 axes [230, 680, 21, 900, 1130, 62, 74, 87, 90, 101, 110, 121, 130, 140, 150, 160, 170, 180, 190, 3480, 211, 220]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P02G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry02_0 468

archived_cut free02_2_onCuts from batch02Witnesses 2 bits 76 axes [2650]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P02G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry02_2 265

archived_cut free04_0_onCuts from batch04Witnesses 0 bits 102 axes [4150]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P04G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry04_0 386

archived_cut free04_1_onCuts from batch04Witnesses 1 bits 139 axes [160, 21, 480, 640, 800, 61, 71, 80, 90, 100, 110, 120, 130, 140, 2020]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P04G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry04_1 423

archived_cut free05_0_onCuts from batch05Witnesses 0 bits 104 axes [0]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P05G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry05_0 483

archived_cut free05_2_onCuts from batch05Witnesses 2 bits 147 axes [1740]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P05G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry05_2 420

archived_cut free06_0_onCuts from batch06Witnesses 0 bits 112 axes [4150]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P06G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry06_0 349

archived_cut free06_2_onCuts from batch06Witnesses 2 bits 108 axes [2650]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P06G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry06_2 307

archived_cut free07_0_onCuts from batch07Witnesses 0 bits 101 axes [4150]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P07G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry07_0 348

archived_cut free08_0_onCuts from batch08Witnesses 0 bits 154 axes [3230]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P08G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry08_0 491

archived_cut free08_1_onCuts from batch08Witnesses 1 bits 119 axes [2469]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P08G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry08_1 360

archived_cut free08_2_onCuts from batch08Witnesses 2 bits 121 axes [2070]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P08G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry08_2 373

archived_cut free09_0_onCuts from batch09Witnesses 0 bits 130 axes [3230]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P09G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry09_0 430

archived_cut free09_1_onCuts from batch09Witnesses 1 bits 108 axes [170, 500, 21, 660, 51, 62, 1150, 80, 90, 100, 110, 120, 130, 2160, 150, 160]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P09G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry09_1 402

archived_cut free09_2_onCuts from batch09Witnesses 2 bits 110 axes [2650]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P09G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry09_2 331

archived_cut free10_0_onCuts from batch10Witnesses 0 bits 133 axes [3230]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P10G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry10_0 404

archived_cut free10_1_onCuts from batch10Witnesses 1 bits 117 axes [3230]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P10G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry10_1 333

archived_cut free10_2_onCuts from batch10Witnesses 2 bits 124 axes [2650]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P10G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry10_2 347

archived_cut free11_0_onCuts from batch11Witnesses 0 bits 146 axes [2659]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P11G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry11_0 486

archived_cut free11_1_onCuts from batch11Witnesses 1 bits 117 axes [2469]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P11G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry11_1 371

archived_cut free12_0_onCuts from batch12Witnesses 0 bits 126 axes [3230]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P12G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry12_0 391

archived_cut free12_2_onCuts from batch12Witnesses 2 bits 111 axes [2650]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P12G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry12_2 334

archived_cut free12_14_onCuts from batch12Witnesses 14 bits 69 axes [1660]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P12G02 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry12_14 198

archived_cut free13_0_onCuts from batch13Witnesses 0 bits 91 axes [3600]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P13G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry13_0 354

archived_cut free13_1_onCuts from batch13Witnesses 1 bits 94 axes [3230]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P13G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry13_1 365

archived_cut free13_2_onCuts from batch13Witnesses 2 bits 84 axes [3230]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P13G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry13_2 280

archived_cut free14_0_onCuts from batch14Witnesses 0 bits 156 axes [2650]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P14G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry14_0 474

archived_cut free14_1_onCuts from batch14Witnesses 1 bits 161 axes [2650]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P14G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry14_1 467

archived_cut free14_2_onCuts from batch14Witnesses 2 bits 116 axes [2650]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P14G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry14_2 309

archived_cut free14_3_onCuts from batch14Witnesses 3 bits 143 axes [131, 260, 390, 41, 640, 760, 71, 80, 91, 100, 110, 1420]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P14G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry14_3 380

archived_cut free14_4_onCuts from batch14Witnesses 4 bits 74 axes [1959]
  using FivePointMonotone.Solutions.Orders.B02.Complete.P14G01 FivePointMonotone.Solutions.Orders.B02.Complete.local_geometry14_4 249

private lemma exactList01 : selected false batch01Witnesses = [
    batch01Witnesses[0]!, batch01Witnesses[1]!, batch01Witnesses[2]!, batch01Witnesses[6]!] := by rfl

private theorem free01_onCuts : ∀ w ∈ selected false batch01Witnesses, Endpoints.OnCuts w := by
  rw [exactList01]
  simp only [List.forall_mem_cons,List.not_mem_nil,false_implies,implies_true,and_true]
  exact ⟨free01_0_onCuts, free01_1_onCuts, free01_2_onCuts, free01_6_onCuts⟩

private lemma exactList02 : selected false batch02Witnesses = [
    batch02Witnesses[0]!, batch02Witnesses[2]!] := by rfl

private theorem free02_onCuts : ∀ w ∈ selected false batch02Witnesses, Endpoints.OnCuts w := by
  rw [exactList02]
  simp only [List.forall_mem_cons,List.not_mem_nil,false_implies,implies_true,and_true]
  exact ⟨free02_0_onCuts, free02_2_onCuts⟩

private lemma exactList04 : selected false batch04Witnesses = [
    batch04Witnesses[0]!, batch04Witnesses[1]!] := by rfl

private theorem free04_onCuts : ∀ w ∈ selected false batch04Witnesses, Endpoints.OnCuts w := by
  rw [exactList04]
  simp only [List.forall_mem_cons,List.not_mem_nil,false_implies,implies_true,and_true]
  exact ⟨free04_0_onCuts, free04_1_onCuts⟩

private lemma exactList05 : selected false batch05Witnesses = [
    batch05Witnesses[0]!, batch05Witnesses[2]!] := by rfl

private theorem free05_onCuts : ∀ w ∈ selected false batch05Witnesses, Endpoints.OnCuts w := by
  rw [exactList05]
  simp only [List.forall_mem_cons,List.not_mem_nil,false_implies,implies_true,and_true]
  exact ⟨free05_0_onCuts, free05_2_onCuts⟩

private lemma exactList06 : selected false batch06Witnesses = [
    batch06Witnesses[0]!, batch06Witnesses[2]!] := by rfl

private theorem free06_onCuts : ∀ w ∈ selected false batch06Witnesses, Endpoints.OnCuts w := by
  rw [exactList06]
  simp only [List.forall_mem_cons,List.not_mem_nil,false_implies,implies_true,and_true]
  exact ⟨free06_0_onCuts, free06_2_onCuts⟩

private lemma exactList07 : selected false batch07Witnesses = [
    batch07Witnesses[0]!] := by rfl

private theorem free07_onCuts : ∀ w ∈ selected false batch07Witnesses, Endpoints.OnCuts w := by
  rw [exactList07]
  simp only [List.forall_mem_cons,List.not_mem_nil,false_implies,implies_true,and_true]
  exact free07_0_onCuts

private lemma exactList08 : selected false batch08Witnesses = [
    batch08Witnesses[0]!, batch08Witnesses[1]!, batch08Witnesses[2]!] := by rfl

private theorem free08_onCuts : ∀ w ∈ selected false batch08Witnesses, Endpoints.OnCuts w := by
  rw [exactList08]
  simp only [List.forall_mem_cons,List.not_mem_nil,false_implies,implies_true,and_true]
  exact ⟨free08_0_onCuts, free08_1_onCuts, free08_2_onCuts⟩

private lemma exactList09 : selected false batch09Witnesses = [
    batch09Witnesses[0]!, batch09Witnesses[1]!, batch09Witnesses[2]!] := by rfl

private theorem free09_onCuts : ∀ w ∈ selected false batch09Witnesses, Endpoints.OnCuts w := by
  rw [exactList09]
  simp only [List.forall_mem_cons,List.not_mem_nil,false_implies,implies_true,and_true]
  exact ⟨free09_0_onCuts, free09_1_onCuts, free09_2_onCuts⟩

private lemma exactList10 : selected false batch10Witnesses = [
    batch10Witnesses[0]!, batch10Witnesses[1]!, batch10Witnesses[2]!] := by rfl

private theorem free10_onCuts : ∀ w ∈ selected false batch10Witnesses, Endpoints.OnCuts w := by
  rw [exactList10]
  simp only [List.forall_mem_cons,List.not_mem_nil,false_implies,implies_true,and_true]
  exact ⟨free10_0_onCuts, free10_1_onCuts, free10_2_onCuts⟩

private lemma exactList11 : selected false batch11Witnesses = [
    batch11Witnesses[0]!, batch11Witnesses[1]!] := by rfl

private theorem free11_onCuts : ∀ w ∈ selected false batch11Witnesses, Endpoints.OnCuts w := by
  rw [exactList11]
  simp only [List.forall_mem_cons,List.not_mem_nil,false_implies,implies_true,and_true]
  exact ⟨free11_0_onCuts, free11_1_onCuts⟩

private lemma exactList12 : selected false batch12Witnesses = [
    batch12Witnesses[0]!, batch12Witnesses[2]!, batch12Witnesses[14]!] := by rfl

private theorem free12_onCuts : ∀ w ∈ selected false batch12Witnesses, Endpoints.OnCuts w := by
  rw [exactList12]
  simp only [List.forall_mem_cons,List.not_mem_nil,false_implies,implies_true,and_true]
  exact ⟨free12_0_onCuts, free12_2_onCuts, free12_14_onCuts⟩

private lemma exactList13 : selected false batch13Witnesses = [
    batch13Witnesses[0]!, batch13Witnesses[1]!, batch13Witnesses[2]!] := by rfl

private theorem free13_onCuts : ∀ w ∈ selected false batch13Witnesses, Endpoints.OnCuts w := by
  rw [exactList13]
  simp only [List.forall_mem_cons,List.not_mem_nil,false_implies,implies_true,and_true]
  exact ⟨free13_0_onCuts, free13_1_onCuts, free13_2_onCuts⟩

private lemma exactList14 : selected false batch14Witnesses = [
      batch14Witnesses[0]!, batch14Witnesses[1]!, batch14Witnesses[2]!, batch14Witnesses[3]!,
      batch14Witnesses[4]!] := by rfl

private theorem free14_onCuts : ∀ w ∈ selected false batch14Witnesses, Endpoints.OnCuts w := by
  rw [exactList14]
  simp only [List.forall_mem_cons,List.not_mem_nil,false_implies,implies_true,and_true]
  exact ⟨free14_0_onCuts, free14_1_onCuts, free14_2_onCuts, free14_3_onCuts, free14_4_onCuts⟩

/-- All 37 witnesses work for any list of orders, provided each order
hits at least one nonempty proper prefix from its allowed masks. -/
private theorem freeOnCuts : ∀ ws ∈ batchParts, ∀ w ∈ selected false ws, Endpoints.OnCuts w := by
  simp only [batchParts,List.forall_mem_cons,List.not_mem_nil,false_implies,implies_true,and_true]
  exact ⟨free01_onCuts, free02_onCuts, free03_onCuts, free04_onCuts,
    free05_onCuts, free06_onCuts, free07_onCuts, free08_onCuts,
    free09_onCuts, free10_onCuts, free11_onCuts, free12_onCuts,
    free13_onCuts, free14_onCuts⟩

/-- The original checker also accepts new claims. It suffices that their
oriented orders are supported and have at least two distinct edge ranks.
No membership in the candidate table is needed. -/
theorem freeReuse (ws : Array Witness) (hs : ws ∈ batchParts)
    (w : Witness) (hw : w ∈ selected false ws)
    (cs : Array Claim) (ne : cs.isEmpty = false)
    (dom : ∀ p ∈ cs.toList, within w.model p = true)
    (distinct : ∀ p ∈ cs.toList, ∃ i < 10, ∃ j < 10, (oriented p)[i]! < (oriented p)[j]!) :
    approvedModel w.model = true ∧ checkWitness { w with «claims» := cs } = true := by
  have ok := (guards ws hs w (List.mem_filter.mp hw).1).1
  refine ⟨ok,(witness_iff (w := { w with «claims» := cs }) ok ne dom).mpr ?_⟩
  apply freeOnCuts ws hs w hw cs
  intro p hp
  obtain ⟨i,hi,j,hj,lt⟩ := distinct p hp
  exact Endpoints.hasCut_of_lt (Bool.and_eq_true_iff.mp (dom p hp)).2 hi hj lt

end FivePointMonotone.Solutions.Orders.Batches.Ordinary
