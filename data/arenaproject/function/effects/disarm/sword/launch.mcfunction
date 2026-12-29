##########################################################################
## Chiamata da arenaproject:effects/disarm/apply                        ##
## Esecutore e posizione: il giocatore disarmato | Macro: spread        ##
## Sceglie dove cade (sword/spot), poi evoca la spada in volo:          ##
## un item_display, nessuna hitbox.                                     ##
## p0 = mano, p1 = centro della spada piantata, tip = punta nel terreno ##
##########################################################################

execute store result storage arenaproject:game_memory disarm_sword.ID int 1 run scoreboard players get @s ap.ID
$data modify storage arenaproject:game_memory disarm_sword.spread set value $(spread)
data modify storage arenaproject:game_memory disarm_sword.yaw set compute default float {type:"minecraft:uniform",min:0,max:360}

# Punta: un po' dentro il terreno
function arenaproject:effects/disarm/sword/spot
execute as @e[type=marker,tag=disarm.spot,limit=1] at @s run tp @s ~ ~-0.16 ~
data modify storage arenaproject:game_memory disarm_sword.tip.x set from entity @e[type=marker,tag=disarm.spot,limit=1] Pos[0]
data modify storage arenaproject:game_memory disarm_sword.tip.y set from entity @e[type=marker,tag=disarm.spot,limit=1] Pos[1]
data modify storage arenaproject:game_memory disarm_sword.tip.z set from entity @e[type=marker,tag=disarm.spot,limit=1] Pos[2]

# Centro da piantata, con la stessa inclinazione che avrà lì
function arenaproject:effects/disarm/sword/center with storage arenaproject:game_memory disarm_sword
data modify storage arenaproject:game_memory disarm_sword.p1 set value {}
data modify storage arenaproject:game_memory disarm_sword.p1.x set from entity @e[type=marker,tag=disarm.spot,limit=1] Pos[0]
data modify storage arenaproject:game_memory disarm_sword.p1.y set from entity @e[type=marker,tag=disarm.spot,limit=1] Pos[1]
data modify storage arenaproject:game_memory disarm_sword.p1.z set from entity @e[type=marker,tag=disarm.spot,limit=1] Pos[2]

# Mano
execute rotated ~ 0 positioned ^-0.35 ^1.1 ^0.4 run tp @e[type=marker,tag=disarm.spot,limit=1] ~ ~ ~
data modify storage arenaproject:game_memory disarm_sword.p0 set value {}
data modify storage arenaproject:game_memory disarm_sword.p0.x set from entity @e[type=marker,tag=disarm.spot,limit=1] Pos[0]
data modify storage arenaproject:game_memory disarm_sword.p0.y set from entity @e[type=marker,tag=disarm.spot,limit=1] Pos[1]
data modify storage arenaproject:game_memory disarm_sword.p0.z set from entity @e[type=marker,tag=disarm.spot,limit=1] Pos[2]
execute at @e[type=marker,tag=disarm.spot,limit=1] run function arenaproject:effects/disarm/sword/summon with storage arenaproject:game_memory disarm_sword

kill @e[type=marker,tag=disarm.spot]
data remove storage arenaproject:game_memory disarm_sword
