module

public import Tables.ULec1
public import Tables.ULec2
public import Tables.TableroK

@[expose] public section

namespace Particion592.Nucleo.Superior
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def todosP : Banco := (Coleccion.rama pg1Banco pg2Banco)
theorem todosA : Acredita (Excepcion maestro columnas) todosP :=
  (acreditar (pg1Verificado base_nula ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩) (pg2Verificado base_nula ⟨rfl,rfl,by decide +kernel,by decide +kernel⟩))

noncomputable def caminos : Nat := tomaNumero% ".lake/build/certificates/datos/caminosD.bin"

end Particion592.Nucleo.Superior
