# Half-Flash ADC

6-bit two-step ("half-flash") ADC designed in the SkyWater SKY130 (`sky130B`) process,
drawn in [xschem](https://xschem.sourceforge.io/) and simulated with ngspice.

## Specification

From [`docs/Seccion3_Especificaciones.docx`](docs/Seccion3_Especificaciones.docx):

| Parameter | Target |
|---|---|
| Resolution | 6 bits: 3 coarse bits (D1) + 3 fine bits (D2) |
| Sampling | 1 MS/s, 1 MHz clock, one-cycle latency |

The block diagram, interfaces and planned tests are in
[`docs/Seccion4_Arquitectura_Pruebas.docx`](docs/Seccion4_Arquitectura_Pruebas.docx).
The documents are written in Spanish.

## Layout

```
xschem/    Schematics (.sch), symbols (.sym), testbenches (tb_*.sch), xschemrc, .spiceinit
scripts/   barrido_64_codigos.py  - sweep over the 64 output codes
figures/   grafica_adc_6bits.png, grafica_barrido_64_codigos.png
results/   Run log, summary CSVs and figures from the 2026-12-14 corner/Monte Carlo run
docs/      Specification and architecture/test-plan sections
```

Top level: `xschem/adc_6bits_top.sch`. Testbenches: `xschem/tb_adc_6bits.sch`, `tb_adc_dac.sch`,
`tb_etapa_b1.sch`, `tb_flash_fino.sch`, `tb_reg_salida_6b.sch`.

The xschem files are kept flat on purpose: xschem resolves symbols by relative path.

## Opening the design

`xschem/xschemrc` expects the SKY130 PDK at `$HOME/pdk/share/pdk` (`PDK=sky130B`).

```
cd xschem
xschem adc_6bits_top.sch
```

## Notes

- **Raw simulation data is not in this repository.** The full 2026-12-14 run is about 4 GB
  (3.3 GB of it Monte Carlo); only figures, logs and summary CSVs are kept under `results/`.
- `results/ejecucion.log` is the unedited run log and includes failed runs
  (for example the `p03_frecuencia` corners); `results/reintento_p03.log` is the retry.
- `scripts/barrido_64_codigos.py` has absolute paths hard-coded to the machine it was written on
  (`/home/villa/...`). Edit them before running it elsewhere.
