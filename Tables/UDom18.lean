module

public import Tables.ConCaso18
public import Tables.UEntrada

@[expose] public section

namespace Particion592.Nucleo.Superior
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def vista18 := tomaVentana% ".lake/build/certificates/datos/U-c18.ventana"
noncomputable def moldes18 := tomaMoldes% ".lake/build/certificates/datos/U-c18.moldes"
private theorem fiel18 : Fidedigna vista18 Caso18.universal := fidedigna (by decide +kernel)
private theorem corte18 :
    probarDominio vista18 principal cortes Caso18.columnas moldes18 (campo Final.p.b 68) :=
  by decide +kernel

theorem cubre18 : Logrado maestro (campo Final.p.b 68) :=
  dominio_bien fiel18 vista_principal verificar_cortes corte18 Caso18.casoResuelto
end Particion592.Nucleo.Superior
