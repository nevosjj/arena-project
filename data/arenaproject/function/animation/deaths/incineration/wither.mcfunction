######################################################
## Chiamata da animation/deaths/incineration/burn   ##
## Esecutore e posizione: la testa conficcata       ##
## Carbonizzata: teschio wither, e il fuoco diventa ##
## quello delle anime                               ##
######################################################

execute on passengers if entity @s[tag=death.inc_skin] run item replace entity @s contents with minecraft:wither_skeleton_skull
execute on passengers if entity @s[tag=death.inc_fire] run data modify entity @s block_state set value {id:"minecraft:soul_fire"}
particle large_smoke ~ ~0.4 ~ 0.15 0.15 0.15 0.03 14 force
particle soul ~ ~0.4 ~ 0.25 0.25 0.25 0.03 12 force
playsound entity.wither_skeleton.hurt player @a ~ ~ ~ 1.2 0.6
playsound block.soul_sand.break player @a ~ ~ ~ 1.2 0.6
