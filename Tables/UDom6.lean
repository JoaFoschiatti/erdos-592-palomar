module

public import Tables.ConCaso6
public import Tables.UEntrada

@[expose] public section

namespace Particion592.Nucleo.Superior
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def vista6 := tomaVentana% ".lake/build/certificates/datos/U-c6.ventana"
noncomputable def moldes6 := tomaMoldes% ".lake/build/certificates/datos/U-c6.moldes"
private theorem fiel6 : Fidedigna vista6 Caso6.universal := fidedigna (by decide +kernel)
private theorem corte6 :
    probarDominio vista6 principal cortes Caso6.columnas moldes6 (campo Final.p.b 56) :=
  by decide +kernel

theorem cubre6 : Logrado maestro (campo Final.p.b 56) :=
  dominio_bien fiel6 vista_principal verificar_cortes corte6 Caso6.casoResuelto
end Particion592.Nucleo.Superior
