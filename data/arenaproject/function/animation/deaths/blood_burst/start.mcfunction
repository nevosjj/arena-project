############################################################
## Chiamata da arenaproject:animation/deaths/general/play ##
## Esecutore e posizione: il morto                        ##
## Esplosione di sangue: la testa levita girando piano,   ##
## il battito accelera, poi esplode in pezzi (blood_      ##
## burst/gib) che schizzano, sporcano e lasciano macchie. ##
## Attore: un marker (regia). La testa è un display       ##
## fermo nel punto del marker (si ritrova a distanza      ##
## 0.1); sale con translation                             ##
############################################################

particle block{block_state:"minecraft:redstone_block"} ~ ~0.9 ~ 0.25 0.45 0.25 0 25 force
particle poof ~ ~0.9 ~ 0.25 0.45 0.25 0.04 15 force
playsound entity.slime.squish player @a ~ ~ ~ 1.2 0.6
playsound entity.chicken.egg player @a ~ ~ ~ 1.2 0.5

summon marker ~ ~1.3 ~ {Tags:["death.part","death.actor"],data:{execution:"blood_burst",t:0}}
summon item_display ~ ~1.3 ~ {Tags:["death.part","death.bb_head","death.dress_skin"],item_display:"fixed",interpolation_duration:10,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.1f,1.1f,1.1f]}}
summon item_display ~ ~1.3 ~ {Tags:["death.part","death.bb_head","death.dress_hat"],item_display:"fixed",interpolation_duration:10,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.25f,1.25f,1.25f]}}
function arenaproject:animation/deaths/general/dress
