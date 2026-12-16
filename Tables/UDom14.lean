module

public import Tables.ConCaso14
public import Tables.UEntrada

@[expose] public section

namespace Particion592.Nucleo.Superior
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def vista14 := tomaVentana% ".lake/build/certificates/datos/U-c14.ventana"
noncomputable def moldes14 := tomaMoldes% ".lake/build/certificates/datos/U-c14.moldes"
private theorem fiel14 : Fidedigna vista14 Caso14.universal := fidedigna (by decide +kernel)
private theorem corte14 :
    probarDominio vista14 principal cortes Caso14.columnas moldes14 (campo Final.p.b 64) :=
  by decide +kernel

theorem cubre14 : Logrado maestro (campo Final.p.b 64) :=
  dominio_bien fiel14 vista_principal verificar_cortes corte14 Caso14.casoResuelto
end Particion592.Nucleo.Superior
