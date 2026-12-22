##############################################################
## Chiamata da animation/deaths/impaled/start               ##
## Esecutore: il morto | Posizione: il terreno sotto di lui ##
## Testa e decorazione 1.4 sopra il terreno. Stalagmite di  ##
## 4 pezzi di dripstone appuntita (base, middle, frustum,   ##
## tip), larga 1.4: nasce 4.2 blocchi sotto terra           ##
##############################################################

summon item_display ~ ~ ~ {Tags:["death.part","death.imp_head","death.dress_skin"],item_display:"fixed",interpolation_duration:8,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,1.4f,0f],scale:[1.1f,1.1f,1.1f]}}
summon item_display ~ ~ ~ {Tags:["death.part","death.imp_head","death.dress_hat"],item_display:"fixed",interpolation_duration:8,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,1.4f,0f],scale:[1.25f,1.25f,1.25f]}}
summon block_display ~ ~ ~ {Tags:["death.part","death.imp_spike"],block_state:{id:"minecraft:pointed_dripstone",properties:{thickness:"base",vertical_direction:"up"}},interpolation_duration:3,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.63f,-4.2f,-0.63f],scale:[1.26f,1f,1.26f]}}
summon block_display ~ ~ ~ {Tags:["death.part","death.imp_spike"],block_state:{id:"minecraft:pointed_dripstone",properties:{thickness:"middle",vertical_direction:"up"}},interpolation_duration:3,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.63f,-3.2f,-0.63f],scale:[1.26f,1f,1.26f]}}
summon block_display ~ ~ ~ {Tags:["death.part","death.imp_spike"],block_state:{id:"minecraft:pointed_dripstone",properties:{thickness:"frustum",vertical_direction:"up"}},interpolation_duration:3,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.63f,-2.2f,-0.63f],scale:[1.26f,1f,1.26f]}}
summon block_display ~ ~ ~ {Tags:["death.part","death.imp_spike"],block_state:{id:"minecraft:pointed_dripstone",properties:{thickness:"tip",vertical_direction:"up"}},interpolation_duration:3,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[-0.63f,-1.2f,-0.63f],scale:[1.26f,1f,1.26f]}}
