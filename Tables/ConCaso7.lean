module

public import Tables.ProCaso7N7
public import Tables.ProCaso7N8
public import Tables.ProCaso7N9
public import Tables.ProCaso7N10
public import Tables.ProCaso7N11
public import Tables.ProCaso7N12
public import Tables.ProCaso7N13
public import Tables.ProCaso7N14
public import Tables.ProCaso7N15
public import Tables.ProCaso7N16
public import Tables.ProCaso7N17
public import Tables.ProCaso7N18
public import Tables.ProCaso7N19
public import Tables.ProCaso7N20
public import Tables.LigaCaso7

@[expose] public section

open Particion592.Nucleo
namespace Particion592.Nucleo.Caso7
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def conjuntoP : Banco := (Coleccion.rama (Coleccion.rama (Coleccion.rama pg7Banco (Coleccion.rama pg8Banco pg9Banco)) (Coleccion.rama (Coleccion.rama pg10Banco pg11Banco) (Coleccion.rama pg12Banco pg13Banco))) (Coleccion.rama (Coleccion.rama pg14Banco (Coleccion.rama pg15Banco pg16Banco)) (Coleccion.rama (Coleccion.rama pg17Banco pg18Banco) (Coleccion.rama pg19Banco pg20Banco))))
noncomputable def universal : Mundo := completar baseL bancosL [pg7extra,pg8extra,pg9extra,pg10extra,pg11extra,pg12extra,pg13extra,pg14extra,pg15extra,pg16extra,pg17extra,pg18extra,pg19extra,pg20extra]

private theorem pronto : Muerto universal := muerto (by decide +kernel)

private theorem verificados : Acredita (Excepcion universal columnas) conjuntoP :=
  (acreditar (acreditar (acreditar (pg7Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (acreditar (pg8Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg9Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))) (acreditar (acreditar (pg10Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg11Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)) (acreditar (pg12Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg13Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)))) (acreditar (acreditar (pg14Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (acreditar (pg15Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg16Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))) (acreditar (acreditar (pg17Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg18Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)) (acreditar (pg19Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg20Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)))))

#trasladar conjuntoP condiciones ordenP ".lake/build/certificates/datos/P7.cam" ".lake/build/certificates/datos/R7.perfiles"

theorem casoResuelto : Resuelto universal columnas :=
  concluido refutacion (certificaL (ampliar _ _ _)) (ordenP _ verificados)

end Particion592.Nucleo.Caso7
