# ZCU111 MTS

Initial Gen1 port for the XCZU28DR, using the same bypass/mixer layout and PYNQ 4.1 API as the other boards. **Bitstreams and hardware validation are pending.**

## Configuration

| Setting | Bypass | Mixers |
| --- | --- | --- |
| Converter sampling rate | 3.072 GS/s | 3.072 GS/s |
| DAC interpolation / ADC decimation | 1x / 1x | 8x / 8x |
| Waveform / capture rate | 3.072 GS/s real | 384 MS/s complex |
| PL stream clock | 384 MHz | 384 MHz |

Both designs enable eight DACs (tiles 0–1, blocks 0–3) and eight ADCs (tiles 0–3, blocks 0 and 2). Each tile uses its own PLL; reference tile 0 is selected for MTS. The notebooks pass these board-specific settings explicitly.

## Clocks and setup

The starting profiles are PYNQ's `LMK04208_122.88.txt` and `LMX2594_204.8.txt`, copied unchanged from `PYNQ/sdbuild/packages/xrfclk/package/xrfclk`. The LMK supplies a 122.88 MHz fabric reference and 7.68 MHz SYSREF; three LMXs supply 204.8 MHz references to the tile PLLs. Check clock lock, SYSREF capture and timing on hardware.

Use the XM500 rather than the ZCU208's XM655/CLK104 setup. The [setup notebook](notebooks/00_rfsoc_mts_setup.ipynb) describes loopback connections. A single-channel loopback checks the signal path; demonstrating MTS requires connections spanning multiple tiles.

## Project files

Install the ZCU111 board definition from the Vivado Board Store. With Vivado 2025.2 on `PATH`, run `make block_design` in either `rfsoc-mts-bypass/` or `rfsoc-mts-mixers/` to create the project. This does not build a bitstream.

The build scripts export `bitstream/mts-bypass.xsa` and `bitstream/mts-mixers.xsa`, respectively. Both files are required before `pynq install .`; no placeholder XSAs are supplied.

References: [AMD board clocking](https://docs.amd.com/r/en-US/ug1271-zcu111-eval-bd/RF-Data-Converter-Clocking), [XM500 interfaces](https://docs.amd.com/r/en-US/ug1271-zcu111-eval-bd/Overview), [PYNQ clock profiles](https://github.com/Xilinx/PYNQ/tree/pynq-next/sdbuild/packages/xrfclk/package/xrfclk).
