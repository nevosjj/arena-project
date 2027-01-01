##########################################################
## Chiamata da arenaproject:tick/skills                 ##
## Esecutore e posizione: un giocatore avvelenato       ##
## Scala la durata; un colpo ogni 20 tick               ##
## (ap.effect.poison_next). Alla morte o a round finito ##
## toglie l'effetto                                     ##
##########################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:effects/poison/end
execute if data storage arenaproject:game_memory round{ended:1b} run return run function arenaproject:effects/poison/end

# Verde veleno (stesso modello di arenaproject:effects/slow/tick)
particle entity_effect{color:[0.529,0.639,0.388,0.40]} ~ ~1 ~ 0.05 0.5 0.05 0.05 1 force

scoreboard players remove @s ap.effect.poisoned 1
scoreboard players remove @s ap.effect.poison_next 1
execute if score @s ap.effect.poison_next matches ..0 run function arenaproject:effects/poison/pulse
execute if score @s ap.effect.poison_next matches ..0 run scoreboard players set @s ap.effect.poison_next 20
execute if score @s ap.effect.poisoned matches 1.. run return 0

# Finito
function arenaproject:effects/poison/end
function arenaproject:health/auxiliary/actionbar
