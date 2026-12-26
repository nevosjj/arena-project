##################################################
## Chiamata da arenaproject:effects/stun/apply  ##
## Esecutore e posizione: il giocatore stordito ##
## 5 paperelle intorno alla testa, una ogni 72° ##
##################################################

execute store result storage arenaproject:game_memory stun_duck.ID int 1 run scoreboard players get @s ap.ID
function arenaproject:effects/stun/ducks/clear with storage arenaproject:game_memory stun_duck
data modify storage arenaproject:game_memory stun_duck.yaw set value 0
function arenaproject:effects/stun/ducks/summon with storage arenaproject:game_memory stun_duck
data modify storage arenaproject:game_memory stun_duck.yaw set value 72
function arenaproject:effects/stun/ducks/summon with storage arenaproject:game_memory stun_duck
data modify storage arenaproject:game_memory stun_duck.yaw set value 144
function arenaproject:effects/stun/ducks/summon with storage arenaproject:game_memory stun_duck
data modify storage arenaproject:game_memory stun_duck.yaw set value 216
function arenaproject:effects/stun/ducks/summon with storage arenaproject:game_memory stun_duck
data modify storage arenaproject:game_memory stun_duck.yaw set value 288
function arenaproject:effects/stun/ducks/summon with storage arenaproject:game_memory stun_duck
data remove storage arenaproject:game_memory stun_duck
