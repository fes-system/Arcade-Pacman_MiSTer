# Pac-Man for FES

**This is the [FES](https://github.com/fes-system/fes) version, for the DE25-Nano.** It builds Pac-Man and the games on its board as `mister.pacman`, from [MiSTer-devel/Arcade-Pacman_MiSTer](https://github.com/MiSTer-devel/Arcade-Pacman_MiSTer). The work is on the `fes` branch.

What FES changed:

- **Cleaned history.** Upstream's history holds the game's ROMs. `master` here is the same history without them, so this is not a GitHub fork.
- The RAM is replaced. Upstream's carries no licence.
- High scores are saved for games whose MRA describes them.
- The game ROMs are not in this repository: you supply your own MAME set.

Every change, with its reason, is in [fes/README.md](fes/README.md). Games tested on FES are listed at [fes-system.org](https://fes-system.org/cores/).

Upstream's README, with its credits and the MiSTer instructions, is [README.txt](README.txt).
