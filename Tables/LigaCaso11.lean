module

public import Tables.ResCaso11
public import Tables.LocCaso11
public import Ordinal592.CopiasK

@[expose] public section

open Particion592.Nucleo
namespace Particion592.Nucleo.Caso11
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
#trasladar bancoL iniciales ordenL ".lake/build/certificates/datos/L11.cam" ".lake/build/certificates/datos/R11.locales"

theorem certificaL {M : Mundo} {P : Textos → Prop} (z : Amplia baseL M bancosL) :
    Acredita (Marco M columnas P) iniciales := ordenL _ (acreditaL z)
end Particion592.Nucleo.Caso11
