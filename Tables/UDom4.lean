module

public import Tables.ConCaso4
public import Tables.UEntrada

@[expose] public section

namespace Particion592.Nucleo.Superior
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def vista4 := tomaVentana% ".lake/build/certificates/datos/U-c4.ventana"
noncomputable def moldes4 := tomaMoldes% ".lake/build/certificates/datos/U-c4.moldes"
private theorem fiel4 : Fidedigna vista4 Caso4.universal := fidedigna (by decide +kernel)
private theorem corte4 :
    probarDominio vista4 principal cortes Caso4.columnas moldes4 (campo Final.p.b 54) :=
  by decide +kernel

theorem cubre4 : Logrado maestro (campo Final.p.b 54) :=
  dominio_bien fiel4 vista_principal verificar_cortes corte4 Caso4.casoResuelto
end Particion592.Nucleo.Superior
