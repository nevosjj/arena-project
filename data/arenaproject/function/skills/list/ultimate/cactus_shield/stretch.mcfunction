#############################################################
## Chiamata da cactus_shield/grow || cactus_shield/absorb  ##
## Esecutore: il caster                                    ##
## Limite delle spine (maxSpines), poi la loro lunghezza e ##
## il numero nell'actionbar                                ##
#############################################################

execute store result score @s ap.cactus.spines run compute entity @s integer arenaproject:skills/cactus_shield/limit
execute store result storage arenaproject:game_memory cactus.length float 0.01 run compute entity @s integer arenaproject:skills/cactus_shield/length
tag @s add cactus_shield.current
function arenaproject:skills/list/ultimate/cactus_shield/stretch_apply with storage arenaproject:game_memory cactus
tag @s remove cactus_shield.current
data remove storage arenaproject:game_memory cactus

function arenaproject:health/auxiliary/actionbar
