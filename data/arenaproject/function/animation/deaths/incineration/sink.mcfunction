#########################################################
## Chiamata da animation/deaths/incineration/burn      ##
## Esecutore e posizione: la testa conficcata          ##
## Sprofonda negli inferi: teschio e fuoco scendono di ##
## 1.2 blocchi in 26 tick, il terreno li copre         ##
#########################################################

execute on passengers run data modify entity @s interpolation_duration set value 26
execute on passengers if entity @s[tag=death.inc_skin] run data modify entity @s transformation.translation set value [0f,-1.7f,0f]
execute on passengers if entity @s[tag=death.inc_fire] run data modify entity @s transformation.translation set value [-0.7f,-1.9f,-0.7f]
execute on passengers run data modify entity @s start_interpolation set value 0
playsound block.respawn_anchor.deplete player @a ~ ~ ~ 1.5 0.6
playsound entity.ghast.scream player @a ~ ~ ~ 0.6 0.5
particle lava ~ ~0.2 ~ 0.2 0.05 0.2 0 8 force
