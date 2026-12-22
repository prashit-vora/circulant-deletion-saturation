import Functions
open Seven.Fast

-- Cross-check the entire order-by-order partition against lower.cpp.
def main : IO Unit := do
  IO.println "order masks forbidden fails_deletion witnesses"
  let mut total := 0
  for n in [7:40] do
    let limit : Nat := 2^(n/2)
    let mut bad := 0
    let mut hits := 0
    for b in [1:limit] do
      let a := base n b
      let outside := (bit n - 1) &&& ~~~(a ||| 1)
      if clique n a outside 6 then bad := bad + 1
      else if passes n b then hits := hits + 1
    total := total + limit - 1
    IO.println s!"{n} {limit-1} {bad} {limit-1-bad-hits} {hits}"
    if hits != 0 then throw (IO.userError "smaller witness found")
  if !passes 40 541683 then throw (IO.userError "positive control failed")
  IO.println s!"Excluded {total} masks. Positive control 40 541683 passed."
