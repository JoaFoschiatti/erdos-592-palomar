module

public import Lean
public import Ordinal592.EnrutadoK
public meta import Lean

@[expose] public section

/-!
# Carga de numerales candidatos

Las rutinas de este módulo producen expresiones de Lean. Los teoremas
verifican las igualdades que se necesitan sobre los numerales leídos.
-/
open Lean
namespace Particion592.Nucleo.Generar

/-- Eight limbs in little-endian order, recombined by a balanced tree.
The limbs in certificate terms have at most w bits each. All reductions
are ordinary kernel reductions of bitwise union and left shift. -/
def pack8 (w a b c d e f g h : Nat) : Nat :=
  let ab := Nat.lor a (Nat.shiftLeft b w)
  let cd := Nat.lor c (Nat.shiftLeft d w)
  let ef := Nat.lor e (Nat.shiftLeft f w)
  let gh := Nat.lor g (Nat.shiftLeft h w)
  let left := Nat.lor ab (Nat.shiftLeft cd (2*w))
  let right := Nat.lor ef (Nat.shiftLeft gh (2*w))
  Nat.lor left (Nat.shiftLeft right (4*w))

meta section
abbrev Entrada := StateM (ByteArray × Nat)

def breve : Entrada Nat := do
  let (b,i) ← get
  set (b,i+4)
  return b[i]!.toNat ||| (b[i+1]!.toNat <<< 8) |||
    (b[i+2]!.toNat <<< 16) ||| (b[i+3]!.toNat <<< 24)

def entero (b : ByteArray) (i n : Nat) : Nat :=
  if n<8 then
    (List.range n).foldr (fun j x => (x <<< 8) ||| b[i+j]!.toNat) 0
  else if n=8 then (b.extract i (i+8)).toUInt64LE!.toNat
  else
    let k := n/16*8 + (if n<16 then 8 else 0)
    entero b i k ||| (entero b (i+k) (n-k) <<< (8*k))
termination_by n
decreasing_by all_goals split <;> omega

def largo : Entrada Nat := do
  let n ← breve
  let (b,i) ← get
  set (b,i+n)
  return entero b i n

/-- Share the shift tree across groups of eight limbs. A single application
of pack8 replaces seven explicit binary combinations in the export. The
leaves stay small for the decimal conversions in leanexport and Comparator. -/
partial def numeral (n : Nat) : Expr := Id.run do
  let bits := n.log2
  if bits < 2048 then return mkRawNatLit n
  let mut w := 2048
  while 8*w ≤ bits do w := 8*w
  let mut args := #[mkRawNatLit w]
  let mut rest := n
  for _ in [:8] do
    let hi := rest >>> w
    let lo := rest - (hi <<< w)
    args := args.push (numeral lo)
    rest := hi
  return mkAppN (mkConst ``pack8) args

def lit : Entrada Expr := return numeral (← largo)
def pqt : Entrada Expr := return mkRawNatLit (← breve)

def lista (ty : Name) (l : List Expr) : Expr :=
  l.foldr (fun a t => mkApp3 (mkConst ``List.cons [.zero]) (mkConst ty) a t)
    (mkApp (mkConst ``List.nil [.zero]) (mkConst ty))

def red (d : Nat) : Entrada Expr := do
  let n ← breve
  let mut gs := []
  for _ in [:n] do
    gs := (mkApp3 (mkConst ``Giro.mk) (← pqt) (← lit) (← lit)) :: gs
  return mkApp2 (mkConst ``Red.mk) (mkRawNatLit d) (lista ``Giro gs.reverse)

def leer {α : Type} (path : String) (op : Entrada α) : IO α := do
  let b ← IO.FS.readBinFile path
  let (r,(_,k)) := op.run (b,0)
  if k != b.size then throw (IO.userError "Tamaño incorrecto de los datos")
  return r

end
end Particion592.Nucleo.Generar
