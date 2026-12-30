# The disk

## Who made it

The title screen says © 1989 COMPILE, and the ending lists twelve names, almost all nicknames. The programmer is **KEMSX**, who also signs the first Randar. A comment in the ending's program says "6/10 MASTER UP": the disk was called finished on 10 June.

## The copy that is going around

Of the six Japanese dumps we have, **five are not the original game**. They are a version modified in the Netherlands in 1989 by someone signing as MR. EASY. You can tell by the opening screen:

![the Dutch version](imagenes/edicion_philips.png)

There was a good reason. The game passes your progress from one program to the next through a disk in memory, `MEM:`, and on Philips MSX2 machines that gave a "Disk offline" error. They changed every `MEM:` to `A:`, the floppy, and explained it in a READ.ME in Dutch.

| What changes | |
|---|---|
| `MEM:` to `A:` | in 24 programs |
| Extra files | READ.ME, RAN2.COM, AUTOEXEC.BA1 and RAN.DAT |
| Ankoku's music | three bytes |
| AUTOEXEC.BAS and the saved game | different |
| Everything else | the same |

The background of that screen is not from the finished game. Below the title it says **予告**, "coming soon": it comes from an earlier announcement.

What is disassembled here is the sixth one, the original, with none of that.

## The translations

There is one into French and several into English, made by fans. They change the texts and add files of their own. Ours are separate, made from the Japanese.
