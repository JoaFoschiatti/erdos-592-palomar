module

public import Tables.ConCaso5
public import Tables.UEntrada

@[expose] public section

namespace Particion592.Nucleo.Superior
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def vista5 := tomaVentana% ".lake/build/certificates/datos/U-c5.ventana"
noncomputable def moldes5 := tomaMoldes% ".lake/build/certificates/datos/U-c5.moldes"
private theorem fiel5 : Fidedigna vista5 Caso5.universal := fidedigna (by decide +kernel)
private theorem corte5 :
    probarDominio vista5 principal cortes Caso5.columnas moldes5 (campo Final.p.b 55) :=
  by decide +kernel

theorem cubre5 : Logrado maestro (campo Final.p.b 55) :=
  dominio_bien fiel5 vista_principal verificar_cortes corte5 Caso5.casoResuelto
end Particion592.Nucleo.Superior
