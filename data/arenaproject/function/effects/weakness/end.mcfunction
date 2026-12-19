######################################################################
## Chiamata da arenaproject:effects/weakness/tick || refresh ||     ##
## arenaproject:skills/auxiliary/remove_debuff ||                   ##
## arenaproject:match/clean/skill_state                             ##
## Esecutore: il giocatore                                          ##
## Toglie tutte le voci. Non aggiorna l'actionbar: skill_state gira ##
## anche a partita finita                                           ##
######################################################################

scoreboard players reset @s ap.effect.weakness
scoreboard players reset @s ap.effect.weakened
scoreboard players reset @s ap.effect.weakness_next

execute store result storage arenaproject:game_memory weakness_end.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:effects/weakness/forget with storage arenaproject:game_memory weakness_end
data remove storage arenaproject:game_memory weakness_end
