module

public import Tables.ConCaso12
public import Tables.UEntrada

@[expose] public section

namespace Particion592.Nucleo.Superior
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def vista12 := tomaVentana% ".lake/build/certificates/datos/U-c12.ventana"
noncomputable def moldes12 := tomaMoldes% ".lake/build/certificates/datos/U-c12.moldes"
private theorem fiel12 : Fidedigna vista12 Caso12.universal := fidedigna (by decide +kernel)
private theorem corte12 :
    probarDominio vista12 principal cortes Caso12.columnas moldes12 (campo Final.p.b 62) :=
  by decide +kernel

theorem cubre12 : Logrado maestro (campo Final.p.b 62) :=
  dominio_bien fiel12 vista_principal verificar_cortes corte12 Caso12.casoResuelto
end Particion592.Nucleo.Superior
