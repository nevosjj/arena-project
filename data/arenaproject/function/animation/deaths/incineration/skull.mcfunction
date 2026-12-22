###########################################################
## Chiamata da animation/deaths/incineration/burn        ##
## Esecutore e posizione: la testa conficcata            ##
## La pelle brucia via: teschio di scheletro, coperto da ##
## uno sbuffo di fumo. Via la decorazione bruciata       ##
###########################################################

execute on passengers if entity @s[tag=death.inc_hat] run kill @s
execute on passengers if entity @s[tag=death.inc_skin] run item replace entity @s contents with minecraft:skeleton_skull
particle large_smoke ~ ~0.4 ~ 0.15 0.15 0.15 0.03 14 force
particle white_ash ~ ~0.4 ~ 0.2 0.2 0.2 0 30 force
playsound block.fire.extinguish player @a ~ ~ ~ 1.2 0.8
playsound entity.skeleton.death player @a ~ ~ ~ 0.9 0.6
