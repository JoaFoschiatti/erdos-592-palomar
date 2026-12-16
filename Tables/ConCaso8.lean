module

public import Tables.ProCaso8N18
public import Tables.ProCaso8N19
public import Tables.ProCaso8N20
public import Tables.ProCaso8N21
public import Tables.ProCaso8N22
public import Tables.ProCaso8N23
public import Tables.ProCaso8N24
public import Tables.ProCaso8N25
public import Tables.ProCaso8N26
public import Tables.ProCaso8N27
public import Tables.ProCaso8N28
public import Tables.ProCaso8N29
public import Tables.ProCaso8N30
public import Tables.LigaCaso8

@[expose] public section

open Particion592.Nucleo
namespace Particion592.Nucleo.Caso8
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def conjuntoP : Banco := (Coleccion.rama (Coleccion.rama (Coleccion.rama pg18Banco (Coleccion.rama pg19Banco pg20Banco)) (Coleccion.rama pg21Banco (Coleccion.rama pg22Banco pg23Banco))) (Coleccion.rama (Coleccion.rama pg24Banco (Coleccion.rama pg25Banco pg26Banco)) (Coleccion.rama (Coleccion.rama pg27Banco pg28Banco) (Coleccion.rama pg29Banco pg30Banco))))
noncomputable def universal : Mundo := completar baseL bancosL [pg18extra,pg19extra,pg20extra,pg21extra,pg22extra,pg23extra,pg24extra,pg25extra,pg26extra,pg27extra,pg28extra,pg29extra,pg30extra]

private theorem pronto : Muerto universal := muerto (by decide +kernel)

private theorem verificados : Acredita (Excepcion universal columnas) conjuntoP :=
  (acreditar (acreditar (acreditar (pg18Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (acreditar (pg19Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg20Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))) (acreditar (pg21Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (acreditar (pg22Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg23Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)))) (acreditar (acreditar (pg24Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (acreditar (pg25Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg26Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))) (acreditar (acreditar (pg27Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg28Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)) (acreditar (pg29Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg30Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)))))

#trasladar conjuntoP condiciones ordenP ".lake/build/certificates/datos/P8.cam" ".lake/build/certificates/datos/R8.perfiles"

theorem casoResuelto : Resuelto universal columnas :=
  concluido refutacion (certificaL (ampliar _ _ _)) (ordenP _ verificados)

end Particion592.Nucleo.Caso8
