##################################################################################
## Chiamata da arenaproject:skills/list/ultimate/phoenix_egg/tick, ogni 30 tick ##
## Esecutore e posizione: l'evocazione                                          ##
## Impulso: un anello di fiamme che si allarga dall'uovo, ogni                  ##
## volta con un'inclinazione a caso (yaw e pitch dell'asse)                     ##
##################################################################################

# Anello
execute store result storage arenaproject:game_memory phoenix.yaw int 1 run random value 0..359
execute store result storage arenaproject:game_memory phoenix.pitch int 1 run random value -90..90
function arenaproject:skills/list/ultimate/phoenix_egg/ring with storage arenaproject:game_memory phoenix
data remove storage arenaproject:game_memory phoenix

# Battito
playsound entity.strider.step_lava player @a ~ ~ ~ 1 1
playsound entity.ender_dragon.flap player @a ~ ~ ~ 1 0.8
