module

public import Tables.ConCaso7
public import Tables.UEntrada

@[expose] public section

namespace Particion592.Nucleo.Superior
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def vista7 := tomaVentana% ".lake/build/certificates/datos/U-c7.ventana"
noncomputable def moldes7 := tomaMoldes% ".lake/build/certificates/datos/U-c7.moldes"
private theorem fiel7 : Fidedigna vista7 Caso7.universal := fidedigna (by decide +kernel)
private theorem corte7 :
    probarDominio vista7 principal cortes Caso7.columnas moldes7 (campo Final.p.b 57) :=
  by decide +kernel

theorem cubre7 : Logrado maestro (campo Final.p.b 57) :=
  dominio_bien fiel7 vista_principal verificar_cortes corte7 Caso7.casoResuelto
end Particion592.Nucleo.Superior
