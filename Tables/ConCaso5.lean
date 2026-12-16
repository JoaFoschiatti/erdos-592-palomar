module

public import Tables.ProCaso5N18
public import Tables.ProCaso5N19
public import Tables.ProCaso5N20
public import Tables.ProCaso5N21
public import Tables.ProCaso5N22
public import Tables.ProCaso5N23
public import Tables.ProCaso5N24
public import Tables.ProCaso5N25
public import Tables.ProCaso5N26
public import Tables.ProCaso5N27
public import Tables.ProCaso5N28
public import Tables.ProCaso5N29
public import Tables.ProCaso5N30
public import Tables.ProCaso5N31
public import Tables.ProCaso5N32
public import Tables.ProCaso5N33
public import Tables.ProCaso5N34
public import Tables.ProCaso5N35
public import Tables.ProCaso5N36
public import Tables.ProCaso5N37
public import Tables.ProCaso5N38
public import Tables.ProCaso5N39
public import Tables.ProCaso5N40
public import Tables.ProCaso5N41
public import Tables.ProCaso5N42
public import Tables.ProCaso5N43
public import Tables.ProCaso5N44
public import Tables.ProCaso5N45
public import Tables.ProCaso5N46
public import Tables.LigaCaso5

@[expose] public section

open Particion592.Nucleo
namespace Particion592.Nucleo.Caso5
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def conjuntoP : Banco := (Coleccion.rama (Coleccion.rama (Coleccion.rama (Coleccion.rama pg18Banco (Coleccion.rama pg19Banco pg20Banco)) (Coleccion.rama (Coleccion.rama pg21Banco pg22Banco) (Coleccion.rama pg23Banco pg24Banco))) (Coleccion.rama (Coleccion.rama pg25Banco (Coleccion.rama pg26Banco pg27Banco)) (Coleccion.rama (Coleccion.rama pg28Banco pg29Banco) (Coleccion.rama pg30Banco pg31Banco)))) (Coleccion.rama (Coleccion.rama (Coleccion.rama pg32Banco (Coleccion.rama pg33Banco pg34Banco)) (Coleccion.rama (Coleccion.rama pg35Banco pg36Banco) (Coleccion.rama pg37Banco pg38Banco))) (Coleccion.rama (Coleccion.rama (Coleccion.rama pg39Banco pg40Banco) (Coleccion.rama pg41Banco pg42Banco)) (Coleccion.rama (Coleccion.rama pg43Banco pg44Banco) (Coleccion.rama pg45Banco pg46Banco)))))
noncomputable def universal : Mundo := completar baseL bancosL [pg18extra,pg19extra,pg20extra,pg21extra,pg22extra,pg23extra,pg24extra,pg25extra,pg26extra,pg27extra,pg28extra,pg29extra,pg30extra,pg31extra,pg32extra,pg33extra,pg34extra,pg35extra,pg36extra,pg37extra,pg38extra,pg39extra,pg40extra,pg41extra,pg42extra,pg43extra,pg44extra,pg45extra,pg46extra]

private theorem pronto : Muerto universal := muerto (by decide +kernel)

private theorem verificados : Acredita (Excepcion universal columnas) conjuntoP :=
  (acreditar (acreditar (acreditar (acreditar (pg18Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (acreditar (pg19Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg20Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))) (acreditar (acreditar (pg21Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg22Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)) (acreditar (pg23Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg24Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)))) (acreditar (acreditar (pg25Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (acreditar (pg26Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg27Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))) (acreditar (acreditar (pg28Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg29Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)) (acreditar (pg30Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg31Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))))) (acreditar (acreditar (acreditar (pg32Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (acreditar (pg33Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg34Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))) (acreditar (acreditar (pg35Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg36Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)) (acreditar (pg37Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg38Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)))) (acreditar (acreditar (acreditar (pg39Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg40Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)) (acreditar (pg41Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg42Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))) (acreditar (acreditar (pg43Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg44Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩)) (acreditar (pg45Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg46Verificado pronto ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))))))

#trasladar conjuntoP condiciones ordenP ".lake/build/certificates/datos/P5.cam" ".lake/build/certificates/datos/R5.perfiles"

theorem casoResuelto : Resuelto universal columnas :=
  concluido refutacion (certificaL (ampliar _ _ _)) (ordenP _ verificados)

end Particion592.Nucleo.Caso5
