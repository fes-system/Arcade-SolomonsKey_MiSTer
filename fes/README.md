# Solomon’s Key on the FES DE25

This experimental MiSTer port uses the FES DE25 shell.
The `master` branch mirrors [upstream](https://github.com/MiSTer-devel/Arcade-SolomonsKey_MiSTer).
Port changes live on `fes`.

Launch with the game's MRA and your own matching MAME set.
High scores are not saved.

## Changes from upstream

- The top uses `sys/emu_ports.vh` from the shell, declares nets before
  use in Quartus Pro and accepts downloads without wait states.
- The project uses VHDL-2008 for component binding and port maps.
- The sprite line buffer uses inferred 1024 × 7 RAM with the original
  scan clear and two registered stages. The build excludes the
  Cyclone V RAM wrapper.
- The game divider's power-up phase is explicit and its clocks are timed in
  `fes/port.sdc`. The PSG envelope load uses the clocked shape-write event
  instead of treating its internal reset pulse as a fabric clock.
- Coin and blanking edge history is sampled on the CPU clock. On reset release
  the first clock samples both levels without creating an edge; an input edge
  in that first sampling interval is not reported.
