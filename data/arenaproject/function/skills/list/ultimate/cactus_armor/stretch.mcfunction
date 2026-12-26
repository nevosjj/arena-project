###################################################################
## Chiamata da cactus_armor/grow || cactus_armor/absorb          ##
## Esecutore: il caster                                          ##
## Limite delle spine (maxSpines), bracci dei cactus (uno in più ##
## ogni quarto del limite) e il numero nell'actionbar            ##
###################################################################

execute store result score @s ap.cactus.spines run compute entity @s integer arenaproject:skills/cactus_armor/limit
execute store result score @s ap.temp run compute entity @s integer arenaproject:skills/cactus_armor/level
tag @s add cactus_armor.current
execute if score @s ap.temp matches 1.. run function arenaproject:skills/list/ultimate/cactus_armor/sprout {level:1}
execute if score @s ap.temp matches 2.. run function arenaproject:skills/list/ultimate/cactus_armor/sprout {level:2}
execute if score @s ap.temp matches 3.. run function arenaproject:skills/list/ultimate/cactus_armor/sprout {level:3}
execute if score @s ap.temp matches 4.. run function arenaproject:skills/list/ultimate/cactus_armor/sprout {level:4}
tag @s remove cactus_armor.current
scoreboard players reset @s ap.temp

function arenaproject:health/auxiliary/actionbar
