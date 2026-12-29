##########################################################################
## Chiamata da arenaproject:skills/list/utility/disarm/end ||           ##
## arenaproject:match/clean/skill_state                                 ##
## Esecutore: il giocatore                                              ##
## Toglie lo stato, in silenzio. Le spade incrociate spariscono da sole ##
## (arenaproject:skills/list/utility/disarm/guard/tick)                 ##
##########################################################################

tag @s remove disarm.guard
scoreboard players reset @s ap.duration.utility
attribute @s minecraft:knockback_resistance modifier remove arenaproject:disarm/steady
attribute @s minecraft:explosion_knockback_resistance modifier remove arenaproject:disarm/steady

execute store result storage arenaproject:game_memory disarm_clear.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:skills/list/utility/disarm/forget with storage arenaproject:game_memory disarm_clear
data remove storage arenaproject:game_memory disarm_clear
