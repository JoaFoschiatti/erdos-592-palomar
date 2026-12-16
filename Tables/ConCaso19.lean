module

public import Tables.ProCaso19N9
public import Tables.ProCaso19N10
public import Tables.ProCaso19N11
public import Tables.ProCaso19N12
public import Tables.ProCaso19N13
public import Tables.ProCaso19N14
public import Tables.LigaCaso19

@[expose] public section

open Particion592.Nucleo
namespace Particion592.Nucleo.Caso19
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def conjuntoP : Banco := (Coleccion.rama (Coleccion.rama pg9Banco (Coleccion.rama pg10Banco pg11Banco)) (Coleccion.rama pg12Banco (Coleccion.rama pg13Banco pg14Banco)))
noncomputable def universal : Mundo := completar baseL bancosL [pg9extra,pg10extra,pg11extra,pg12extra,pg13extra,pg14extra]

private theorem pronto : Muerto universal := muerto (by decide +kernel)

private theorem verificados : Acredita (Excepcion universal columnas) conjuntoP :=
  (acreditar (acreditar (pg9Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (acreditar (pg10Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg11Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))) (acreditar (pg12Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (acreditar (pg13Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg14Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))))

#trasladar conjuntoP condiciones ordenP ".lake/build/certificates/datos/P19.cam" ".lake/build/certificates/datos/R19.perfiles"

theorem casoResuelto : Resuelto universal columnas :=
  concluido refutacion (certificaL (ampliar _ _ _)) (ordenP _ verificados)

end Particion592.Nucleo.Caso19
