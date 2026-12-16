module

public import Tables.ProCaso3N12
public import Tables.ProCaso3N13
public import Tables.ProCaso3N14
public import Tables.ProCaso3N15
public import Tables.ProCaso3N16
public import Tables.ProCaso3N17
public import Tables.ProCaso3N18
public import Tables.ProCaso3N19
public import Tables.LigaCaso3

@[expose] public section

open Particion592.Nucleo
namespace Particion592.Nucleo.Caso3
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def conjuntoP : Banco := (Coleccion.rama (Coleccion.rama (Coleccion.rama pg12Banco pg13Banco) (Coleccion.rama pg14Banco pg15Banco)) (Coleccion.rama (Coleccion.rama pg16Banco pg17Banco) (Coleccion.rama pg18Banco pg19Banco)))
noncomputable def universal : Mundo := completar baseL bancosL [pg12extra,pg13extra,pg14extra,pg15extra,pg16extra,pg17extra,pg18extra,pg19extra]

private theorem pronto : Muerto universal := muerto (by decide +kernel)

private theorem verificados : Acredita (Excepcion universal columnas) conjuntoP :=
  (acreditar (acreditar (acreditar (pg12Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg13Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)) (acreditar (pg14Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg15Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))) (acreditar (acreditar (pg16Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg17Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)) (acreditar (pg18Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg19Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))))

#trasladar conjuntoP condiciones ordenP ".lake/build/certificates/datos/P3.cam" ".lake/build/certificates/datos/R3.perfiles"

theorem casoResuelto : Resuelto universal columnas :=
  concluido refutacion (certificaL (ampliar _ _ _)) (ordenP _ verificados)

end Particion592.Nucleo.Caso3
