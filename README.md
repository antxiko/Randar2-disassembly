# Randar II - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Randar II** (Compile, 1989) for the MSX, a disk with 10,587 lines of BASIC and 70,280 bytes of machine code, music, lettering and maps.

- **100 %** of the binary explained: 17,977 bytes of code and 52,303 of named data; not one byte unassigned.
- **44.5 %** of the instructions commented, 1,208 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The **10,587 lines of BASIC** in the disk's twenty-eight programs, explained piece by piece in `src/` (in Spanish).
- A walkthrough taken from the program itself: [THE WALKTHROUGH](docs/THE-WALKTHROUGH.md). The eleven maps, whole, with every chest: [THE MAPS](docs/THE-MAPS.md).
- All sixty enemies, moving and with their numbers: [THE ENEMIES](docs/THE-ENEMIES.md). All 403 texts, in Japanese and translated: [THE TEXTS](docs/THE-TEXTS.md).
- A 40,000 GOLD chest that fills up again, a workshop that charges money you do not have and a tune nobody plays: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the disk or running it on an MSX2 emulated by us.

The site: <https://antxiko.github.io/Randar2-disassembly/>
(in Spanish: <https://antxiko.github.io/Randar2-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `randar2.dsk` (sha1 `bb608364...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
