########################################################################
## Chiamata da arenaproject:effects/disarm/end ||                     ##
## arenaproject:match/clean/skill_state                               ##
## Esecutore: il giocatore                                            ##
## Toglie tempi, segnaposto e spada a terra, senza rimettere la spada ##
## in mano                                                            ##
########################################################################

scoreboard players reset @s ap.effect.disarmed
scoreboard players reset @s ap.disarm.lock
scoreboard players reset @s ap.disarm.shown
function arenaproject:effects/disarm/drop_item

execute store result storage arenaproject:game_memory disarm_end.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:effects/disarm/sword/forget with storage arenaproject:game_memory disarm_end
data remove storage arenaproject:game_memory disarm_end
