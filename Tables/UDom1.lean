module

public import Tables.ConCaso1
public import Tables.UEntrada

@[expose] public section

namespace Particion592.Nucleo.Superior
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def vista1 := tomaVentana% ".lake/build/certificates/datos/U-c1.ventana"
noncomputable def moldes1 := tomaMoldes% ".lake/build/certificates/datos/U-c1.moldes"
private theorem fiel1 : Fidedigna vista1 Caso1.universal := fidedigna (by decide +kernel)
private theorem corte1 :
    probarDominio vista1 principal cortes Caso1.columnas moldes1 (campo Final.p.b 51) :=
  by decide +kernel

theorem cubre1 : Logrado maestro (campo Final.p.b 51) :=
  dominio_bien fiel1 vista_principal verificar_cortes corte1 Caso1.casoResuelto
end Particion592.Nucleo.Superior
