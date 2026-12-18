#######################################################################
## Chiamata da charging/start (attraverso route) || next             ##
## Esecutore e posizione: il giocatore che carica                    ##
## Macro: chargeSound, chargePitch (prima carica), chargePitchStep   ##
## (quanto sale a ogni carica). Pitch massimo 2, limite di playsound ##
## Le cariche passano dallo storage: i provider float non hanno il   ##
## tipo score                                                        ##
#######################################################################

$data modify storage arenaproject:game_memory charging_sound.name set value "$(chargeSound)"
execute store result storage arenaproject:game_memory charging_sound.amount int 1 run scoreboard players get @s ap.charging.amount
$data modify storage arenaproject:game_memory charging_sound.pitch set compute default float {type:"minecraft:min",inputs:[2,{type:"minecraft:add",inputs:[$(chargePitch),{type:"minecraft:mul",inputs:[$(chargePitchStep),{type:"minecraft:sub",left:{type:"minecraft:storage",storage:"arenaproject:game_memory",path:"charging_sound.amount",fallback:1},right:1}]}]}]}
function arenaproject:skills/auxiliary/charging/sound_play with storage arenaproject:game_memory charging_sound
data remove storage arenaproject:game_memory charging_sound
