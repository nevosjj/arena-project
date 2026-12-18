#############################################################
## Chiamata da arenaproject:tick/skills                    ##
## Esecutore e posizione: un giocatore con il pugno carico ##
## Perso se muore, se viene stordito o a round finito.     ##
## A 0 scade. In tutti i casi la ricarica parte da qui     ##
#############################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:skills/list/utility/slime_punch/end
execute if score @s ap.effect.stunned matches 1.. run return run function arenaproject:skills/list/utility/slime_punch/end
execute if data storage arenaproject:game_memory round{ended:1b} run return run function arenaproject:skills/list/utility/slime_punch/end

scoreboard players remove @s ap.duration.utility 1
execute if score @s ap.duration.utility matches ..0 run return run function arenaproject:skills/list/utility/slime_punch/end

function arenaproject:skills/list/utility/slime_punch/visual
