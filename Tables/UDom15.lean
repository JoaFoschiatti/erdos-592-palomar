module

public import Tables.ConCaso15
public import Tables.UEntrada

@[expose] public section

namespace Particion592.Nucleo.Superior
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def vista15 := tomaVentana% ".lake/build/certificates/datos/U-c15.ventana"
noncomputable def moldes15 := tomaMoldes% ".lake/build/certificates/datos/U-c15.moldes"
private theorem fiel15 : Fidedigna vista15 Caso15.universal := fidedigna (by decide +kernel)
private theorem corte15 :
    probarDominio vista15 principal cortes Caso15.columnas moldes15 (campo Final.p.b 65) :=
  by decide +kernel

theorem cubre15 : Logrado maestro (campo Final.p.b 65) :=
  dominio_bien fiel15 vista_principal verificar_cortes corte15 Caso15.casoResuelto
end Particion592.Nucleo.Superior
