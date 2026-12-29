#######################################################################
## Chiamata da arenaproject:skills/list/support/power_song/wave/draw ##
## Esecutore e posizione: il giocatore che suona, all'attivazione    ##
## Macro: r (distanza)                                               ##
## Come wave/ring, ma i colori si alternano nota per nota            ##
#######################################################################

$execute rotated ~0 0 positioned ^ ^0.8 ^$(r) run particle note ~ ~ ~ 0.000 0 0 1 0 force
$execute rotated ~30 0 positioned ^ ^1.3 ^$(r) run particle note ~ ~ ~ 0.417 0 0 1 0 force
$execute rotated ~60 0 positioned ^ ^0.8 ^$(r) run particle note ~ ~ ~ 0.833 0 0 1 0 force
$execute rotated ~90 0 positioned ^ ^1.3 ^$(r) run particle note ~ ~ ~ 0.250 0 0 1 0 force
$execute rotated ~120 0 positioned ^ ^0.8 ^$(r) run particle note ~ ~ ~ 0.667 0 0 1 0 force
$execute rotated ~150 0 positioned ^ ^1.3 ^$(r) run particle note ~ ~ ~ 0.083 0 0 1 0 force
$execute rotated ~180 0 positioned ^ ^0.8 ^$(r) run particle note ~ ~ ~ 0.500 0 0 1 0 force
$execute rotated ~210 0 positioned ^ ^1.3 ^$(r) run particle note ~ ~ ~ 0.917 0 0 1 0 force
$execute rotated ~240 0 positioned ^ ^0.8 ^$(r) run particle note ~ ~ ~ 0.333 0 0 1 0 force
$execute rotated ~270 0 positioned ^ ^1.3 ^$(r) run particle note ~ ~ ~ 0.750 0 0 1 0 force
$execute rotated ~300 0 positioned ^ ^0.8 ^$(r) run particle note ~ ~ ~ 0.167 0 0 1 0 force
$execute rotated ~330 0 positioned ^ ^1.3 ^$(r) run particle note ~ ~ ~ 0.583 0 0 1 0 force
