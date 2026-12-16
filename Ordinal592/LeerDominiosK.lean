module

public import Ordinal592.CabecerasK

@[expose] public section

open Lean Elab Term
namespace Particion592.Nucleo.Generar
meta section
def ventana : Entrada Expr := return mkApp2 (mkConst ``Ventana.mk) (← pqt) (← terna)
def molde : Entrada Expr :=
  return mkApp5 (mkConst ``Molde.mk) (← pqt) (← lit) (← lit) (← terna) (← lit)
def moldes : Entrada Expr := do
  let n ← breve
  let mut l := []
  for _ in [:n] do l := (← molde)::l
  return lista ``Molde l.reverse

elab "tomaVentana% " file:str : term => leer file.getString ventana
elab "tomaMoldes% " file:str : term => leer file.getString moldes

end
end Particion592.Nucleo.Generar
