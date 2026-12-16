module

public import Tables.ProCaso15N8
public import Tables.ProCaso15N9
public import Tables.LigaCaso15

@[expose] public section

open Particion592.Nucleo
namespace Particion592.Nucleo.Caso15
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def conjuntoP : Banco := (Coleccion.rama pg8Banco pg9Banco)
noncomputable def universal : Mundo := completar baseL bancosL [pg8extra,pg9extra]

private theorem pronto : Muerto universal := muerto (by decide +kernel)

private theorem verificados : Acredita (Excepcion universal columnas) conjuntoP :=
  (acreditar (pg8Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg9Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))

#trasladar conjuntoP condiciones ordenP ".lake/build/certificates/datos/P15.cam" ".lake/build/certificates/datos/R15.perfiles"

theorem casoResuelto : Resuelto universal columnas :=
  concluido refutacion (certificaL (ampliar _ _ _)) (ordenP _ verificados)

end Particion592.Nucleo.Caso15
