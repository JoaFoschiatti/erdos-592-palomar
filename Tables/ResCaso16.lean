module

public import Ordinal592.EmitirK

@[expose] public section

/-! # Deducción de la cláusula vacía en el caso 17 -/
open Particion592.Nucleo
namespace Particion592.Nucleo.Caso16
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

noncomputable def iniciales : Banco := tomaBanco% ".lake/build/certificates/datos/R16.locales"
noncomputable def condiciones : Banco := tomaBanco% ".lake/build/certificates/datos/R16.perfiles"
noncomputable def bancoTotal : Banco := .rama iniciales condiciones

#certificar_cadenas bancoTotal conflicto ".lake/build/certificates/datos/R16.prueba"

theorem refutacion : Sigue bancoTotal 0 := conflicto

end Particion592.Nucleo.Caso16
