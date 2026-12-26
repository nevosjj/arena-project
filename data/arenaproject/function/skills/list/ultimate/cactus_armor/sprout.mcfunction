########################################################################
## Chiamata da arenaproject:skills/list/ultimate/cactus_armor/stretch ##
## Esecutore: il caster (cactus_armor.current)                        ##
## Macro: level (1-4, un quarto del limite delle spine ciascuno)      ##
## Spuntano i bracci di quel livello, una volta sola                  ##
########################################################################

$execute as @e[type=block_display,tag=cactus_armor.l$(level),tag=cactus_armor.bud] if score @s ap.ID = @a[tag=cactus_armor.current,limit=1] ap.ID run tag @s add cactus_armor.opening
execute unless entity @e[type=block_display,tag=cactus_armor.opening] run return 0

execute as @e[type=block_display,tag=cactus_armor.opening] run function arenaproject:skills/list/ultimate/cactus_armor/open
tag @e[type=block_display,tag=cactus_armor.opening] remove cactus_armor.opening
execute at @s run playsound block.cactus_flower.place player @a ~ ~ ~ 1.5 0.8
