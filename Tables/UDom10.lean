module

public import Tables.ConCaso10
public import Tables.UEntrada

@[expose] public section

namespace Particion592.Nucleo.Superior
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def vista10 := tomaVentana% ".lake/build/certificates/datos/U-c10.ventana"
noncomputable def moldes10 := tomaMoldes% ".lake/build/certificates/datos/U-c10.moldes"
private theorem fiel10 : Fidedigna vista10 Caso10.universal := fidedigna (by decide +kernel)
private theorem corte10 :
    probarDominio vista10 principal cortes Caso10.columnas moldes10 (campo Final.p.b 60) :=
  by decide +kernel

theorem cubre10 : Logrado maestro (campo Final.p.b 60) :=
  dominio_bien fiel10 vista_principal verificar_cortes corte10 Caso10.casoResuelto
end Particion592.Nucleo.Superior
