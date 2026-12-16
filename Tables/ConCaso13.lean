module

public import Tables.ProCaso13N3
public import Tables.LigaCaso13

@[expose] public section

open Particion592.Nucleo
namespace Particion592.Nucleo.Caso13
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def conjuntoP : Banco := pg3Banco
noncomputable def universal : Mundo := completar baseL bancosL [pg3extra]

private theorem pronto : Muerto universal := muerto (by decide +kernel)

private theorem verificados : Acredita (Excepcion universal columnas) conjuntoP :=
  (pg3Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)

#trasladar conjuntoP condiciones ordenP ".lake/build/certificates/datos/P13.cam" ".lake/build/certificates/datos/R13.perfiles"

theorem casoResuelto : Resuelto universal columnas :=
  concluido refutacion (certificaL (ampliar _ _ _)) (ordenP _ verificados)

end Particion592.Nucleo.Caso13
