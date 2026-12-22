###########################################################
## Chiamata da animation/deaths/incineration/burn        ##
## Esecutore e posizione: la testa conficcata            ##
## Divampa: block_display di fuoco sopra la testa (nasce ##
## piccolo, incineration/blaze lo ingrandisce il tick    ##
## dopo). Base del fuoco poco sotto il terreno           ##
###########################################################

summon block_display ~ ~ ~ {Tags:["death.part","death.inc_fire","death.inc_fire_new"],block_state:{id:"minecraft:fire"},brightness:{sky:15,block:15},interpolation_duration:6,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.1f,-0.7f,-0.1f],scale:[0.2f,0.2f,0.2f]}}
ride @e[type=block_display,tag=death.inc_fire_new,limit=1] mount @s

particle flame ~ ~0.4 ~ 0.3 0.4 0.3 0.08 60 force
particle lava ~ ~0.3 ~ 0.2 0.2 0.2 0 12 force
particle large_smoke ~ ~0.6 ~ 0.2 0.3 0.2 0.03 10 force
playsound item.firecharge.use player @a ~ ~ ~ 1.8 0.8
playsound entity.blaze.shoot player @a ~ ~ ~ 1.2 0.6
playsound block.fire.ambient player @a ~ ~ ~ 2 1
