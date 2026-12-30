# Under the hood

## Rebuilding the disk

The disk is not distributed. With yours in the root folder as `randar2.dsk` (737,280 bytes, sha1 `bb6083643277d38c76eda5744cb93e3779306b14`):

    make comprueba    # the dump's sha256
    make              # the listings, the disk rebuilt byte for byte, and the checks
    make test         # the tests (the game ones need gcc and the ROMs of a Japanese MSX2)
    make web          # the pages, with Jekyll

The dump holds a saved game with nothing done yet, under the name ランダー, Randar.

## Twenty-eight programs

The game does not fit in memory all at once. There is one program per town, per land, per cave and per stretch of space, and each one wipes out the previous.

Your progress travels on a **disk in memory**: an MSX2 can use part of its RAM as if it were a floppy (`MEM:`). Before loading the next one, each program writes your name and 33 numbers there; the next reads them as it starts. A saved game is that same text on the floppy.

## The new commands

The sound driver adds seven commands to BASIC. Four are for sound. The other three:

| | |
|---|---|
| `_FONTRN`, `_FONSET` | set up the lettering from the disk |
| `_BIRON` | unpacks a picture |

The 44 pictures come packed: a number and then either one colour repeated that many times or that many bytes as they are. `orden_biron` 0x4360 reads them and writes them **within video memory itself**, from one page to another, without BASIC touching a single dot.

## Walking

The hero does not move: the map shifts. `anda` 0xCA20 draws, on a hidden page, the row or column coming into view next to a copy of the window, and then brings it all over, shifted by a few dots. How many at a time depends on your engine.

In the dark the same routine is loaded with other numbers: three squares by three instead of seven by seven.

## The figures

For the machine code, the music, the lettering and the maps:

| | |
|---|---|
| bytes | 70,280 |
| of which code | 17,977 |
| and data, with a name | 52,303 |
| unidentified bytes | 0 |
| instructions | 9,416 |
| commented instructions | 4,189 (44.5%) |
| routines and labels | 1,208 |

The driver is there three times, with two numbers different between copies, so those figures count it three times. This is the count for one of each:

| Listing | Instructions | By hand | Copied | Automatic | Commented |
|---|---|---|---|---|---|
| `arranque.asm`, the boot sector | 37 | 0 | 27 | 2 | 78.4% |
| `ventana.asm`, clearing the window | 42 | 15 | 0 | 20 | 83.3% |
| `anda.asm`, walking on the map | 348 | 96 | 0 | 116 | 60.9% |
| `anda_oscuro.asm`, the same, in the dark | 352 | 96 | 0 | 118 | 60.8% |
| `instala1.asm`, the music installer | 124 | 0 | 52 | 0 | 41.9% |
| `musica1.asm`, the sound driver | 2,755 | 64 | 377 | 740 | 42.9% |

**Copied** ones come from the first Randar's sound driver: where the code is the same, names and comments were brought over. **Automatic** ones are added by a tool: which routine is called or which variable is touched.

For the BASIC: **10,587 lines**, with 2,432 notes; 897 written for their line and 1,535 repeated where one program copies another.

## The checks

- Every listing reassembles to its bytes, and with them the whole disk is rebuilt.
- The secrets and bugs, triggered in the game one by one.
- The map window and the enemies, against the files on the disk: 0 dots different.

**What is not tested:** it has not been played from start to finish. The walkthrough comes from reading each program's conditions, and the scenes were seen one by one with prepared saved games.

## The files

| File | What it is |
|---|---|
| AUTOEXEC, TITLE, LOAD1, LOAD2 (.BAS) | start-up, the title and the music changes |
| ALK, OTO, SIZ, MIK, JIN, NAN with -T | the towns |
| those ending in -F and -C | the lands and the caves |
| SPACE1 to SPACE3, KAI-I | space and the pirate ship |
| BATTLE, OVER, END | the last fight, death and the ending |
| BRN2-1 to BRN2-3 (.OBJ) | the sound driver and the tunes |
| HM1, DN1, DEL (.BIN) | walking, walking in the dark and clearing the window |
| ASCII.BIN | the lettering |
| .MAP | the maps |
| .COM | the pictures, packed |
| .BG | loose pieces of picture: weapons, objects and menus |
| RAN1.DAT | a saved game |

After the end of many files there are leftovers from others, from whatever was last in memory when they were written: 50,133 bytes in all. The rest of the disk is unused.
