###########################################################################
## Chiamata da arenaproject:effects/disarm/sword/launch                  ##
## Posizione: la mano del giocatore | Macro: disarm_sword (ID, yaw)      ##
## Parte con la punta in alto. spin: i quarti di giro del volo, dieci in ##
## 20 tick, e finisce con la punta in basso (135°).                      ##
## Pitch 10: l'inclinazione da piantata                                  ##
## summon.part: la tolgono anche il nuovo round e la fine della partita  ##
###########################################################################

$summon item_display ~ ~ ~ {Tags:["summon.part","disarm.sword","disarm.new"],Rotation:[$(yaw)f,10f],teleport_duration:1,item:{id:"minecraft:iron_sword",count:1},\
    transformation:{left_rotation:[0f,0f,0.3827f,-0.9239f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[1f,1f,1f]},\
    data:{ID:$(ID),yaw:$(yaw)f,spin:[[0f,0f,0.3827f,0.9239f],[0f,0f,0.9239f,0.3827f],[0f,0f,0.9239f,-0.3827f],[0f,0f,0.3827f,-0.9239f]]}}
data modify entity @e[type=item_display,tag=disarm.new,limit=1] data.tip set from storage arenaproject:game_memory disarm_sword.tip
data modify entity @e[type=item_display,tag=disarm.new,limit=1] data.p0 set from storage arenaproject:game_memory disarm_sword.p0
data modify entity @e[type=item_display,tag=disarm.new,limit=1] data.p1 set from storage arenaproject:game_memory disarm_sword.p1
$scoreboard players set @e[type=item_display,tag=disarm.new] ap.ID $(ID)
scoreboard players set @e[type=item_display,tag=disarm.new] ap.temp 0
tag @e[type=item_display,tag=disarm.new] remove disarm.new
