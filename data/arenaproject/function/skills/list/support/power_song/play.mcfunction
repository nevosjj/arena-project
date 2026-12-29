##################################################################
## Chiamata da arenaproject:skills/list/support/power_song/tick ##
## Esecutore e posizione: il giocatore che suona                ##
## La melodia scelta (ap.counter.support), sentita da tutti     ##
##################################################################

execute if score @s ap.counter.support matches 1 run function arenaproject:skills/list/support/power_song/songs/cascade
execute if score @s ap.counter.support matches 2 run function arenaproject:skills/list/support/power_song/songs/march
execute if score @s ap.counter.support matches 3 run function arenaproject:skills/list/support/power_song/songs/fanfare
