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

/-- Encode large witnesses as balanced shifts and bitwise unions.
The default exporter represents literals in decimal. Keeping individual
literals small avoids quadratic conversion of multi-megabit numerals. -/
partial def numeral (n : Nat) : Expr :=
  if n.log2 < 2048 then mkRawNatLit n else
    -- Align subtrees so that repeated rows share the same expressions.
    let k := (n.log2 / 2048 + 1) / 2 * 2048
    let top := n >>> k
    let low := n - (top <<< k)
    let shifted := mkApp2 (mkConst ``Nat.shiftLeft) (numeral top) (mkRawNatLit k)
    if low == 0 then shifted else mkApp2 (mkConst ``Nat.lor) shifted (numeral low)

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
