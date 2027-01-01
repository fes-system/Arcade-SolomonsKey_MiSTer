# Solomon's Key for FES

**This is the [FES](https://github.com/fes-system/fes) version, for the DE25-Nano.** It builds the arcade game Solomon's Key as `mister.solomonskey`, from [MiSTer-devel/Arcade-SolomonsKey_MiSTer](https://github.com/MiSTer-devel/Arcade-SolomonsKey_MiSTer). The work is on the `fes` branch.

What FES changed:

- The sprite line buffer is rebuilt from block RAM that the DE25 has.
- The divided clocks have a fixed starting phase and are timed, and the coin input is sampled on the CPU clock.
- High scores are not saved. The game ROMs are not in this repository: you supply your own MAME set.

Every change, with its reason, is in [fes/README.md](fes/README.md). Games tested on FES are listed at [fes-system.org](https://fes-system.org/cores/).

Upstream's README, with its credits and the MiSTer instructions, is [README.txt](README.txt).
