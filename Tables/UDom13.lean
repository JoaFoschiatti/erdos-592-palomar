module

public import Tables.ConCaso13
public import Tables.UEntrada

@[expose] public section

namespace Particion592.Nucleo.Superior
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def vista13 := tomaVentana% ".lake/build/certificates/datos/U-c13.ventana"
noncomputable def moldes13 := tomaMoldes% ".lake/build/certificates/datos/U-c13.moldes"
private theorem fiel13 : Fidedigna vista13 Caso13.universal := fidedigna (by decide +kernel)
private theorem corte13 :
    probarDominio vista13 principal cortes Caso13.columnas moldes13 (campo Final.p.b 63) :=
  by decide +kernel

theorem cubre13 : Logrado maestro (campo Final.p.b 63) :=
  dominio_bien fiel13 vista_principal verificar_cortes corte13 Caso13.casoResuelto
end Particion592.Nucleo.Superior
