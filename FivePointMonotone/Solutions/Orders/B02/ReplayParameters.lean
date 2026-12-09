import FivePointMonotone.Solutions.Orders.B02.PackedCases

namespace FivePointMonotone.Solutions.Orders.Batches.Packed

open Triple OrderCertificate Fast.Chunks

/--
Plan a replay from exactly the products used by the packed accumulator.
The width is the smallest positive exponent with $2M < 2^b$, where $M$
is the sum of the absolute products. Segment budgets depend on rows and
products, and are common to all packets.
-/
private def replayParameters (m : Model) (weights : Array Entry) :
    Option (Nat × Array Nat) := do
  let idx := table (nested m.allowed)
  let rows := Planes.eqs m idx.get? ++ Planes.ineqs m idx.get?
  let mut mass := 0
  let mut cutEnds := #[]
  let mut products := 0
  let mut rowCount := 0
  for i in [:weights.size] do
    let (rowIndex, multiplier) := weights[i]!
    let row ← rows[rowIndex]?
    let rowProducts := row.size
    if rowCount > 0 && (rowCount >= 128 || products + rowProducts > 8192) then
      cutEnds := cutEnds.push i
      products := 0
      rowCount := 0
    mass := row.foldl (fun acc entry => acc + (multiplier * entry.2).natAbs) mass
    products := products + rowProducts
    rowCount := rowCount + 1
  if !cutEnds.isEmpty then
    cutEnds := cutEnds.push weights.size
  return (Nat.log2 (2 * mass) + 1, cutEnds)

open Lean Elab Command in
elab "geometric_case_auto " out:ident " from " ws:ident j:num
    " axes " js:term:max " claims " k:num universal:(&"universal")? interior:(&"interior")? : command => do
  let (model, weights) ← liftTermElabM do Hints.input ws j.getNat
  let some (bitWidth, endsAt) := replayParameters model weights
    | throwErrorAt j "could not plan the packed replay"
  let width := Syntax.mkNumLit (toString bitWidth)
  let cutLiterals := endsAt.map fun cut => Syntax.mkNumLit (toString cut)
  -- The existing elaborator checks all checkpoint equalities and the final signs.
  if universal.isSome then
    elabCommand (← `(geometric_case $out from $ws $j bits $width axes $js claims $k cuts [$cutLiterals,*] universal))
  else if interior.isSome then
    elabCommand (← `(geometric_case $out from $ws $j bits $width axes $js claims $k cuts [$cutLiterals,*] interior))
  else
    elabCommand (← `(geometric_case $out from $ws $j bits $width axes $js claims $k cuts [$cutLiterals,*]))

end FivePointMonotone.Solutions.Orders.Batches.Packed
