#####################################################
## Chiamata da cactus_shield/wither || owner_check ##
## Macro: ID                                       ##
## Toglie spine, fiore e marker di quel giocatore  ##
#####################################################

$execute as @e[type=block_display,tag=cactus_shield.part,tag=!cactus_shield.flying,scores={ap.ID=$(ID)},limit=1] at @s run playsound block.wool.break player @a ~ ~ ~ 2 0.7
$execute as @e[type=block_display,tag=cactus_shield.part,tag=!cactus_shield.flying,scores={ap.ID=$(ID)}] at @s run particle block{block_state:"minecraft:cactus"} ~ ~0.9 ~ 0.3 0.4 0.3 0 3 force
$kill @e[type=block_display,tag=cactus_shield.part,tag=!cactus_shield.flying,scores={ap.ID=$(ID)}]
$kill @e[type=marker,tag=cactus_shield.marker,scores={ap.ID=$(ID)}]
