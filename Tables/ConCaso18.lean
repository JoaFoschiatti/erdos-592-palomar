module

public import Tables.ProCaso18N22
public import Tables.ProCaso18N23
public import Tables.ProCaso18N24
public import Tables.ProCaso18N25
public import Tables.LigaCaso18

@[expose] public section

open Particion592.Nucleo
namespace Particion592.Nucleo.Caso18
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def conjuntoP : Banco := (Coleccion.rama (Coleccion.rama pg22Banco pg23Banco) (Coleccion.rama pg24Banco pg25Banco))
noncomputable def universal : Mundo := completar baseL bancosL [pg22extra,pg23extra,pg24extra,pg25extra]

private theorem pronto : Muerto universal := muerto (by decide +kernel)

private theorem verificados : Acredita (Excepcion universal columnas) conjuntoP :=
  (acreditar (acreditar (pg22Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg23Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)) (acreditar (pg24Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg25Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)))

#trasladar conjuntoP condiciones ordenP ".lake/build/certificates/datos/P18.cam" ".lake/build/certificates/datos/R18.perfiles"

theorem casoResuelto : Resuelto universal columnas :=
  concluido refutacion (certificaL (ampliar _ _ _)) (ordenP _ verificados)

end Particion592.Nucleo.Caso18
