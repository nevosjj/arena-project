#############################################################
## Chiamata da blood_burst/drift || blood_burst/shake      ##
## Esecutore: un display della testa | Macro: y (altezza), ##
## d (durata) | Rotazione: deathHead.turn (se c'è)         ##
#############################################################

$data modify entity @s interpolation_duration set value $(d)
$data modify entity @s transformation.translation set value [0f,$(y)f,0f]
execute if data storage arenaproject:game_memory deathHead.turn[3] run data modify entity @s transformation.left_rotation set from storage arenaproject:game_memory deathHead.turn
data modify entity @s start_interpolation set value 0
