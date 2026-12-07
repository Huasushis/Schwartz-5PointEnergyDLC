import FivePointMonotone.TaskStatements.Coverage

namespace FivePointMonotone.OrderCertificate

/-- The three-factor proof for one of the existing certificate packets. -/
def ThreeFactorPacket (ws : Array Witness) : Prop :=
  ∀ w ∈ ws.toList, w.model.three = true → PositiveResidual w

/-- The fourteen existing packet proofs, ready for final assembly. -/
structure ThreeFactorPackets : Prop where
  part01 : ThreeFactorPacket batch01Witnesses
  part02 : ThreeFactorPacket batch02Witnesses
  part03 : ThreeFactorPacket batch03Witnesses
  part04 : ThreeFactorPacket batch04Witnesses
  part05 : ThreeFactorPacket batch05Witnesses
  part06 : ThreeFactorPacket batch06Witnesses
  part07 : ThreeFactorPacket batch07Witnesses
  part08 : ThreeFactorPacket batch08Witnesses
  part09 : ThreeFactorPacket batch09Witnesses
  part10 : ThreeFactorPacket batch10Witnesses
  part11 : ThreeFactorPacket batch11Witnesses
  part12 : ThreeFactorPacket batch12Witnesses
  part13 : ThreeFactorPacket batch13Witnesses
  part14 : ThreeFactorPacket batch14Witnesses

theorem residuals_from_packets (packets : ThreeFactorPackets) : ThreeFactorResiduals := by
  simp only [ThreeFactorResiduals, batchParts, List.forall_mem_cons, List.not_mem_nil,
    false_implies, implies_true, and_true]
  exact ⟨packets.part01, packets.part02, packets.part03, packets.part04, packets.part05,
    packets.part06, packets.part07, packets.part08, packets.part09, packets.part10,
    packets.part11, packets.part12, packets.part13, packets.part14⟩

/-- Instantiate `accept` with the existing `b02_conditional` theorem. -/
theorem b02_from_packets (accept : ThreeFactorResiduals → AllBatchesAccepted)
    (packets : ThreeFactorPackets) : AllBatchesAccepted :=
  accept (residuals_from_packets packets)

end FivePointMonotone.OrderCertificate
