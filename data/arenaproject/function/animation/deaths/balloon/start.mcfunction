#############################################################
## Chiamata da arenaproject:animation/deaths/general/play  ##
## Esecutore e posizione: il morto                         ##
## Palloncino: la testa si gonfia, sale col filo, si buca, ##
## schizza a zig-zag sgonfiandosi, l'ultimo scatto va in   ##
## faccia a chi ha ucciso, poi cade a terra raggrinzita.   ##
## Attore: un marker (regia), sempre nello stesso punto    ##
## dei display (testa, decorazione, filo: distanza 0.1),   ##
## che si spostano insieme con tp (balloon/move).          ##
## data.killer = UUID di chi uccide (se c'è)               ##
#############################################################

particle poof ~ ~0.9 ~ 0.25 0.45 0.25 0.06 30 force
particle cloud ~ ~0.9 ~ 0.2 0.4 0.2 0.04 12 force
playsound entity.chicken.egg player @a ~ ~ ~ 1.5 0.8
playsound entity.item.pickup player @a ~ ~ ~ 1 0.6

summon marker ~ ~1.4 ~ {Tags:["death.part","death.actor","death.bal_new"],data:{execution:"balloon",t:0}}
execute as @e[type=marker,tag=death.bal_new] if entity @a[tag=death.killer] run data modify entity @s data.killer set from entity @a[tag=death.killer,limit=1] UUID
tag @e[type=marker,tag=death.bal_new] remove death.bal_new
summon item_display ~ ~1.4 ~ {Tags:["death.part","death.bal_part","death.bal_skin","death.dress_skin"],item_display:"fixed",teleport_duration:3,interpolation_duration:3,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.1f,1.1f,1.1f]}}
summon item_display ~ ~1.4 ~ {Tags:["death.part","death.bal_part","death.bal_hat","death.dress_hat"],item_display:"fixed",teleport_duration:3,interpolation_duration:3,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1.25f,1.25f,1.25f]}}
summon item_display ~ ~1.4 ~ {Tags:["death.part","death.bal_part","death.bal_string"],item:{id:"minecraft:string",count:1},billboard:"vertical",teleport_duration:3,interpolation_duration:3,transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-0.5f,0f],scale:[0f,0f,0f]}}
function arenaproject:animation/deaths/general/dress
