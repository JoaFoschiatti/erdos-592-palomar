module

public import Tables.ResCaso19
public import Tables.LocCaso19
public import Ordinal592.CopiasK

@[expose] public section

open Particion592.Nucleo
namespace Particion592.Nucleo.Caso19
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
#trasladar bancoL iniciales ordenL ".lake/build/certificates/datos/L19.cam" ".lake/build/certificates/datos/R19.locales"

theorem certificaL {M : Mundo} {P : Textos → Prop} (z : Amplia baseL M bancosL) :
    Acredita (Marco M columnas P) iniciales := ordenL _ (acreditaL z)
end Particion592.Nucleo.Caso19
