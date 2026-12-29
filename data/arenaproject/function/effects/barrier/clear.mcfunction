########################################################
## Chiamata da arenaproject:effects/barrier/end ||    ##
## arenaproject:match/clean/skill_state               ##
## Esecutore: il giocatore                            ##
## Toglie HP, durata e guscio, senza suoni né schegge ##
########################################################

scoreboard players reset @s ap.stat.barrier
scoreboard players reset @s ap.stat.barrier_max
scoreboard players reset @s ap.effect.barrier

execute store result storage arenaproject:game_memory barrier_clear.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:effects/barrier/shell/remove with storage arenaproject:game_memory barrier_clear
data remove storage arenaproject:game_memory barrier_clear
