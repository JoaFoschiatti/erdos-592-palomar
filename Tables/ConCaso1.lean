module

public import Tables.ProCaso1N2
public import Tables.LigaCaso1

@[expose] public section

open Particion592.Nucleo
namespace Particion592.Nucleo.Caso1
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def conjuntoP : Banco := pg2Banco
noncomputable def universal : Mundo := completar baseL bancosL [pg2extra]

private theorem pronto : Muerto universal := muerto (by decide +kernel)

private theorem verificados : Acredita (Excepcion universal columnas) conjuntoP :=
  (pg2Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)

#trasladar conjuntoP condiciones ordenP ".lake/build/certificates/datos/P1.cam" ".lake/build/certificates/datos/R1.perfiles"

theorem casoResuelto : Resuelto universal columnas :=
  concluido refutacion (certificaL (ampliar _ _ _)) (ordenP _ verificados)

end Particion592.Nucleo.Caso1
