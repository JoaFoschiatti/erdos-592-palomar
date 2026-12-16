module

public import Tables.ProCaso16N3
public import Tables.ProCaso16N4
public import Tables.LigaCaso16

@[expose] public section

open Particion592.Nucleo
namespace Particion592.Nucleo.Caso16
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def conjuntoP : Banco := (Coleccion.rama pg3Banco pg4Banco)
noncomputable def universal : Mundo := completar baseL bancosL [pg3extra,pg4extra]

private theorem pronto : Muerto universal := muerto (by decide +kernel)

private theorem verificados : Acredita (Excepcion universal columnas) conjuntoP :=
  (acreditar (pg3Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg4Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))

#trasladar conjuntoP condiciones ordenP ".lake/build/certificates/datos/P16.cam" ".lake/build/certificates/datos/R16.perfiles"

theorem casoResuelto : Resuelto universal columnas :=
  concluido refutacion (certificaL (ampliar _ _ _)) (ordenP _ verificados)

end Particion592.Nucleo.Caso16
