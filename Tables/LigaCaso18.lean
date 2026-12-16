module

public import Tables.ResCaso18
public import Tables.LocCaso18
public import Ordinal592.CopiasK

@[expose] public section

open Particion592.Nucleo
namespace Particion592.Nucleo.Caso18
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
#trasladar bancoL iniciales ordenL ".lake/build/certificates/datos/L18.cam" ".lake/build/certificates/datos/R18.locales"

theorem certificaL {M : Mundo} {P : Textos → Prop} (z : Amplia baseL M bancosL) :
    Acredita (Marco M columnas P) iniciales := ordenL _ (acreditaL z)
end Particion592.Nucleo.Caso18
