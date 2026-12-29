#########################################################################
## Chiamata da arenaproject:skills/list/support/power_song/end         ##
## Esecutore: un giocatore della squadra con gli effetti della canzone ##
## La canzone è finita. Se un altro della squadra (power_song.other)   ##
## sta suonando la sua, durano quanto quella                           ##
#########################################################################

execute if entity @a[tag=power_song.other] run scoreboard players set @s ap.power_song.time 0
execute if entity @a[tag=power_song.other] run return run scoreboard players operation @s ap.power_song.time > @a[tag=power_song.other] ap.duration.support
function arenaproject:skills/list/support/power_song/member/end
function arenaproject:health/auxiliary/actionbar
