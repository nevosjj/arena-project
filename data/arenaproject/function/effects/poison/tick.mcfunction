##################################################################
## Chiamata da arenaproject:tick/skills                         ##
## Esecutore e posizione: un giocatore avvelenato               ##
## Scala la durata; un colpo ogni 20 tick (provider             ##
## arenaproject:effects/poison/phase), l'ultimo a 0. Alla morte ##
## o a round finito toglie l'effetto                            ##
##################################################################

execute if entity @s[tag=round.dead] run return run function arenaproject:effects/poison/end
execute if data storage arenaproject:game_memory round{ended:1b} run return run function arenaproject:effects/poison/end

# Verde veleno, dal torso
particle entity_effect{color:[0.529,0.639,0.388,1.00]} ~ ~1 ~ 0.2 0.25 0.2 0 1 force

scoreboard players remove @s ap.effect.poisoned 1
execute store result score @s ap.temp run compute entity @s integer arenaproject:effects/poison/phase
execute if score @s ap.temp matches 0 run function arenaproject:effects/poison/pulse
execute if score @s ap.effect.poisoned matches 1.. run return 0

# Finito
function arenaproject:effects/poison/end
function arenaproject:health/auxiliary/actionbar
