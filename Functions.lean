import Std
namespace Seven.Fast

@[inline] def bit (i : Nat) : UInt64 := 1 <<< i.toUInt64

def base (n b : Nat) : UInt64 := Id.run do
  let mut a : UInt64 := 0
  for i in [0:n/2] do
    if b.testBit i then a := a ||| bit (i+1) ||| bit (n-i-1)
  return a

@[inline] def adj (n : Nat) (a : UInt64) (x : Nat) : UInt64 :=
  ((a <<< x.toUInt64) ||| (a >>> (n-x).toUInt64)) &&& (bit n - 1)

-- Enumerate clique vertices in increasing order. Each loop removes
-- the least set bit. At most n iterations are needed for a subset of Fin n.
def clique (n : Nat) (a : UInt64) (s : UInt64) : Nat → Bool
  | 0 => true
  | k+1 => Id.run do
    let mut rest := s
    for _ in [0:n] do
      if rest == 0 then return false
      if k == 0 then return true
      let x : Nat := UInt64.toNat (rest ^^^ (rest &&& (rest - 1))) |>.log2
      rest := rest &&& (rest-1)
      if clique n a (rest &&& adj n a x) k then return true
    return false

def passes (n b : Nat) : Bool := Id.run do
  let a := base n b
  let outside := (bit n - 1) &&& ~~~(a ||| 1)
  for d in [1:n/2+1] do
    if a &&& bit d != 0 && !clique n a (outside &&& adj n a d) 5 then return false
  return a != 0 && !clique n a outside 6

def sweep (n : Nat) := (List.range (2^(n/2))).all fun b => !passes n b

end Seven.Fast
