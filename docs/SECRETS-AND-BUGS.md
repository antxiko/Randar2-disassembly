# Secrets and bugs

Everything on this page has been run on our emulator, except where it says otherwise.

## 40,000 GOLD, as often as you like

The map is loaded again every time you walk in, and with it **the chests, full again**. The one on Nantoka holds 40,000 GOLD: open it, enter the town, leave and open it again. We did it twice in a row: 40,000 and 80,000.

It is number 2 on [Nantoka's map](THE-MAPS.html). Getting to that planet takes Excellent rank. Before that, the best are the ones in the lands of Shizukani and Jin, with 200.

## Negative money

The workshop on Nantoka charges 20 GOLD for every 1% of damage, but **only checks that you have half of it**. If you are short, it repairs the robot anyway and leaves you in the red: with 1,500 GOLD and 99% damage we ended up with **-480**.

![negative money](imagenes/taller_nantoka.gif)

## On land you never miss

Each rank has its chance of missing a shot, but those numbers are only written in the space programs. In the lands and caves they are zero: **you never miss**, whoever you are.

Out of 60 shots at the lowest rank, we missed 0 on land and 24 in space.

## Dead Randar does not need the Sadameja

Only オプション works against the last boss. It is supposed to be the Sadameja or the charm, but the program **does not check that you have them**: with no Sadameja, no charm and not a single spare, the light still shines and you win.

And if you try to run:

![running away](imagenes/huir_del_jefe.gif)

*"You'd be crazy to run away now!!"* The pirate ship is harsher: *"And you call yourself a space cop!?"*

![running from the pirates](imagenes/pirata.gif)

## Type it in kana

When you enter your name, a Latin letter gets you a telling-off: **かなでうてって いったでしょ!**, "I told you to type it in kana!".

![the name](imagenes/nombre.gif)

*The keyboard was set to Latin letters from memory.*

## The barrier loses its temper

Get the word wrong and the barrier loses its patience, and its machine voice with it: "Please go home. Go, GO HOME!".

![the barrier](imagenes/barrera_mal.gif)

## The button that does nothing

In the towns, after each line there is a wait that space cuts short. **The joystick button does not**, because it is misspelled: it says `STIRG(1)` instead of `STRIG(1)`. BASIC does not complain: it takes it for a list of numbers, and as it is empty, its value is zero. You have to wait three seconds or move the stick.

## The shield that changes its name

Otto's Large Shield is stored under the Square Shield's number. It protects as it should, 150, but when you load your game the panel will say *Square Shield*. *The number is tested; the label, read in the program.*

## Shop around

The Square Shield costs 1,000 GOLD on Shizukani and 1,800 on Otto, and it is the same one. The Thick Armor, the other way round: 500 and 300.

## What copying programs left behind

The lands and caves are the same program, copied and touched up. That is why there are **three jumps to lines that do not exist**, on Nantoka, on Uru and on the pirate ship. Reaching one would stop the game with an error, but the case never comes up there. *Read, not run.*

The final fight also still holds, unused, the way enemies appear on the pirate ship.
