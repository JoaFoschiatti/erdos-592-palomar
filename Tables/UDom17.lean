module

public import Tables.ConCaso17
public import Tables.UEntrada

@[expose] public section

namespace Particion592.Nucleo.Superior
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def vista17 := tomaVentana% ".lake/build/certificates/datos/U-c17.ventana"
noncomputable def moldes17 := tomaMoldes% ".lake/build/certificates/datos/U-c17.moldes"
private theorem fiel17 : Fidedigna vista17 Caso17.universal := fidedigna (by decide +kernel)
private theorem corte17 :
    probarDominio vista17 principal cortes Caso17.columnas moldes17 (campo Final.p.b 67) :=
  by decide +kernel

theorem cubre17 : Logrado maestro (campo Final.p.b 67) :=
  dominio_bien fiel17 vista_principal verificar_cortes corte17 Caso17.casoResuelto
end Particion592.Nucleo.Superior
