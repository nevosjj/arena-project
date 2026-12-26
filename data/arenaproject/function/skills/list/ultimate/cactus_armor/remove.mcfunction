####################################################
## Chiamata da cactus_armor/wither || owner_check ##
## Macro: ID                                      ##
## Toglie cactus e marker di quel giocatore       ##
####################################################

$execute as @e[type=block_display,tag=cactus_armor.part,tag=!cactus_armor.flying,scores={ap.ID=$(ID)},limit=1] at @s run playsound block.wool.break player @a ~ ~ ~ 2 0.7
$execute as @e[type=block_display,tag=cactus_armor.part,tag=!cactus_armor.flying,scores={ap.ID=$(ID)},limit=1] at @s run particle block{block_state:"minecraft:cactus"} ^0.78 ^1.4 ^-0.6 0.15 0.25 0.15 0 20 force
$execute as @e[type=block_display,tag=cactus_armor.part,tag=!cactus_armor.flying,scores={ap.ID=$(ID)},limit=1] at @s run particle block{block_state:"minecraft:cactus"} ^-0.78 ^1.4 ^-0.6 0.15 0.25 0.15 0 20 force
$kill @e[type=block_display,tag=cactus_armor.part,tag=!cactus_armor.flying,scores={ap.ID=$(ID)}]
$kill @e[type=marker,tag=cactus_armor.marker,scores={ap.ID=$(ID)}]
