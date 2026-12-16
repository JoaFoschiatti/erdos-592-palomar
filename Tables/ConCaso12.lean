module

public import Tables.ProCaso12N2
public import Tables.ProCaso12N3
public import Tables.LigaCaso12

@[expose] public section

open Particion592.Nucleo
namespace Particion592.Nucleo.Caso12
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def conjuntoP : Banco := (Coleccion.rama pg2Banco pg3Banco)
noncomputable def universal : Mundo := completar baseL bancosL [pg2extra,pg3extra]

private theorem pronto : Muerto universal := muerto (by decide +kernel)

private theorem verificados : Acredita (Excepcion universal columnas) conjuntoP :=
  (acreditar (pg2Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg3Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))

#trasladar conjuntoP condiciones ordenP ".lake/build/certificates/datos/P12.cam" ".lake/build/certificates/datos/R12.perfiles"

theorem casoResuelto : Resuelto universal columnas :=
  concluido refutacion (certificaL (ampliar _ _ _)) (ordenP _ verificados)

end Particion592.Nucleo.Caso12
