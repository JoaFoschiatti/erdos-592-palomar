module

public import Ordinal592.LotesUnidosK
public import Ordinal592.LeerEspejoK

@[expose] public section

namespace Particion592.Nucleo.Superior
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def maestro : Mundo := tomaMundo% ".lake/build/certificates/datos/U.mundo"
noncomputable def baseL := maestro
noncomputable def columnas : Cabecera := tomaCabecera% ".lake/build/certificates/datos/U.cab"
noncomputable def rangos : Nat := tomaNumero% ".lake/build/certificates/datos/U.rangos"

theorem base_nula : Muerto maestro := muerto (by decide +kernel)

end Particion592.Nucleo.Superior
