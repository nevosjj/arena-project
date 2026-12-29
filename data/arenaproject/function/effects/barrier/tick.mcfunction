###########################################################
## Chiamata da arenaproject:tick/skills                  ##
## Esecutore e posizione: un giocatore con la barriera   ##
## Scala la durata; a 0, o alla morte, toglie l'effetto. ##
## Il guscio segue il giocatore                          ##
###########################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:effects/barrier/end

scoreboard players remove @s ap.effect.barrier 1
execute if score @s ap.effect.barrier matches ..0 run function arenaproject:effects/barrier/end
execute unless score @s ap.effect.barrier matches 1.. run return run function arenaproject:health/auxiliary/actionbar

execute store result storage arenaproject:game_memory barrier.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:effects/barrier/shell/follow with storage arenaproject:game_memory barrier
data remove storage arenaproject:game_memory barrier
