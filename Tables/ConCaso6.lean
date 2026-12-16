module

public import Tables.ProCaso6N7
public import Tables.ProCaso6N8
public import Tables.ProCaso6N9
public import Tables.ProCaso6N10
public import Tables.ProCaso6N11
public import Tables.ProCaso6N12
public import Tables.LigaCaso6

@[expose] public section

open Particion592.Nucleo
namespace Particion592.Nucleo.Caso6
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def conjuntoP : Banco := (Coleccion.rama (Coleccion.rama pg7Banco (Coleccion.rama pg8Banco pg9Banco)) (Coleccion.rama pg10Banco (Coleccion.rama pg11Banco pg12Banco)))
noncomputable def universal : Mundo := completar baseL bancosL [pg7extra,pg8extra,pg9extra,pg10extra,pg11extra,pg12extra]

private theorem pronto : Muerto universal := muerto (by decide +kernel)

private theorem verificados : Acredita (Excepcion universal columnas) conjuntoP :=
  (acreditar (acreditar (pg7Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (acreditar (pg8Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg9Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))) (acreditar (pg10Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (acreditar (pg11Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg12Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))))

#trasladar conjuntoP condiciones ordenP ".lake/build/certificates/datos/P6.cam" ".lake/build/certificates/datos/R6.perfiles"

theorem casoResuelto : Resuelto universal columnas :=
  concluido refutacion (certificaL (ampliar _ _ _)) (ordenP _ verificados)

end Particion592.Nucleo.Caso6
