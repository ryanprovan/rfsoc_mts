# ZCU111 Port — Remaining Work

## Current state

Branch: `zcu111-support`, based on upstream `next` at `fdfbac8`.
No commits have been created by the agent, and the changes are unstaged.

Added setup, bypass and mixer notebooks; two board-specific diagrams; separate
bypass/mixer Tcl, XDC and makefiles; and the existing PYNQ clock profiles.
`setup.py` now recognises ZCU111 and selects its clock files. The shared Python
drivers and existing board designs have not been edited.

Initial configuration:

* XCZU28DR: eight DACs across tiles 0–1, blocks 0–3; eight ADCs across
  tiles 0–3, blocks 0 and 2.
* Independent tile PLLs; MTS reference tile 0 for both converter types.
* LMK04208 at 122.88 MHz, SYSREF at 7.68 MHz; three LMX2594s at 204.8 MHz.
* Converter sampling rate 3.072 GS/s; PL stream clock 384 MHz.
* Bypass: 1x interpolation/decimation, real samples. Mixers: 8x, complex
  samples at 384 MS/s; initial NCOs 600 MHz DAC / 588 MHz ADC.

## Checks completed

* Notebook code compiles; outputs are cleared and local links resolve.
* SVG diagrams parse correctly.
* Clock profiles match the PYNQ originals byte for byte.
* Mocked driver discovery finds eight ADCs/eight DACs with the expected
  masks, reference tiles and fine-mixer flags.
* Installer recognises ZCU111 and correctly reports the two missing XSAs.
* Existing RFSoC4x2 package copying still selects its original clocks/XSAs.

## Finish Vivado validation

Vivado 2025.2 block-design validation was running when this handover was written.
It performs **no synthesis, implementation or bitstream generation**.

Latest log: `.backups/zcu111-validation/vivado-3.log`.
Look for `ZCU111_bypass_BD_VALIDATED` and `ZCU111_mixers_BD_VALIDATED`, and
inspect any errors or critical warnings. The current run resumes the partially
constructed bypass project, then creates the mixer project from its script.

Gen1-specific corrections already made:

* Enable slices before setting datapaths and MTS.
* Use mixer type 0 (Bypassed) for bypass, and ADC mixer mode 0 (Real-to-I/Q)
  for the mixer design.
* Set `PL_Clock_Freq=384.0` together with the MTS enable flags; setting it
  before MTS is enabled is ignored by Vivado.

Remaining steps:

1. Finish both block-design validations and fix remaining connectivity errors.
2. Recreate both projects cleanly from the final `block_design.tcl` files to
   verify reproducibility. Back up generated projects before replacing them.
3. Check all six converter reference-clock interfaces. Vivado logged
   `192000000` for these clock ports despite the configured 204.8 MHz PLL
   references; establish whether this is an IP metadata issue and resolve any
   frequency mismatches. Do not silently change the intended physical clocks.
4. Confirm eight DAC routes, eight ADC capture paths, PLL enablement, MTS
   enablement, stream widths and the 384 MHz fabric clocks in the resulting BDs.
5. Review the XDC SYSREF input delays against board timing. The current
   0–0.1 ns budget is explicitly provisional; BD validation cannot establish
   timing closure or hardware alignment.

Local validation scripts and downloaded reference board files are under
`.backups/zcu111-validation/` and `.backups/zcu111-references/`; these are
not intended for commits. The production scripts use the ZCU111 definition
installed through the Vivado Board Store.

## Hardware and installation — later

**Do not build bitstreams without the user's instruction.** Both ZCU111 XSAs
are still absent. Once builds are authorised, export `mts-bypass.xsa` and
`mts-mixers.xsa` into their respective design `bitstream/` directories.

Then verify clock lock, sampling rates, SYSREF capture, loopback and MTS on
the board. Check XM500 analogue routing/balun ranges and use connections
spanning different tiles. Test both manual and automatic synchronisation,
and finally `pynq install .` and the installed notebooks.

Keep the port marked experimental until those checks pass.

## Save the initial work

Run from the repository root in Git Bash:

```bash
git add -- README.md setup.py boards/ZCU111/
git diff --cached --stat
git commit -m "Add initial ZCU111 bypass and mixer support"
```

Optional, when internet access is available:

```bash
git push -u origin zcu111-support
```

Generated `block_design/` projects are ignored. Do not stage `.backups/`,
the loose patch, `AGENTS.md` or the unrelated untracked tests.
