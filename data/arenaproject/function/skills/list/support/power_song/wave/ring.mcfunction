#######################################################################
## Chiamata da arenaproject:skills/list/support/power_song/wave/draw ##
## Esecutore e posizione: il giocatore che suona                     ##
## Macro: r (distanza), c (colore, 0-1)                              ##
## 12 note in cerchio, una più alta e una più bassa                  ##
#######################################################################

$execute rotated ~0 0 positioned ^ ^0.8 ^$(r) run particle note ~ ~ ~ $(c) 0 0 1 0 force
$execute rotated ~30 0 positioned ^ ^1.3 ^$(r) run particle note ~ ~ ~ $(c) 0 0 1 0 force
$execute rotated ~60 0 positioned ^ ^0.8 ^$(r) run particle note ~ ~ ~ $(c) 0 0 1 0 force
$execute rotated ~90 0 positioned ^ ^1.3 ^$(r) run particle note ~ ~ ~ $(c) 0 0 1 0 force
$execute rotated ~120 0 positioned ^ ^0.8 ^$(r) run particle note ~ ~ ~ $(c) 0 0 1 0 force
$execute rotated ~150 0 positioned ^ ^1.3 ^$(r) run particle note ~ ~ ~ $(c) 0 0 1 0 force
$execute rotated ~180 0 positioned ^ ^0.8 ^$(r) run particle note ~ ~ ~ $(c) 0 0 1 0 force
$execute rotated ~210 0 positioned ^ ^1.3 ^$(r) run particle note ~ ~ ~ $(c) 0 0 1 0 force
$execute rotated ~240 0 positioned ^ ^0.8 ^$(r) run particle note ~ ~ ~ $(c) 0 0 1 0 force
$execute rotated ~270 0 positioned ^ ^1.3 ^$(r) run particle note ~ ~ ~ $(c) 0 0 1 0 force
$execute rotated ~300 0 positioned ^ ^0.8 ^$(r) run particle note ~ ~ ~ $(c) 0 0 1 0 force
$execute rotated ~330 0 positioned ^ ^1.3 ^$(r) run particle note ~ ~ ~ $(c) 0 0 1 0 force
