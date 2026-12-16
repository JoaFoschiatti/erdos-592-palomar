module

public import Tables.ProCaso14N6
public import Tables.ProCaso14N7
public import Tables.LigaCaso14

@[expose] public section

open Particion592.Nucleo
namespace Particion592.Nucleo.Caso14
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def conjuntoP : Banco := (Coleccion.rama pg6Banco pg7Banco)
noncomputable def universal : Mundo := completar baseL bancosL [pg6extra,pg7extra]

private theorem pronto : Muerto universal := muerto (by decide +kernel)

private theorem verificados : Acredita (Excepcion universal columnas) conjuntoP :=
  (acreditar (pg6Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg7Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))

#trasladar conjuntoP condiciones ordenP ".lake/build/certificates/datos/P14.cam" ".lake/build/certificates/datos/R14.perfiles"

theorem casoResuelto : Resuelto universal columnas :=
  concluido refutacion (certificaL (ampliar _ _ _)) (ordenP _ verificados)

end Particion592.Nucleo.Caso14
