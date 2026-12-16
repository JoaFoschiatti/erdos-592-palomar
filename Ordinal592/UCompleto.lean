module

public import Ordinal592.UComun
public import Ordinal592.UDirectas
public import Tables.UDom0
public import Tables.UDom1
public import Tables.UDom2
public import Tables.UDom3
public import Tables.UDom4
public import Tables.UDom5
public import Tables.UDom6
public import Tables.UDom7
public import Tables.UDom8
public import Tables.UDom9
public import Tables.UDom10
public import Tables.UDom11
public import Tables.UDom12
public import Tables.UDom13
public import Tables.UDom14
public import Tables.UDom15
public import Tables.UDom16
public import Tables.UDom17
public import Tables.UDom18
public import Tables.UDom19

@[expose] public section

/-!
# Cobertura de todas las palabras impares

Los primeros cincuenta dominios se tratan por restas de perfiles
individuales. Los veinte siguientes se cubren con productos de lenguajes.
Se han verificado también las restas finales y la reflexión.
-/
namespace Particion592.Nucleo.Superior
set_option maxHeartbeats 3000000
set_option maxRecDepth 65536

theorem setenta : Cubiertas maestro Final.p.b 70 := by
  intro i hi
  by_cases d : i<50
  · exact casosDirectos i d
  have f : i=50 ∨ i=51 ∨ i=52 ∨ i=53 ∨ i=54 ∨ i=55 ∨ i=56 ∨ i=57 ∨ i=58 ∨ i=59 ∨ i=60 ∨ i=61 ∨ i=62 ∨ i=63 ∨ i=64 ∨ i=65 ∨ i=66 ∨ i=67 ∨ i=68 ∨ i=69 := by omega
  rcases f with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact cubre0
  · exact cubre1
  · exact cubre2
  · exact cubre3
  · exact cubre4
  · exact cubre5
  · exact cubre6
  · exact cubre7
  · exact cubre8
  · exact cubre9
  · exact cubre10
  · exact cubre11
  · exact cubre12
  · exact cubre13
  · exact cubre14
  · exact cubre15
  · exact cubre16
  · exact cubre17
  · exact cubre18
  · exact cubre19

theorem cubre_todas : Verificador.Exhaustivo 15 := totalidad setenta

end Particion592.Nucleo.Superior
