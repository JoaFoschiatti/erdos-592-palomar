module

public import Tables.ProCaso4N8
public import Tables.ProCaso4N9
public import Tables.ProCaso4N10
public import Tables.ProCaso4N11
public import Tables.ProCaso4N12
public import Tables.ProCaso4N13
public import Tables.ProCaso4N14
public import Tables.ProCaso4N15
public import Tables.ProCaso4N16
public import Tables.LigaCaso4

@[expose] public section

open Particion592.Nucleo
namespace Particion592.Nucleo.Caso4
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def conjuntoP : Banco := (Coleccion.rama (Coleccion.rama (Coleccion.rama pg8Banco pg9Banco) (Coleccion.rama pg10Banco pg11Banco)) (Coleccion.rama (Coleccion.rama pg12Banco pg13Banco) (Coleccion.rama pg14Banco (Coleccion.rama pg15Banco pg16Banco))))
noncomputable def universal : Mundo := completar baseL bancosL [pg8extra,pg9extra,pg10extra,pg11extra,pg12extra,pg13extra,pg14extra,pg15extra,pg16extra]

private theorem pronto : Muerto universal := muerto (by decide +kernel)

private theorem verificados : Acredita (Excepcion universal columnas) conjuntoP :=
  (acreditar (acreditar (acreditar (pg8Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg9Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)) (acreditar (pg10Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg11Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))) (acreditar (acreditar (pg12Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg13Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)) (acreditar (pg14Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (acreditar (pg15Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg16Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)))))

#trasladar conjuntoP condiciones ordenP ".lake/build/certificates/datos/P4.cam" ".lake/build/certificates/datos/R4.perfiles"

theorem casoResuelto : Resuelto universal columnas :=
  concluido refutacion (certificaL (ampliar _ _ _)) (ordenP _ verificados)

end Particion592.Nucleo.Caso4
