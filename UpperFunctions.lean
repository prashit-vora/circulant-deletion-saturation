import Functions
namespace Seven.Fast

structure Row where
  id : Nat
  h : Nat
  n : Nat
  b : Nat
deriving Inhabited

def rows : Array Row := Id.run do
  let mut out := #[]
  for line in (include_str "certificates.txt").splitOn "\n" do
    if line != "" then
      match (line.splitOn " ").map String.toNat? with
      | [some i, some h, some n, some b] => out := out.push ⟨i,h,n,b⟩
      | _ => return #[]
  return out

def perms : Nat → List (List Nat)
  | 0 => [[]]
  | k+1 => (perms k).flatMap fun xs =>
    (List.range (k+1)).map fun i => xs.take i ++ [k] ++ xs.drop i

@[inline] def edge (i j : Nat) : Nat :=
  let v := max i j
  1 <<< (v*(v-1)/2 + min i j)

def tables : Array (Array Nat) := ((perms 7).map fun p => Id.run do
  let mut t := #[]
  for j in [0:7] do
    for i in [0:j] do
      t := t.push (edge p[i]! p[j]!)
  return t).toArray

-- Each noncomplete labeled target is assigned its unique certificate ID.
def owners : Array Nat := Id.run do
  let mut owner := Array.replicate (2^21) 0
  for r in rows do
    let mut edges := #[]
    for i in [0:21] do
      if r.h.testBit i then edges := edges.push i
    for t in tables do
      let mut g := 0
      for i in edges do g := g ||| t[i]!
      if owner[g]! != 0 && owner[g]! != r.id then return #[]
      owner := owner.set! g r.id
  return owner

-- A zero at the root is fixed by translation. Return none for a
-- forbidden copy, otherwise the union of witnessed distance bits.
def visit (owner : Array Nat) (r : Row) (a : UInt64)
    (vs : Array Nat) (start g : Nat) : Nat → Option Nat
  | 0 => Id.run do
    if owner[g]! == r.id then return none
    let mut found := 0
    for j in [1:7] do
      let d := vs[j]!
      if d > r.n/2 then break
      let e := edge 0 j
      if g &&& e != 0 && owner[g-e]! == r.id then
        found := found ||| (1 <<< (d-1))
    return some found
  | k+1 => Id.run do
    let mut found := 0
    for x in [start:r.n-k] do
      let mut next := g
      let nb := adj r.n a x
      for i in [0:vs.size] do
        if nb &&& bit vs[i]! != 0 then next := next ||| edge i vs.size
      match visit owner r a (vs.push x) (x+1) next k with
      | none => return none
      | some w => found := found ||| w
    return some found

def upper : Bool := Id.run do
  if rows.size != 1043 || tables.size != 5040 then return false
  for i in [0:rows.size] do
    let r := rows[i]!
    if r.id != 209+i || r.n < 7 || r.n > 40 || r.h >= 2^21-1 ||
        r.b == 0 || r.b >= 2^(r.n/2) then return false
  let o := owners
  if o.size != 2^21 then return false
  for h in [0:2^21-1] do
    if o[h]! == 0 then return false
  for r in rows do
    if visit o r (base r.n r.b) #[0] 1 0 6 != some r.b then return false
  return true

end Seven.Fast
