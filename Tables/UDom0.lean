module

public import Tables.ConCaso0
public import Tables.UEntrada

@[expose] public section

namespace Particion592.Nucleo.Superior
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def vista0 := tomaVentana% ".lake/build/certificates/datos/U-c0.ventana"
noncomputable def moldes0 := tomaMoldes% ".lake/build/certificates/datos/U-c0.moldes"
private theorem fiel0 : Fidedigna vista0 Caso0.universal := fidedigna (by decide +kernel)
private theorem corte0 :
    probarDominio vista0 principal cortes Caso0.columnas moldes0 (campo Final.p.b 50) :=
  by decide +kernel

theorem cubre0 : Logrado maestro (campo Final.p.b 50) :=
  dominio_bien fiel0 vista_principal verificar_cortes corte0 Caso0.casoResuelto
end Particion592.Nucleo.Superior
