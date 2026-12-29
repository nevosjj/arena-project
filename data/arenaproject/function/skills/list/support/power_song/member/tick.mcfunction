################################################################
## Chiamata da arenaproject:tick/skills, dopo power_song/tick ##
## Esecutore: un giocatore con gli effetti della canzone      ##
## Scala la durata; a 0, o alla morte, li toglie              ##
################################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:skills/list/support/power_song/member/end
scoreboard players remove @s ap.power_song.time 1
execute if score @s ap.power_song.time matches 1.. run return 0
function arenaproject:skills/list/support/power_song/member/end
function arenaproject:health/auxiliary/actionbar
