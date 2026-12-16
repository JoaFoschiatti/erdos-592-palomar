module

public import Tables.ProCaso10N15
public import Tables.ProCaso10N16
public import Tables.ProCaso10N17
public import Tables.ProCaso10N18
public import Tables.ProCaso10N19
public import Tables.ProCaso10N20
public import Tables.LigaCaso10

@[expose] public section

open Particion592.Nucleo
namespace Particion592.Nucleo.Caso10
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def conjuntoP : Banco := (Coleccion.rama (Coleccion.rama pg15Banco (Coleccion.rama pg16Banco pg17Banco)) (Coleccion.rama pg18Banco (Coleccion.rama pg19Banco pg20Banco)))
noncomputable def universal : Mundo := completar baseL bancosL [pg15extra,pg16extra,pg17extra,pg18extra,pg19extra,pg20extra]

private theorem pronto : Muerto universal := muerto (by decide +kernel)

private theorem verificados : Acredita (Excepcion universal columnas) conjuntoP :=
  (acreditar (acreditar (pg15Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (acreditar (pg16Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg17Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))) (acreditar (pg18Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (acreditar (pg19Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg20Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))))

#trasladar conjuntoP condiciones ordenP ".lake/build/certificates/datos/P10.cam" ".lake/build/certificates/datos/R10.perfiles"

theorem casoResuelto : Resuelto universal columnas :=
  concluido refutacion (certificaL (ampliar _ _ _)) (ordenP _ verificados)

end Particion592.Nucleo.Caso10
